#!/usr/bin/env python3
"""Inspect / fix Google Play listing images for com.roidnet.ielts via Play Developer API.
Modes: inspect (read-only edit, deleted after), apply (upload icon/feature/screenshots, commit).
Never prints secrets."""
import os, sys, json, io
from google.oauth2 import service_account
from googleapiclient.discovery import build
from googleapiclient.http import MediaIoBaseUpload
from PIL import Image

PKG = "com.roidnet.ielts"
MODE = sys.argv[1] if len(sys.argv) > 1 else "inspect"

creds = service_account.Credentials.from_service_account_info(
    json.loads(os.environ["PLAY_SA_JSON"]),
    scopes=["https://www.googleapis.com/auth/androidpublisher"])
svc = build("androidpublisher", "v3", credentials=creds, cache_discovery=False)
edits = svc.edits()
edit = edits.insert(packageName=PKG, body={}).execute()
eid = edit["id"]
print("EDIT", eid)

def img_info(path):
    with Image.open(path) as im:
        return im.size, im.mode

try:
    listings = edits.listings().list(packageName=PKG, editId=eid).execute().get("listings", [])
    locales = [l["language"] for l in listings]
    print("LOCALES", locales)
    for l in listings:
        print("LISTING", l["language"], "| title:", l.get("title"),
              "| short:", len(l.get("shortDescription") or ""),
              "| full:", len(l.get("fullDescription") or ""))
    for loc in locales:
        for typ in ["icon", "featureGraphic", "phoneScreenshots", "sevenInchScreenshots", "tenInchScreenshots"]:
            r = edits.images().list(packageName=PKG, editId=eid, language=loc, imageType=typ).execute()
            imgs = r.get("images", [])
            print("IMAGES", loc, typ, len(imgs), [i.get("sha256", "")[:12] for i in imgs][:3])
    tracks = edits.tracks().list(packageName=PKG, editId=eid).execute().get("tracks", [])
    for t in tracks:
        for rel in t.get("releases", []):
            print("TRACK", t["track"], "| status:", rel.get("status"),
                  "| codes:", rel.get("versionCodes"), "| name:", rel.get("name"),
                  "| notes:", [(n["language"], len(n.get("text") or "")) for n in rel.get("releaseNotes", [])])
    bundles = edits.bundles().list(packageName=PKG, editId=eid).execute().get("bundles", [])
    print("BUNDLES", [(b["versionCode"], b.get("sha256", "")[:12]) for b in bundles])

    # Repo asset dimensions
    for p in ["store/assets/icon.png", "assets/icon/icon.png",
              "store/assets/feature_graphic.png",
              "store/fastlane/metadata/android/en-US/images/featureGraphic.png",
              "store/fastlane/metadata/android/ar/images/featureGraphic.png"]:
        if os.path.exists(p):
            print("ASSET", p, img_info(p), os.path.getsize(p))

    if MODE == "apply":
        # Prepare 512x512 icon and 1024x500 feature from repo art
        icon_src = "store/assets/icon.png"
        with Image.open(icon_src) as im:
            icon = im.convert("RGBA")
            if icon.size != (512, 512):
                icon = icon.resize((512, 512), Image.LANCZOS)
            buf = io.BytesIO(); icon.save(buf, "PNG"); icon_bytes = buf.getvalue()
        feat_bytes = None
        with Image.open("store/assets/feature_graphic.png") as im:
            print("FEATURE_SRC_SIZE", im.size)
            if im.size == (1024, 500):
                buf = io.BytesIO(); im.convert("RGB").save(buf, "PNG"); feat_bytes = buf.getvalue()
        shot_dirs = {"en-US": "store/fastlane/metadata/android/en-US/images/phoneScreenshots",
                     "ar": "store/fastlane/metadata/android/ar/images/phoneScreenshots"}
        for loc in locales:
            # icon: delete existing then upload
            edits.images().deleteall(packageName=PKG, editId=eid, language=loc, imageType="icon").execute()
            r = edits.images().upload(packageName=PKG, editId=eid, language=loc, imageType="icon",
                media_body=MediaIoBaseUpload(io.BytesIO(icon_bytes), mimetype="image/png")).execute()
            print("UPLOADED icon", loc, r.get("image", {}).get("sha256", "")[:16])
            cur_feat = edits.images().list(packageName=PKG, editId=eid, language=loc,
                                           imageType="featureGraphic").execute().get("images", [])
            if feat_bytes and not cur_feat:
                edits.images().deleteall(packageName=PKG, editId=eid, language=loc, imageType="featureGraphic").execute()
                r = edits.images().upload(packageName=PKG, editId=eid, language=loc, imageType="featureGraphic",
                    media_body=MediaIoBaseUpload(io.BytesIO(feat_bytes), mimetype="image/png")).execute()
                print("UPLOADED featureGraphic", loc, r.get("image", {}).get("sha256", "")[:16])
            # screenshots only if locale has a repo dir and current count < 8
            d = shot_dirs.get(loc)
            if d and os.path.isdir(d):
                cur = edits.images().list(packageName=PKG, editId=eid, language=loc,
                                          imageType="phoneScreenshots").execute().get("images", [])
                print("SHOTS_BEFORE", loc, len(cur))
                if len(cur) < 8:
                    files = sorted(f for f in os.listdir(d) if f.lower().endswith(".png"))[:8]
                    edits.images().deleteall(packageName=PKG, editId=eid, language=loc,
                                             imageType="phoneScreenshots").execute()
                    for f in files:
                        with open(os.path.join(d, f), "rb") as fh:
                            data = fh.read()
                        r = edits.images().upload(packageName=PKG, editId=eid, language=loc,
                            imageType="phoneScreenshots",
                            media_body=MediaIoBaseUpload(io.BytesIO(data), mimetype="image/png")).execute()
                        print("UPLOADED shot", loc, f, r.get("image", {}).get("sha256", "")[:12])
        # validate + commit (changes not sent for review flag off: default commit)
        v = edits.validate(packageName=PKG, editId=eid).execute()
        print("VALIDATE_OK", v.get("id"))
        c = edits.commit(packageName=PKG, editId=eid).execute()
        print("COMMITTED", c.get("id"))
        eid = None
finally:
    if eid:
        try:
            edits.delete(packageName=PKG, editId=eid).execute()
            print("EDIT_DELETED")
        except Exception as e:
            print("EDIT_DELETE_FAIL", type(e).__name__)
print("DONE", MODE)
