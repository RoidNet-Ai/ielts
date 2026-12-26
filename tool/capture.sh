#!/usr/bin/env bash
set -u
run_capture() {
  loc=$1; size=$2; w=$3; h=$4; dens=$5
  adb shell wm size ${w}x${h}
  adb shell wm density $dens
  sleep 2
  flutter drive --driver=test_driver/integration_test.dart --target=integration_test/capture_test.dart -d emulator-5554 --dart-define=CAPTURE_LOCALE=$loc --dart-define=CAPTURE_SIZE=$size --dart-define=CAPTURE_MODE=true || echo "CAPTURE_FAIL $loc $size"
  mkdir -p captures/$loc-$size
  adb pull /storage/emulated/0/Android/data/com.roidnet.ielts/files/captures/$loc-$size/. captures/$loc-$size/ || echo "PULL_FAIL $loc $size"
  ls -la captures/$loc-$size || true
}
run_capture en phone 1170 2532 480
run_capture ar phone 1170 2532 480
run_capture tr phone 1170 2532 480
run_capture en tablet 2048 2732 320
run_capture ar tablet 2048 2732 320
run_capture tr tablet 2048 2732 320
adb shell wm size reset; adb shell wm density reset
find captures -name '*.png' | sort
echo "CAPTURE_COUNT $(find captures -name '*.png' | wc -l)"
