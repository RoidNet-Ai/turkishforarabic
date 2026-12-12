#!/usr/bin/env python3
"""ASC product-page assets for turkishforarabic (ported from yds asc_assets).

Modes:
  inspect  read-only: screenshots, placements, asset library, previews
  place    upload store/ios/header/<locale>.png (3840x1646) and
           store/ios/search/<locale>.png (3840x2560) to the Asset Library
           and place them per locale; skips placements that already exist.
Few, deliberate ASC calls with pauses; stops immediately on 429.
Never submits for review. Credentials from CI env only, never printed.
"""
import json, os, sys, time
import jwt, requests

API = "https://api.appstoreconnect.apple.com"
APP_ID = os.environ.get("ASC_APP_ID", "6844229229")
LOCALES = ["ar-SA", "en-US", "tr"]
PLACEMENTS = [("header", "PRODUCT_PAGE_HEADER_ASSET"),
              ("search", "APP_STORE_SEARCH_RESULTS_ASSET")]

class Client:
    def token(self):
        now = int(time.time())
        return jwt.encode({"iss": os.environ["ASC_ISSUER_ID"], "iat": now,
                           "exp": now + 900, "aud": "appstoreconnect-v1"},
                          os.environ["ASC_KEY_P8"], algorithm="ES256",
                          headers={"kid": os.environ["ASC_KEY_ID"], "typ": "JWT"})
    def call(self, method, path, body=None, params=None):
        headers = {"Authorization": "Bearer " + self.token()}
        if body is not None:
            headers["Content-Type"] = "application/json"
        r = requests.request(method, API + path, headers=headers,
                             params=params, json=body, timeout=120)
        if r.status_code == 429:
            print("STOP 429 RATE_LIMIT_EXCEEDED on", method, path)
            sys.exit(2)
        try:
            data = r.json()
        except ValueError:
            data = {"raw": r.text[:500]}
        return r.status_code, data
    def all(self, path, params=None):
        out, url = [], path
        while url:
            status, data = self.call("GET", url, params=params)
            if status >= 400:
                print("GET", url, status, json.dumps(data)[:400]); return out
            out.extend(data.get("data", []))
            nxt = (data.get("links") or {}).get("next")
            url = nxt[len(API):] if nxt else None
            params = None
        return out

def editable_version(client):
    vers = client.all(f"/v1/apps/{APP_ID}/appStoreVersions",
                      params={"filter[platform]": "IOS", "limit": 10})
    for v in vers:
        print("VERSION", v["attributes"].get("versionString"),
              v["attributes"].get("appStoreState"))
    editable = [v for v in vers if v["attributes"].get("appStoreState") in
                ("PREPARE_FOR_SUBMISSION", "DEVELOPER_REJECTED", "REJECTED",
                 "METADATA_REJECTED", "INVALID_BINARY")]
    return (editable or vers)[0]

def inspect(client):
    ver = editable_version(client)
    locs = client.all(
        f"/v1/appStoreVersions/{ver['id']}/appStoreVersionLocalizations",
        params={"limit": 50})
    summary = {}
    for loc in sorted(locs, key=lambda x: x["attributes"].get("locale", "")):
        locale = loc["attributes"].get("locale")
        sets = client.all(
            f"/v1/appStoreVersionLocalizations/{loc['id']}/appScreenshotSets",
            params={"include": "appScreenshots", "limit": 50})
        # include not returned via all(); count via relationships is absent,
        # so fetch shots per set (few sets).
        parts = {}
        for s in sets:
            shots = client.all(f"/v1/appScreenshotSets/{s['id']}/appScreenshots",
                               params={"limit": 50})
            states = {}
            dims = set()
            for sh in shots:
                a = sh["attributes"]
                st = (a.get("assetDeliveryState") or {}).get("state")
                states[st] = states.get(st, 0) + 1
                img = a.get("imageAsset") or {}
                dims.add(f"{img.get('width')}x{img.get('height')}")
            parts[s["attributes"].get("screenshotDisplayType")] = {
                "count": len(shots), "states": states, "dims": sorted(dims)}
        placements = client.all(
            f"/v1/appStoreVersionLocalizations/{loc['id']}/placements",
            params={"limit": 200})
        ptypes = {}
        for p in placements:
            a = p["attributes"]
            key = a.get("placementType")
            ptypes.setdefault(key, []).append(a.get("state"))
        previews = client.all(
            f"/v1/appStoreVersionLocalizations/{loc['id']}/appPreviewSets",
            params={"limit": 50})
        summary[locale] = {"screenshots": parts, "placements": ptypes,
                           "previewSets": len(previews)}
        print("LOC", locale, json.dumps(summary[locale]))
    status, lib = client.call("GET", f"/v1/apps/{APP_ID}/assetLibrary")
    if status < 400 and lib.get("data"):
        lib_id = lib["data"]["id"]
        images = client.all(f"/v1/appAssetLibraries/{lib_id}/images",
                            params={"limit": 200})
        cats = {}
        for im in images:
            a = im["attributes"]
            key = f"{a.get('category')}/{a.get('state')}"
            cats[key] = cats.get(key, 0) + 1
            if a.get("category") == "CREATIVE_ASSETS":
                print("CREATIVE", a.get("referenceName"), a.get("state"),
                      a.get("specId"))
        print("ASSETLIBRARY", lib_id, "images", len(images), cats)
    print("SUMMARY_JSON", json.dumps(summary))
    return ver, {l["attributes"].get("locale"): l for l in locs}

