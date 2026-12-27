#!/usr/bin/env python3
"""IELTS store finish: upload final images, metadata, notes; submit Apple;
send Play production for review; read everything back. CI secrets only."""
import hashlib, json, os, sys, time
import requests, jwt
from google.oauth2 import service_account
from google.auth.transport.requests import Request as GRequest

MODE = sys.argv[1] if len(sys.argv) > 1 else 'inspect'
BUNDLE = 'com.roidnet.ielts'
ROOT = os.getcwd()
FINAL = os.path.join(ROOT, 'store/final')
META = os.path.join(ROOT, 'store/fastlane/metadata')
fails = []
def log(*a): print(*a, flush=True)
def fail(m): fails.append(m); log('FAIL', m)

# ---------- ASC ----------
def asc_token():
    pem = os.environ['ASC_KEY_P8'].strip().replace('\\n', '\n')
    if 'BEGIN' not in pem:
        import base64
        try: pem = base64.b64decode(pem).decode()
        except Exception:
            body = ''.join(pem.split()); lines=[body[i:i+64] for i in range(0,len(body),64)]
            pem = '-----BEGIN PRIVATE KEY-----\n'+'\n'.join(lines)+'\n-----END PRIVATE KEY-----\n'
    now = int(time.time())
    return jwt.encode({'iss': os.environ['ASC_ISSUER_ID'], 'iat': now, 'exp': now+1200,
                       'aud': 'appstoreconnect-v1'}, pem, algorithm='ES256',
                      headers={'kid': os.environ['ASC_KEY_ID'], 'typ': 'JWT'})
AH = {'Authorization': 'Bearer ' + asc_token(), 'Content-Type': 'application/json'}
API = 'https://api.appstoreconnect.apple.com'
def asc(method, path, body=None, ok=(200,201,204)):
    r = requests.request(method, API+path, headers=AH, json=body, timeout=120)
    if r.status_code not in ok:
        log('ASC', method, path, r.status_code, r.text[:500])
    return r.status_code, (r.json() if r.text else {})
def asc_all(path):
    out=[]; url=path
    while url:
        s,d = asc('GET', url)
        out += d.get('data', [])
        nxt = (d.get('links') or {}).get('next')
        url = nxt.replace(API,'') if nxt else None
    return out

def read_meta(loc, name):
    p = os.path.join(META, loc, name)
    return open(p).read().strip() if os.path.exists(p) else ''

