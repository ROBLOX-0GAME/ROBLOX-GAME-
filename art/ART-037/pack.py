"""Pack supplied ForgeGUI art and the local ticket as RGBA4444."""
from pathlib import Path
from PIL import Image
import base64,struct
here=Path(__file__).resolve().parent
root=here.parents[1]
client=root/'game/src/StarterPlayer/StarterPlayerScripts/Client'
for group,keys in zip("ABC",[("Backpack","Settings"),("Bolt","Gift"),("Clock","Robux")]):
 lines=['-- ART-037. RGBA4444','return {']
 for key in keys:
  src=here/(('Wheel' if key=='Clock' else key)+'.png')
  if key=='Robux': src=root/'Kit_Build_a_Watch/BuildAWatch/03_Recursos/PNG/pases.png'
  im=Image.open(src).convert('RGBA')
  im=im.crop(im.getbbox())
  im.thumbnail((120,120),Image.Resampling.LANCZOS)
  frame=Image.new('RGBA',(128,128))
  frame.paste(im,((128-im.width)//2,(128-im.height)//2))
  data=b''.join(struct.pack('<H',(r>>4)*4096+(g>>4)*256+(b>>4)*16+(a>>4)) for r,g,b,a in frame.getdata())
  lines.append(key+'={128,128,"'+base64.b64encode(data).decode()+'",true},')
 (client/('ForgeIcons'+group+'.luau')).write_text('\n'.join(lines+['}'])+'\n',encoding='utf8')
