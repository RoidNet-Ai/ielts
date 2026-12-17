#!/usr/bin/env python3
"""Read-only App Store Connect check for com.roidnet.ielts: does the app
exist, and which IAPs/subscriptions exist? Never submits anything.
Credentials come from CI secrets only and are never printed."""
import json, os, sys, time, urllib.error, urllib.request

try:
    import jwt  # PyJWT
except ImportError:
    print("RESULT PyJWT missing"); sys.exit(1)

KEY_ID = os.environ.get("ASC_KEY_ID", "")
ISSUER = os.environ.get("ASC_ISSUER_ID", "")
P8 = os.environ.get("ASC_KEY_P8", "")
BUNDLE = "com.roidnet.ielts"
if not (KEY_ID and ISSUER and P8):
    print("RESULT asc secrets missing"); sys.exit(0)
pem = P8.strip().strip('"').strip("'").replace("\\n", "\n")
if "BEGIN" not in pem:
    body = "".join(pem.split())
    lines = [body[i:i+64] for i in range(0, len(body), 64)]
    pem = "-----BEGIN PRIVATE KEY-----\n" + "\n".join(lines) + "\n-----END PRIVATE KEY-----\n"
now = int(time.time())
token = jwt.encode(
    {"iss": ISSUER, "iat": now, "exp": now + 900, "aud": "appstoreconnect-v1"},
    pem, algorithm="ES256", headers={"kid": KEY_ID, "typ": "JWT"})

def get(path):
    req = urllib.request.Request(
        "https://api.appstoreconnect.apple.com" + path,
        headers={"Authorization": "Bearer " + token})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            return r.status, json.loads(r.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8", "replace")
        try: return e.code, json.loads(raw)
        except Exception: return e.code, {"raw": raw[:400]}

status, data = get(f"/v1/apps?filter[bundleId]={BUNDLE}&limit=5")
print("ASC apps filter ->", status)
apps = data.get("data", []) if isinstance(data, dict) else []
if not apps:
    print("ASC_APP_FOUND False bundle", BUNDLE)
    print("RESULT asc app does not exist yet (creation needs App Store Connect)")
    sys.exit(0)
app = apps[0]
print("ASC_APP_FOUND True id", app["id"],
      "name", (app.get("attributes") or {}).get("name"))
for label, path in [
    ("IAP", f"/v1/apps/{app['id']}/inAppPurchasesV2?limit=50"),
    ("SUB_GROUPS", f"/v1/apps/{app['id']}/subscriptionGroups?limit=10"),
    ("VERSIONS", f"/v1/apps/{app['id']}/appStoreVersions?limit=5"),
]:
    status, data = get(path)
    items = data.get("data", []) if isinstance(data, dict) else []
    print(label, status, len(items))
    for it in items:
        at = it.get("attributes") or {}
        print(" ", it["id"], at.get("productId") or at.get("referenceName"),
              at.get("state") or at.get("appStoreState") or at.get("versionString"))