def apple():
    s,d = asc('GET', f'/v1/apps?filter[bundleId]={BUNDLE}&limit=5')
    app = d['data'][0]; app_id = app['id']
    log('ASC_APP', app_id, app['attributes'].get('name'), app['attributes'].get('bundleId'))
    versions = asc_all(f'/v1/apps/{app_id}/appStoreVersions?limit=10')
    for v in versions:
        a=v['attributes']; log('ASC_VERSION', v['id'], a.get('versionString'), a.get('appStoreState'), a.get('releaseType'))
    ver = next((v for v in versions if v['attributes'].get('appStoreState') in
                ('PREPARE_FOR_SUBMISSION','DEVELOPER_REJECTED','REJECTED','METADATA_REJECTED')), versions[0] if versions else None)
    if not ver: fail('no ASC version'); return
    vid = ver['id']
    builds = asc_all(f'/v1/builds?filter[app]={app_id}&limit=20&sort=-uploadedDate')
    for b in builds[:5]:
        a=b['attributes']; log('ASC_BUILD', b['id'], a.get('version'), a.get('processingState'), a.get('uploadedDate'))
    build = next((b for b in builds if b['attributes'].get('version')=='4' and b['attributes'].get('processingState')=='VALID'), None)
    if not build: fail('build 4 VALID not found')
    if MODE not in ('apply','submit'):
        locs = asc_all(f'/v1/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=20')
        for l in locs: log('ASC_LOC', l['id'], l['attributes'].get('locale'))
        return
    # version attrs: AFTER_APPROVAL + copyright
    asc('PATCH', f'/v1/appStoreVersions/{vid}', {'data':{'type':'appStoreVersions','id':vid,
        'attributes':{'releaseType':'AFTER_APPROVAL','copyright':'2026 RoidNet'}}})
    if build:
        asc('PATCH', f'/v1/appStoreVersions/{vid}/relationships/build',
            {'data':{'type':'builds','id':build['id']}})
    # app info localizations (name/subtitle/privacy)
    infos = asc_all(f'/v1/apps/{app_id}/appInfos?limit=5')
    loc_map = {'en-US':'en','ar-SA':'ar','tr':'tr'}
    for info in infos:
        ilocs = asc_all(f"/v1/appInfos/{info['id']}/appInfoLocalizations?limit=20")
        have = {l['attributes']['locale']: l for l in ilocs}
        for loc, short in loc_map.items():
            attrs = {'name': read_meta(loc,'name.txt'), 'subtitle': read_meta(loc,'subtitle.txt'),
                     'privacyPolicyUrl':'https://roidnet.com/links/app-privacy.html'}
            if loc in have:
                asc('PATCH', f"/v1/appInfoLocalizations/{have[loc]['id']}",
                    {'data':{'type':'appInfoLocalizations','id':have[loc]['id'],'attributes':attrs}})
            else:
                asc('POST','/v1/appInfoLocalizations',{'data':{'type':'appInfoLocalizations',
                    'attributes':{'locale':loc, **attrs},
                    'relationships':{'appInfo':{'data':{'type':'appInfos','id':info['id']}}}}})
            log('ASC_INFO_LOC', loc, attrs['name'])
    # version localizations + screenshots
    locs = asc_all(f'/v1/appStoreVersions/{vid}/appStoreVersionLocalizations?limit=20')
    have = {l['attributes']['locale']: l for l in locs}
    for loc, short in loc_map.items():
        attrs = {'description': read_meta(loc,'description.txt'),
                 'keywords': read_meta(loc,'keywords.txt'),
                 'promotionalText': read_meta(loc,'promotional_text.txt'),
                 'supportUrl':'https://roidnet.com',
                 'marketingUrl':'https://roidnet.com',
                 }
        attrs = {k:v for k,v in attrs.items() if v}
        if loc in have:
            lid = have[loc]['id']
            asc('PATCH', f'/v1/appStoreVersionLocalizations/{lid}',
                {'data':{'type':'appStoreVersionLocalizations','id':lid,'attributes':attrs}})
        else:
            s,d = asc('POST','/v1/appStoreVersionLocalizations',{'data':{'type':'appStoreVersionLocalizations',
                'attributes':{'locale':loc, **attrs},
                'relationships':{'appStoreVersion':{'data':{'type':'appStoreVersions','id':vid}}}}})
            lid = d['data']['id']
        log('ASC_VER_LOC', loc, lid)
        for disp, folder in [('APP_IPHONE_67','apple-iphone'), ('APP_IPAD_PRO_3GEN_129','apple-ipad')]:
            if MODE=='submit':
                log('ASC_SHOTS_SKIP', loc, disp)
            else:
                upload_screenshots(lid, disp, os.path.join(FINAL, short, folder), loc)
    # review detail notes + contact
    notes = open(os.path.join(ROOT,'docs/store/app-review-notes.txt')).read().strip()[:3900]
    s,d = asc('GET', f'/v1/appStoreVersions/{vid}/appStoreReviewDetail')
    rd = d.get('data')
    attrs = {'notes': notes, 'contactPhone': '+905510185488',
             'contactEmail': 'info@roidnet.com'}
    if rd:
        cur = rd['attributes']
        attrs['contactFirstName'] = cur.get('contactFirstName') or 'Muhammad'
        attrs['contactLastName'] = cur.get('contactLastName') or 'Wafaee'
        asc('PATCH', f"/v1/appStoreReviewDetails/{rd['id']}",
            {'data':{'type':'appStoreReviewDetails','id':rd['id'],'attributes':attrs}})
        log('ASC_REVIEW_DETAIL patched', rd['id'], 'notes_len', len(notes))
    else:
        attrs.update({'contactFirstName':'Muhammad','contactLastName':'Wafaee'})
        s,d = asc('POST','/v1/appStoreReviewDetails',{'data':{'type':'appStoreReviewDetails',
            'attributes':attrs,'relationships':{'appStoreVersion':{'data':{'type':'appStoreVersions','id':vid}}}}})
        log('ASC_REVIEW_DETAIL created', s)
    # availability all territories
    s,d = asc('GET', f'/v1/apps/{app_id}/appAvailabilityV2')
    terr = [i for i in d.get('included',[]) if i['type']=='territoryAvailabilities']
    avail = [t for t in terr if t['attributes'].get('available')]
    log('ASC_AVAILABILITY', s, 'territories', len(terr), 'available', len(avail))
    if len(avail) < 175:
        all_terr = asc_all('/v1/territories?limit=200')
        log('ASC_TERRITORIES_TOTAL', len(all_terr))
        body = {'data':{'type':'appAvailabilities','attributes':{'availableInNewTerritories':True},
                'relationships':{'app':{'data':{'type':'apps','id':app_id}},
                'territoryAvailabilities':{'data':[
                    {'type':'territoryAvailabilities','id':f'${{new-{i}}}'} for i in range(len(all_terr))]}}},
                'included':[{'type':'territoryAvailabilities','id':f'${{new-{i}}}',
                    'attributes':{'available':True},
                    'relationships':{'territory':{'data':{'type':'territories','id':t['id']}}}}
                    for i,t in enumerate(all_terr)]}
        s,d = asc('POST','/v2/appAvailabilities', body)
        log('ASC_AVAILABILITY_POST', s)
        s,d = asc('GET', f'/v1/apps/{app_id}/appAvailabilityV2')
        terr = [i for i in d.get('included',[]) if i['type']=='territoryAvailabilities']
        avail = [t for t in terr if t['attributes'].get('available')]
        log('ASC_AVAILABILITY_READBACK', len(terr), len(avail))
    # products + prices
    iaps = asc_all(f'/v1/apps/{app_id}/inAppPurchasesV2?limit=50')
    groups = asc_all(f'/v1/apps/{app_id}/subscriptionGroups?limit=10')
    subs=[]
    for g in groups:
        subs += asc_all(f"/v1/subscriptionGroups/{g['id']}/subscriptions?limit=50")
    for p in iaps+subs:
        a=p['attributes']; log('ASC_PRODUCT', p['id'], a.get('productId'), a.get('state'))
    s,d = asc('GET', f'/v1/apps/{app_id}/appAvailabilityV2?include=territoryAvailabilities', ok=(200,404,400))
    log('ASC_AVAIL2', s, (d.get('data') or {}).get('id'), len(d.get('included',[])),
        len([x for x in d.get('included',[]) if x['attributes'].get('available')]),
        json.dumps((d.get('links') or {}))[:200])
    av_id = (d.get('data') or {}).get('id')
    if av_id:
        terr = asc_all(f'/v1/appAvailabilities/{av_id}/territoryAvailabilities?limit=200')
        log('ASC_AVAIL_TERR', len(terr), len([x for x in terr if x['attributes'].get('available')]))
    for pth in [f'/v2/appAvailabilities/{app_id}?include=territoryAvailabilities&limit%5BterritoryAvailabilities%5D=200',
                f'/v1/appAvailabilities/{app_id}/territoryAvailabilities?limit=200',
                f'/v2/appAvailabilities/{app_id}/territoryAvailabilities?limit=200']:
        s2,d2 = asc('GET', pth, ok=(200,400,404))
        inc = d2.get('included',[]) or d2.get('data',[])
        if isinstance(inc, dict): inc=[inc]
        log('ASC_AVAIL_TRY', pth.split('?')[0], s2, len(inc),
            len([x for x in inc if (x.get('attributes') or {}).get('available')]))
    # app price schedule (free) if missing
    s,d = asc('GET', f'/v1/apps/{app_id}/appPriceSchedule')
    log('ASC_PRICE_SCHEDULE', s, json.dumps(d)[:200])
    mp = asc_all(f'/v1/appPriceSchedules/{app_id}/manualPrices?limit=50&include=appPricePoint') if s==200 else []
    log('ASC_MANUAL_PRICES', [(x['id'], x['attributes']) for x in mp])
    if s != 200 or not d.get('data') or not mp:
        pts = asc_all(f'/v1/apps/{app_id}/appPricePoints?filter[territory]=USA&limit=200')
        free = next((p for p in pts if str(p['attributes'].get('customerPrice')) in ('0','0.0','0.00')), None)
        log('ASC_FREE_PRICE_POINT', free['id'] if free else None, len(pts))
        if free:
            body={'data':{'type':'appPriceSchedules','relationships':{
                'app':{'data':{'type':'apps','id':app_id}},
                'baseTerritory':{'data':{'type':'territories','id':'USA'}},
                'manualPrices':{'data':[{'type':'appPrices','id':'${price1}'}]}}},
                'included':[{'type':'appPrices','id':'${price1}','attributes':{'startDate':None},
                    'relationships':{'appPricePoint':{'data':{'type':'appPricePoints','id':free['id']}}}}]}
            s,d = asc('POST','/v1/appPriceSchedules',body)
            log('ASC_PRICE_SCHEDULE_POST', s, json.dumps(d)[:300])
    # submission: version + group + subs + iaps in one
    existing = [x for x in asc_all(f'/v1/apps/{app_id}/reviewSubmissions?limit=20')
                if x['attributes'].get('state') in ('READY_FOR_REVIEW','WAITING_FOR_REVIEW')]
    for x in subs:
        pr = asc_all(f"/v1/subscriptions/{x['id']}/prices?limit=200")
        log('ASC_SUB_PRICES', x['attributes'].get('productId'), len(pr))
    for x in iaps:
        s2,d2 = asc('GET', f"/v2/inAppPurchases/{x['id']}/iapPriceSchedule", ok=(200,404))
        log('ASC_IAP_PRICE_SCHEDULE', x['attributes'].get('productId'), s2)
    for x in existing:
        log('ASC_SUBMISSION_EXISTING', x['id'], x['attributes'].get('state'))
        its = asc_all(f"/v1/reviewSubmissions/{x['id']}/items?limit=50")
        for it in its:
            log('ASC_EXISTING_ITEM', it['id'], it['attributes'].get('state'),
                json.dumps(it.get('relationships',{}))[:300])
    if existing:
        sub_id = existing[0]['id']
        s, d = 200, {'data': existing[0]}
    else:
        s,d = asc('POST','/v1/reviewSubmissions',{'data':{'type':'reviewSubmissions',
            'attributes':{'platform':'IOS'},
            'relationships':{'app':{'data':{'type':'apps','id':app_id}}}}})
    if s not in (200,201):
        # reuse open submission
        open_subs = [x for x in asc_all(f'/v1/apps/{app_id}/reviewSubmissions?limit=20')
                     if x['attributes'].get('state') in ('READY_FOR_REVIEW','WAITING_FOR_REVIEW')]
        if not open_subs: fail(f'reviewSubmission create {s}'); return
        sub_id = open_subs[0]['id']; log('ASC_SUBMISSION_REUSE', sub_id, open_subs[0]['attributes'].get('state'))
    else:
        sub_id = d['data']['id']; log('ASC_SUBMISSION', sub_id)
    items = [('appStoreVersions', vid, 'appStoreVersion')]
    for g in groups:
        gvs = asc_all(f"/v1/subscriptionGroups/{g['id']}/versions?limit=10")
        log('ASC_GROUP_VERSIONS', g['id'], [(x['id'], x['attributes'].get('state')) for x in gvs])
        for gv in gvs:
            if gv['attributes'].get('state') in ('READY_TO_SUBMIT','PREPARE_FOR_SUBMISSION'):
                items.append(('subscriptionGroupVersions', gv['id'], 'subscriptionGroupVersion'))
    for x in subs:
        svs = asc_all(f"/v1/subscriptions/{x['id']}/versions?limit=10")
        log('ASC_SUB_VERSIONS', x['attributes'].get('productId'), [(y['id'], y['attributes'].get('state')) for y in svs])
        for sv in svs:
            if sv['attributes'].get('state') in ('READY_TO_SUBMIT','PREPARE_FOR_SUBMISSION'):
                items.append(('subscriptionVersions', sv['id'], 'subscriptionVersion'))
    for x in iaps:
        ivs = asc_all(f"/v2/inAppPurchases/{x['id']}/versions?limit=10")
        log('ASC_IAP_VERSIONS', x['attributes'].get('productId'), [(y['id'], y['attributes'].get('state')) for y in ivs])
        for iv in ivs:
            if iv['attributes'].get('state') not in ('APPROVED','REJECTED'):
                items.append(('inAppPurchaseVersions', iv['id'], 'inAppPurchaseVersion'))
    for typ, iid, key in items:
        rel = {'reviewSubmission':{'data':{'type':'reviewSubmissions','id':sub_id}},
               key:{'data':{'type':typ,'id':iid}}}
        s,d = asc('POST','/v1/reviewSubmissionItems',{'data':{'type':'reviewSubmissionItems','relationships':rel}}, ok=(200,201))
        log('ASC_SUB_ITEM', typ, iid, s)
    s,d = asc('PATCH', f'/v1/reviewSubmissions/{sub_id}',
              {'data':{'type':'reviewSubmissions','id':sub_id,'attributes':{'submitted':True}}})
    log('ASC_SUBMIT_PATCH', s)
    time.sleep(5)
    s,d = asc('GET', f'/v1/reviewSubmissions/{sub_id}?include=items')
    log('ASC_SUBMISSION_READBACK', d.get('data',{}).get('attributes'))
    for i in d.get('included',[]):
        log('ASC_SUB_ITEM_STATE', i['type'], i['id'], i['attributes'].get('state'))
    versions = asc_all(f'/v1/apps/{app_id}/appStoreVersions?limit=10')
    for v in versions:
        a=v['attributes']; log('ASC_VERSION_FINAL', a.get('versionString'), a.get('appStoreState'), a.get('releaseType'))

