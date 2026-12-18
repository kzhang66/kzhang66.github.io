"""Run from Previous versions using Python 3 and c2pa-python 0.39.2.
Downloads only the two public trust lists. No local file is sent.
Pass a directory containing the two PEMs to use local lists.
"""
from pathlib import Path
import csv,hashlib,sys,json,subprocess,c2pa
root=Path(__file__).resolve().parent
def pem(name):
    if len(sys.argv)>1:
        data=(Path(sys.argv[1])/name).read_bytes()
    else:
        url='https://raw.githubusercontent.com/c2pa-org/conformance-public/main/trust-list/'+name
        data=subprocess.check_output(['curl','-fsSL',url])
    print(name,hashlib.sha256(data).hexdigest(),file=sys.stderr)
    return data.decode()
ctx=c2pa.Context(c2pa.Settings.from_dict({'trust':{'anchors':[{'trust_kind':'manifest','trust_anchors':pem('C2PA-TRUST-LIST.pem')},{'trust_kind':'tsa','trust_anchors':pem('C2PA-TSA-TRUST-LIST.pem')}]},'verify':{'verify_trust':True,'verify_timestamp_trust':True,'ocsp_fetch':False}}))
out=csv.writer(sys.stdout)
out.writerow(['archive_path','sha256','signer','signed_action_utc','timestamp_token_utc','signer_trusted','signature_valid','data_hash_match','timestamp_digest_valid','tsa_trusted','issues'])
for row in csv.DictReader((root/'File-records.csv').open()):
    name=row['archive_path']
    if not Path(name).name.startswith('Early_'):continue
    path=(root/name).resolve()
    if not path.is_relative_to(root):raise ValueError(name)
    digest=hashlib.sha256(path.read_bytes()).hexdigest()
    if digest!=row['sha256']:raise ValueError('Checksum mismatch '+name)
    if path.suffix.lower()!='.pdf':continue
    try:
        with c2pa.Reader(path,context=ctx) as reader:
            j=json.loads(reader.json())
    except Exception as e:
        out.writerow([name,digest]+['']*8+[type(e).__name__+' '+str(e)[:80]])
        continue
    m=j['manifests'][j['active_manifest']]
    info=m['signature_info']
    actions=[a.get('when','') for item in m.get('assertions',[]) for a in item['data'].get('actions',[]) if a.get('action')=='c2pa.created']
    v=j['validation_results']['activeManifest']
    ok={o['code'] for o in v['success']}
    codes=['signingCredential.trusted','claimSignature.validated','assertion.dataHash.match','timeStamp.validated','timeStamp.trusted']
    out.writerow([name,digest,info.get('common_name'),','.join(actions),info.get('time')]+[str(c in ok) for c in codes]+[' '.join(o['code'] for k in ('failure','informational') for o in v[k])])
