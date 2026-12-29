"""Decodifica los archivos completos con FFmpeg y contrasta los canales de Config."""
from pathlib import Path
import re, subprocess, json, shutil
root=Path(__file__).resolve().parents[2]
ff=shutil.which("ffmpeg") or r"C:\Program Files\Krita (x64)\bin\ffmpeg.exe"
config=(root/'game/src/ReplicatedStorage/Shared/Config.luau').read_text(encoding='utf8')
report=[]
for path in sorted((root/'art/audio/export').glob('*.ogg')):
    group,key=path.stem.split('_',1)
    block=re.search(('MUSIC' if group=='mus' else 'SOUND')+r'_IDS\s*=\s*\{([^}]*)',config)[1]
    asset=int(re.search(r'\b'+key+r'\s*=\s*(\d+)',block)[1])
    result=subprocess.run([ff,'-nostdin','-hide_banner','-xerror','-i',str(path),'-af','volumedetect','-f','null','-'],capture_output=True,check=True)
    log=result.stderr.decode(errors='replace')
    peak=float(re.search(r'max_volume: ([-.\d]+)',log)[1])
    avg=float(re.search(r'mean_volume: ([-.\d]+)',log)[1])
    if peak<=-80:raise ValueError(path)
    report.append(dict(file=path.name,asset=asset,duration=re.search(r'Duration: ([\d:.]+)',log)[1],peakDb=peak,meanDb=avg))
(root/'art/referencias/AudioQA.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf8')
print(len(report),'decodificados,',sum(r['asset']==0 for r in report),'sin ID')