def upload_screenshots(lid, disp, folder, loc):
    files = sorted(f for f in os.listdir(folder) if f.endswith('.png'))
    sets = asc_all(f'/v1/appStoreVersionLocalizations/{lid}/appScreenshotSets?limit=20')
    sset = next((x for x in sets if x['attributes'].get('screenshotDisplayType')==disp), None)
    if not sset:
        s,d = asc('POST','/v1/appScreenshotSets',{'data':{'type':'appScreenshotSets',
            'attributes':{'screenshotDisplayType':disp},
            'relationships':{'appStoreVersionLocalization':{'data':{'type':'appStoreVersionLocalizations','id':lid}}}}})
        sset = d['data']
    sid = sset['id']
    existing = asc_all(f'/v1/appScreenshotSets/{sid}/appScreenshots?limit=20')
    for e in existing:
        asc('DELETE', f"/v1/appScreenshots/{e['id']}")
    log('ASC_SHOTS_CLEAR', loc, disp, 'deleted', len(existing), 'uploading', len(files))
    for fn in files:
        path = os.path.join(folder, fn); data = open(path,'rb').read()
        s,d = asc('POST','/v1/appScreenshots',{'data':{'type':'appScreenshots',
            'attributes':{'fileName':fn,'fileSize':len(data)},
            'relationships':{'appScreenshotSet':{'data':{'type':'appScreenshotSets','id':sid}}}}})
        shot = d['data']; ops = shot['attributes']['uploadOperations']
        for op in ops:
            chunk = data[op['offset']:op['offset']+op['length']]
            headers = {h['name']:h['value'] for h in op.get('requestHeaders',[])}
            r = requests.request(op['method'], op['url'], headers=headers, data=chunk, timeout=180)
            if r.status_code not in (200,201,204): fail(f'upload chunk {loc} {disp} {fn} {r.status_code}')
        md5 = hashlib.md5(data).hexdigest()
        s,d = asc('PATCH', f"/v1/appScreenshots/{shot['id']}",
                  {'data':{'type':'appScreenshots','id':shot['id'],
                           'attributes':{'uploaded':True,'sourceFileChecksum':md5}}})
    # read back
    for attempt in range(12):
        shots = asc_all(f'/v1/appScreenshotSets/{sid}/appScreenshots?limit=20')
        states = [x['attributes'].get('assetDeliveryState',{}).get('state') for x in shots]
        if len(shots)==len(files) and all(st=='COMPLETE' for st in states): break
        time.sleep(10)
    log('ASC_SHOTS_READBACK', loc, disp, len(shots), states)
    if len(shots)!=len(files): fail(f'shots count {loc} {disp} {len(shots)}')

