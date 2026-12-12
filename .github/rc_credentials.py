#!/usr/bin/env python3
"""Push store credentials from CI secrets into RevenueCat (flags only in logs)."""
import json, os, sys, urllib.error, urllib.request

BASE = "https://api.revenuecat.com/v2"
PROJECT = os.environ["RC_PROJECT_ID"]
IOS_APP = os.environ["RC_IOS_APP_ID"]
ANDROID_APP = os.environ["RC_ANDROID_APP_ID"]
TOKEN = os.environ["REVENUECAT_DEV_KEY"]

def call(method, path, body=None):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(BASE + path, data=data, method=method, headers={
        "Authorization": "Bearer " + TOKEN, "Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as resp:
            return resp.status, json.loads(resp.read().decode() or "{}")
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8", "replace")
        try:
            parsed = json.loads(raw)
            msg = parsed.get("message") or parsed.get("type") or "error"
        except json.JSONDecodeError:
            msg = "non-json error"
        return e.code, {"message": str(msg)[:300]}

def pem(value):
    v = (value or "").strip()
    if "\\n" in v and "\n" not in v:
        v = v.replace("\\n", "\n")
    return v

def flags():
    status, data = call("GET", f"/projects/{PROJECT}/apps?limit=100")
    if status != 200:
        print(f"GET apps failed: {status} {data.get('message')}")
        sys.exit(1)
    out = {}
    for app in data.get("items", []):
        if app["id"] == IOS_APP:
            a = app.get("app_store", {})
            out["asc_api_key"] = a.get("app_store_connect_api_key_configured")
            out["subscription_key"] = a.get("subscription_key_configured")
            out["vendor_number_set"] = bool(a.get("app_store_connect_vendor_number"))
        if app["id"] == ANDROID_APP:
            p = app.get("play_store", {})
            out["play_sa"] = p.get("play_service_account_credentials_configured")
    return out

before = flags()
print("flags_before:", json.dumps(before))

ios_body = {"app_store": {
    "app_store_connect_api_key": pem(os.environ["ASC_KEY_P8"]),
    "app_store_connect_api_key_id": os.environ["ASC_KEY_ID"].strip(),
    "app_store_connect_api_key_issuer": os.environ["ASC_ISSUER_ID"].strip(),
    "subscription_private_key": pem(os.environ["ASC_SUBSCRIPTION_KEY_P8"]),
    "subscription_key_id": os.environ["ASC_SUBSCRIPTION_KEY_ID"].strip(),
    "subscription_key_issuer": os.environ["ASC_SUBSCRIPTION_ISSUER_ID"].strip(),
}}
vendor = os.environ.get("ASC_VENDOR_NUMBER", "").strip()
if vendor:
    ios_body["app_store"]["app_store_connect_vendor_number"] = vendor

status, data = call("POST", f"/projects/{PROJECT}/apps/{IOS_APP}", ios_body)
print(f"POST ios app update: {status}" + ("" if status == 200 else f" {data.get('message')}"))
if status != 200:
    sys.exit(1)

if not before.get("play_sa"):
    sa = os.environ.get("GOOGLE_PLAY_SERVICE_ACCOUNT_JSON") or os.environ.get("FIREBASE_SA_JSON") or ""
    if sa.strip():
        status, data = call("POST", f"/projects/{PROJECT}/apps/{ANDROID_APP}",
                            {"play_store": {"play_service_account_credentials_json": sa.strip()}})
        print(f"POST android app update: {status}" + ("" if status == 200 else f" {data.get('message')}"))
        if status != 200:
            sys.exit(1)
    else:
        print("play_sa missing and no SA secret available")

after = flags()
print("flags_after:", json.dumps(after))
ok = after.get("asc_api_key") and after.get("subscription_key") and after.get("play_sa")
print("RESULT:", "OK" if ok else "INCOMPLETE")
sys.exit(0 if ok else 1)
