#!/usr/bin/env bash
# Release-build proof on an emulator, driving the real first-run path:
# clean install, onboarding, disclaimer, first paywall, close -> discount
# offer, close -> home, banner above the slim bottom bar, rewarded entry
# on Home (+10), native ad in Practice, settings (no phone number as
# text), app-open on resume, interstitial after a finished quiz,
# launcher icon. Ads are Google test units (ADMOB_TEST_ADS build) until
# the real ielts AdMob app/units exist; creation via API is 403 on this
# account, so the proof build is labelled test-ads and must be rebuilt
# with real IDs before any store submission.
set -uo pipefail
PKG=com.roidnet.ielts
OUT=release-shots
mkdir -p "$OUT"
FAIL=0
APK="${APK:-build/app/outputs/flutter-apk/app-release.apk}"
shot() { local f="$OUT/$1.png"; for i in 1 2; do timeout 20 adb exec-out screencap -p > "$f" 2>/dev/null; [ -s "$f" ] && break; sleep 2; done; [ -s "$f" ] || { echo "::error::screencap wrote nothing for $1 after two attempts; this lane's evidence would be missing that frame"; exit 1; }; echo "captured $1"; }
log_has() { timeout 15 adb logcat -d 2>/dev/null | grep -q "$1"; }
wait_log() {
  local pat="$1" secs="$2" label="$3" i
  for i in $(seq 1 "$secs"); do
    if log_has "$pat"; then echo "OK: $label"; return 0; fi
    sleep 1
  done
  echo "::error::missing log '$pat' ($label)"; FAIL=1; return 1
}
dump_ui() {
  timeout 20 adb shell rm -f /sdcard/ui.xml >/dev/null 2>&1
  timeout 30 adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1
  timeout 20 adb pull /sdcard/ui.xml "$OUT/ui.xml" >/dev/null 2>&1
  [ -s "$OUT/ui.xml" ]
}
device_alive() {
  local i
  for i in $(seq 1 12); do
    if timeout 10 adb shell echo ok 2>/dev/null | grep -q ok; then return 0; fi
    timeout 10 adb reconnect offline >/dev/null 2>&1 || true
    sleep 5
  done
  return 1
}
tap_xy() { echo "tap xy $1 $2"; adb shell input tap "$1" "$2"; sleep 3; }
tap_text() {
  local needle="$1" xy
  dump_ui
  xy=$(python3 - "$needle" <<'PY'
import re,sys
needle=sys.argv[1]
xml=open('release-shots/ui.xml',encoding='utf8',errors='replace').read()
for node in re.findall(r'<node [^>]*>',xml):
    attrs=dict(re.findall(r'([\w-]+)="([^"]*)"',node))
    label=(attrs.get('text','')+' '+attrs.get('content-desc','')).lower()
    b=re.match(r'\[(\d+),(\d+)\]\[(\d+),(\d+)\]',attrs.get('bounds',''))
    if needle.lower() in label and b:
        x1,y1,x2,y2=map(int,b.groups())
        if x2>x1 and y2>y1:
            print((x1+x2)//2,(y1+y2)//2); break
PY
)
  if [ -z "$xy" ]; then echo "tap_text MISS: $needle"; return 1; fi
  echo "tap '$needle' at $xy"; adb shell input tap $xy; sleep 3; return 0
}
close_ad() {
  # The rewarded end card triggered Android's immersive "Viewing full
  # screen / Got it" sheet, which swallowed every later tap in run
  # 50043300757. Dismiss that sheet first, then the ad's own close.
  tap_text "Got it" || adb shell input tap 925 630 || true; sleep 2
  adb shell input swipe 540 0 540 600 300 || true; sleep 2
  for xy in "880 60" "930 630" "1010 90" "1030 70" "60 90" "1010 160"; do adb shell input tap $xy || true; sleep 2; done
  adb shell input keyevent KEYCODE_BACK || true; sleep 2
}
adb shell settings put global hide_error_dialogs 1 || true
adb shell settings put secure immersive_mode_confirmations confirmed || true
adb shell settings put global window_animation_scale 0 || true
adb shell settings put global transition_animation_scale 0 || true
adb shell settings put global animator_duration_scale 0 || true
adb uninstall "$PKG" >/dev/null 2>&1 || true
adb install "$APK" || { echo "::error::install failed"; exit 1; }
adb logcat -c || true
# Stream logcat to a file so a device death still leaves evidence.
(timeout 240 adb logcat > "$OUT/logcat-live.txt" 2>&1 &)
timeout 30 adb shell am start -n "$PKG/.MainActivity" || true
sleep 10
echo "app pid: $(timeout 10 adb shell pidof "$PKG" 2>/dev/null || echo none)"
if ! device_alive; then
  echo "::error::emulator died after launch"
  echo "--- last logcat lines before death ---"
  tail -n 120 "$OUT/logcat-live.txt" 2>/dev/null || true
  exit 1
fi
shot 01_onboarding
dump_ui; cp "$OUT/ui.xml" "$OUT/ui_onboarding.xml" || true
# Onboarding: Continue x3, then the last step button.
for i in 1 2 3 4; do tap_text "Continue" || tap_xy 875 2230; done
sleep 3
shot 02_disclaimer
tap_text "I understand" || tap_xy 540 1500
sleep 6
shot 03_first_paywall
timeout 20 adb logcat -d 2>/dev/null | grep -E 'Billing:|AdsInit:' | tail -20 || true
# Close first paywall (X) -> discount offer; close that -> home.
tap_xy 70 190
shot 04_discount_offer
dump_ui; cp "$OUT/ui.xml" "$OUT/ui_discount.xml" || true
if grep -qi 'special price' "$OUT/ui_discount.xml"; then echo "OK: discount offer shown"; else echo "::error::discount offer not shown"; FAIL=1; fi
tap_xy 70 190
sleep 3
shot 05_home
wait_log "AdsInit: ready" 60 "ads SDK ready" || true
wait_log "AdsInit: banner loaded" 90 "banner loaded" || true
sleep 3
shot 06_home_banner_above_nav
dump_ui; cp "$OUT/ui.xml" "$OUT/ui_home.xml" || true
if grep -q 'Free open:' "$OUT/ui_home.xml"; then echo "OK: free open count visible"; else echo "::error::free open count not found in UI dump"; FAIL=1; fi
if grep -q '252 of 720' "$OUT/ui_home.xml"; then echo "OK: free tier 252 of 720 visible"; else echo "::error::expected free tier 252 of 720 on Home"; FAIL=1; fi
if grep -qi 'skill route' "$OUT/ui_home.xml"; then echo "OK: skill route home"; else echo "WARN: skill route heading below fold"; fi
# Rewarded entry on Home, visible before free quota ends.
if tap_text "open +10 in this section"; then
  wait_log "AdsInit: rewarded shown" 60 "rewarded shown" || true
  sleep 3; shot 07_rewarded_shown
  wait_log "AdsInit: rewarded earned" 90 "rewarded earned (+10)" || true
  shot 08_rewarded_after
  close_ad
  wait_log "AdsInit: rewarded dismissed" 30 "rewarded dismissed" || true
else
  echo "::error::rewarded entry not found on Home"; FAIL=1
fi
sleep 3
shot 09_home_after_rewarded
# Practice tab: native ad in list + locked counts.
tap_text "Practice" || tap_xy 324 2240
sleep 3
adb shell input swipe 540 1800 540 700 400; sleep 2
wait_log "AdsInit: native loaded" 60 "native loaded" || true
sleep 3
shot 10_practice_native
# Locked entry: expand a station and open the Pro paywall, then close it.
adb shell input swipe 540 700 540 1800 400; sleep 2
if tap_text "Listening"; then
  sleep 2
  adb shell input swipe 540 1800 540 900 400; sleep 2
  if tap_text "Open all with Pro"; then
    sleep 3; shot 10b_locked_paywall
    tap_xy 70 190
    sleep 3; shot 10c_after_locked_paywall
  else
    echo "WARN: locked Pro entry not found"
  fi
fi
# Settings: WhatsApp button, no number as text.
tap_text "Settings" || tap_xy 961 2240
sleep 3
adb shell input swipe 540 1800 540 600 400; sleep 2
shot 11_settings
dump_ui; cp "$OUT/ui.xml" "$OUT/ui_settings.xml" || true
if grep -qE '905510185488|963933025098' "$OUT/ui_settings.xml"; then echo "::error::phone number shown as text"; FAIL=1; else echo "OK: no phone number as text"; fi
# App-open on resume after a real background stay.
tap_text "Journey" || tap_xy 113 2240
sleep 35
adb shell input keyevent KEYCODE_HOME; sleep 20
adb shell am start -W -n "$PKG/.MainActivity" >/dev/null 2>&1 || true
wait_log "AdsInit: appopen shown" 60 "app-open shown on resume" || true
sleep 3; shot 12_appopen_resume
# App-open test creative dismisses via "Continue to app"; blind corner
# taps here hit Home's stats icon and strand the run off-tab (runs
# 50051861069..50067098774 all failed the next step for this reason).
tap_text "Continue to app" || true
sleep 3
tap_text "Journey" || tap_xy 113 2240
sleep 35
# Interstitial at a natural break: daily (1 question) -> results -> home.
# Practice All-questions is a 42-question session and never reaches
# results in proof (run 50073774743); the daily ticket does. Scroll Home
# until the stub is tappable (app-open dismissal is fixed now).
FOUND_DAILY=0
for i in 1 2 3 4 5 6 7 8 9 10 11 12; do
  if tap_text "Question of the day"; then FOUND_DAILY=1; break; fi
  adb shell input swipe 540 1700 540 800 400; sleep 2
done
if [ "$FOUND_DAILY" -eq 1 ]; then
  sleep 3
  shot 13_quiz_daily
  # Read-aloud (device voice): outcome must be played/interrupted/failed.
  if tap_text "Read aloud"; then
    wait_log "TTS: " 45 "read-aloud outcome" || true
    timeout 20 adb logcat -d 2>/dev/null | grep 'TTS:' | tail -3 || true
    shot 13b_read_aloud
  else
    echo "::error::read aloud button not found"; FAIL=1
  fi
  tap_text "Choice A" || adb shell input tap 540 1100
  sleep 2
  tap_text "Check" || tap_xy 540 2250
  sleep 2; shot 13c_checked
  dump_ui; cp "$OUT/ui.xml" "$OUT/ui_checked.xml" || true
  if grep -qi 'Explanation' "$OUT/ui_checked.xml"; then echo "OK: explanation shown immediately after answer"; else adb shell input swipe 540 1600 540 800 400; sleep 2; dump_ui; cp "$OUT/ui.xml" "$OUT/ui_checked.xml" || true; grep -qi 'Explanation' "$OUT/ui_checked.xml" && echo "OK: explanation shown after scroll" || { echo "::error::explanation not shown after answer"; FAIL=1; }; fi
  # All-questions set is long; answer through until results (Back to
  # home appears), max 130 questions, then interstitial on leaving.
  for q in $(seq 1 25); do
    if tap_text "Finish"; then break; fi
    dump_ui; cp "$OUT/ui.xml" "$OUT/ui_quiz.xml" || true
    if grep -qi 'Back to home' "$OUT/ui_quiz.xml"; then break; fi
    tap_text "Next" || tap_xy 540 2250
    sleep 2
    tap_text "Choice A" || adb shell input tap 540 1100
    sleep 1
    tap_text "Check" || tap_xy 540 2250
    sleep 2
  done
  sleep 3; shot 14_results
  # Back-to-home button can sit below the fold; scroll until tappable.
  # (Blind bottom tap hits the nav bar and bypasses the interstitial.)
  for i in 1 2 3 4 5; do
    if tap_text "Back to home"; then break; fi
    adb shell input swipe 540 1700 540 800 400; sleep 2
  done
  wait_log "AdsInit: interstitial shown" 45 "interstitial shown" || true
  sleep 3; shot 15_interstitial_shown
  close_ad
else
  echo "::error::daily question entry not found"; FAIL=1
fi
# Launcher icon.
adb shell input keyevent KEYCODE_HOME; sleep 3
adb shell monkey -p com.google.android.apps.nexuslauncher -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1 || true
sleep 2
adb shell input swipe 540 2000 540 800 400; sleep 3
shot 16_launcher
timeout 30 adb logcat -d > "$OUT/logcat.txt" 2>&1 || true
grep -E 'AdsInit:|Billing:' "$OUT/logcat.txt" | tail -40 || true
if grep -q 'FATAL EXCEPTION' "$OUT/logcat.txt"; then echo "::error::FATAL EXCEPTION"; FAIL=1; fi
ls -la "$OUT"
if [ "$FAIL" -ne 0 ]; then echo "RESULT RELEASE-PROOF FAILED"; exit 1; fi
echo "RESULT RELEASE-PROOF PASS"