# ---------- Play ----------
def play():
    sa = json.loads(os.environ['PLAY_SA_JSON'])
    creds = service_account.Credentials.from_service_account_info(
        sa, scopes=['https://www.googleapis.com/auth/androidpublisher'])
    creds.refresh(GRequest())
    H = {'Authorization':'Bearer '+creds.token, 'Content-Type':'application/json'}
    BASE = f'https://androidpublisher.googleapis.com/androidpublisher/v3/applications/{BUNDLE}'
    UP = f'https://androidpublisher.googleapis.com/upload/androidpublisher/v3/applications/{BUNDLE}'
    def req(method, url, body=None, data=None, ctype=None):
        h=dict(H)
        if ctype: h['Content-Type']=ctype
        r=requests.request(method,url,headers=h,json=body,data=data,timeout=180)
        if r.status_code>=400: log('PLAY',method,url.split('/')[-1],r.status_code,r.text[:400])
        return r.status_code,(r.json() if r.text else {})
    s,d = req('POST', BASE+'/edits', {})
    edit = d['id']; log('PLAY_EDIT', edit)
    s,d = req('GET', f'{BASE}/edits/{edit}/tracks')
    tracks = {t['track']: t for t in d.get('tracks',[])}
    for name,t in tracks.items():
        for rel in t.get('releases',[]):
            log('PLAY_TRACK', name, rel.get('status'), rel.get('versionCodes'), rel.get('name'))
    s,d = req('GET', f'{BASE}/edits/{edit}/listings')
    log('PLAY_LISTINGS', [l['language'] for l in d.get('listings',[])])
    if MODE not in ('apply','submit'):
        req('DELETE', f'{BASE}/edits/{edit}'); return
    # details contact
    req('PUT', f'{BASE}/edits/{edit}/details', {'contactEmail':'info@roidnet.com',
        'contactWebsite':'https://roidnet.com','contactPhone':'+905510185488',
        'defaultLanguage':'en-US'})
    loc_map = {'en-US':'en','ar':'ar','tr-TR':'tr'}
    meta_dir = {'en-US':'en-US','ar':'ar','tr-TR':'tr-TR'}
    for loc, short in loc_map.items():
        md = os.path.join(META,'android',meta_dir[loc])
        title=open(os.path.join(md,'title.txt')).read().strip()
        short_desc=open(os.path.join(md,'short_description.txt')).read().strip()
        full=open(os.path.join(md,'full_description.txt')).read().strip()
        req('PUT', f'{BASE}/edits/{edit}/listings/{loc}',
            {'language':loc,'title':title,'shortDescription':short_desc,'fullDescription':full})
        log('PLAY_LISTING', loc, title)
        for img_type, folder in [('phoneScreenshots','play-phone'),('sevenInchScreenshots','play-7in'),
                                 ('tenInchScreenshots','play-10in'),('featureGraphic','play-feature')]:
            req('DELETE', f'{BASE}/edits/{edit}/listings/{loc}/{img_type}')
            fdir=os.path.join(FINAL,short,folder)
            for fn in sorted(os.listdir(fdir)):
                data=open(os.path.join(fdir,fn),'rb').read()
                s,d=req('POST', f'{UP}/edits/{edit}/listings/{loc}/{img_type}?uploadType=media',
                        data=data, ctype='image/png')
                if s>=400: fail(f'play image {loc} {img_type} {fn} {s}')
            s,d=req('GET', f'{BASE}/edits/{edit}/listings/{loc}/{img_type}')
            log('PLAY_IMAGES', loc, img_type, len(d.get('images',[])))
    # production release: promote highest versionCode from internal/production
    codes=[]
    for t in tracks.values():
        for rel in t.get('releases',[]):
            codes += [int(c) for c in rel.get('versionCodes',[])]
    if not codes: fail('no Play versionCode in any track'); return
    code=max(codes); log('PLAY_PROMOTE_CODE', code)
    notes=[]
    for loc in loc_map:
        p=os.path.join(META,'android',meta_dir[loc],'changelogs','default.txt')
        txt=open(p).read().strip()[:500] if os.path.exists(p) else '720 questions across six skills, with clear explanations.'
        notes.append({'language':loc,'text':txt})
    req('PUT', f'{BASE}/edits/{edit}/tracks/production',
        {'track':'production','releases':[{'name':'1.3.0','versionCodes':[str(code)],
          'status':'draft','releaseNotes':notes}]})
    s,d=req('POST', f'{BASE}/edits/{edit}:validate', {})
    log('PLAY_VALIDATE', s)
    s,d=req('POST', f'{BASE}/edits/{edit}:commit?changesNotSentForReview=false', {})
    log('PLAY_COMMIT', s, json.dumps(d)[:300])
    if s>=400:
        # app may auto-send; retry plain commit on a fresh edit is not possible
        # if edit still exists
        s2,d2=req('POST', f'{BASE}/edits/{edit}:commit', {})
        log('PLAY_COMMIT_PLAIN', s2)
    # independent read-back
    s,d=req('POST', BASE+'/edits', {}); edit2=d['id']
    s,d=req('GET', f'{BASE}/edits/{edit2}/tracks/production')
    log('PLAY_PRODUCTION_READBACK', json.dumps(d)[:800])
    for loc in loc_map:
        for img_type in ['phoneScreenshots','sevenInchScreenshots','tenInchScreenshots','featureGraphic']:
            s,d=req('GET', f'{BASE}/edits/{edit2}/listings/{loc}/{img_type}')
            log('PLAY_IMAGES_READBACK', loc, img_type, len(d.get('images',[])))
    s,d=req('GET', f'{BASE}/edits/{edit2}/details')
    log('PLAY_DETAILS_READBACK', d)
    req('DELETE', f'{BASE}/edits/{edit2}')

if __name__ == '__main__':
    apple()
    if MODE!='submit': play()
    log('RESULT', 'FAIL '+str(fails) if fails else 'OK')
    sys.exit(1 if fails else 0)