def upload_image(client, lib_id, path, reference):
    data = open(path, "rb").read()
    status, body = client.call("POST", "/v1/appAssetLibraryImages", {
        "data": {"type": "appAssetLibraryImages",
                 "attributes": {"fileName": os.path.basename(path),
                                "fileSize": len(data),
                                "category": "CREATIVE_ASSETS",
                                "referenceName": reference},
                 "relationships": {"assetLibrary": {
                     "data": {"type": "appAssetLibraries", "id": lib_id}}}}})
    print("UPLOAD reserve", reference, status)
    if status >= 400:
        print(json.dumps(body)[:800]); return None
    image = body["data"]
    for op in image["attributes"].get("uploadOperations", []):
        headers = {h["name"]: h["value"] for h in op.get("requestHeaders", [])}
        part = data[op["offset"]:op["offset"] + op["length"]]
        r = requests.request(op["method"], op["url"], headers=headers,
                             data=part, timeout=300)
        print("UPLOAD part", r.status_code, len(part))
        if r.status_code >= 400:
            print(r.text[:400]); return None
    status, body = client.call("PATCH", f"/v1/appAssetLibraryImages/{image['id']}", {
        "data": {"type": "appAssetLibraryImages", "id": image["id"],
                 "attributes": {"uploaded": True}}})
    print("UPLOAD commit", reference, status)
    if status >= 400:
        print(json.dumps(body)[:800]); return None
    for _ in range(24):
        time.sleep(10)
        status, body = client.call("GET", f"/v1/appAssetLibraryImages/{image['id']}")
        a = body.get("data", {}).get("attributes", {})
        print("UPLOAD state", reference, a.get("state"))
        if a.get("state") in ("PREPARE_FOR_SUBMISSION", "FAILED", "APPROVED",
                              "ACTIVE"):
            print("UPLOAD done", reference, image["id"], a.get("specId"),
                  a.get("stateDetails"))
            return image["id"] if a.get("state") != "FAILED" else None
    return image["id"]

def place(client):
    ver, locs = inspect(client)
    status, lib = client.call("GET", f"/v1/apps/{APP_ID}/assetLibrary")
    lib_id = lib["data"]["id"]
    for locale in LOCALES:
        if locale not in locs:
            print("PLACE skip no locale", locale); continue
        existing = client.all(
            f"/v1/appStoreVersionLocalizations/{locs[locale]['id']}/placements",
            params={"limit": 200})
        have = {p["attributes"].get("placementType") for p in existing}
        for kind, ptype in PLACEMENTS:
            if ptype in have:
                print("PLACE exists", locale, ptype); continue
            path = f"store/ios/{kind}/{locale}.png"
            if not os.path.exists(path):
                print("PLACE missing file", path); continue
            reference = f"turkishforarabic {kind} {locale}"
            existing_imgs = client.all(
                f"/v1/appAssetLibraries/{lib_id}/images", params={"limit": 200})
            image_id = next((im["id"] for im in existing_imgs
                             if im["attributes"].get("referenceName") == reference
                             and im["attributes"].get("state") != "FAILED"), None)
            if image_id:
                print("PLACE reuse library image", reference, image_id)
            else:
                image_id = upload_image(client, lib_id, path, reference)
            if not image_id:
                continue
            time.sleep(3)
            status, body = client.call("POST", "/v1/appAssetLibraryPlacements", {
                "data": {"type": "appAssetLibraryPlacements",
                         "attributes": {"placementType": ptype},
                         "relationships": {
                             "image": {"data": {"type": "appAssetLibraryImages",
                                                "id": image_id}},
                             "appStoreVersionLocalization": {
                                 "data": {"type": "appStoreVersionLocalizations",
                                          "id": locs[locale]["id"]}}}}})
            print("PLACE", kind, locale, ptype, status)
            print(json.dumps(body)[:1000])
            time.sleep(3)
    print("PLACE final state:")
    inspect(client)
    return 0

def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else "inspect"
    client = Client()
    if mode == "place":
        return place(client)
    inspect(client)
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
