"""Match the five original controllers to their public submission identifiers, offline."""
import hashlib
import json
from pathlib import Path

# (setting in tenths, GitHub issue, first 20 hex digits of the submission SHA-256)
records = [
    (1, 8, '465f2a326e17dadb214a'),
    (2, 6, '79256b84ca9741a1a2a5'),
    (3, 10, '4bb4ab9772c24c8326fb'),
    (4, 12, '89c23cca9f649d60da31'),
    (5, 14, 'c79dbb1a3d462989005e'),
]
def main():
    if not __debug__:
        raise RuntimeError('Run without -O')
    folder=Path(__file__).resolve().parent/'fit_costs'/'inputs'/'affine'
    total=0
    for j, issue, ident in records:
        f=folder/f'k0.{j}0_s5.json'
        obj=json.loads(f.read_text(encoding='utf8'))
        assert obj['date']=='2026-12-14' and obj['setting']=={'k':j/10,'sigma':5}
        assert obj['name']=='Kaiqing_Zhang_Optimal'
        n=[len(obj['controller'][x]) for x in ('breakpoints','slopes','intercepts')]
        assert n==[359,360,360]
        total+=sum(n)
        # Preserve key order. The public form uses a one-space indent and a final LF.
        data=(json.dumps(obj,indent=1)+'\n').encode('utf8')
        digest=hashlib.sha256(data).hexdigest()
        assert digest[:20]==ident,(f.name,digest,ident)
        print(f.name,ident,'https://github.com/hassanmunif/witsenhausen-leaderboard/issues/'+str(issue))
    print(f'Five identifiers matched, covering {total:,} table entries.')
if __name__=='__main__':
    main()
