// Generate the 4x legacy 64x32 Mineclonia UV atlas. Node + ImageMagick.
const {execFileSync} = require('node:child_process');
const path = require('node:path');
const rgba = Buffer.alloc(256*128*4);
const cloth='212030', iron='464857', ivory='d9ccae', red='a32337';
function panel(u,v,w,h,paint) {
  for(let y=0;y<h;y++) for(let x=0;x<w;x++){
    const color=paint(x,y);
    if(!color) continue;
    const [hex,shade=0]=color;
    const offset=4*((v*4+y)*256+u*4+x);
    const grain=((x*11+y*31+x*y*7)%13)-6;
    for(let i=0;i<3;i++)
      rgba[offset+i]=Math.max(0,Math.min(255,parseInt(hex.slice(2*i,2*i+2),16)+shade+grain));
    rgba[offset+3]=255;
  }
}
const fold=(x,y)=>[14,4,-6,-12,1,9,-4,-14][(x+(y>>3))%8];
function cross(x,y){
  return (x<=2+y*.29 && y<=12)||(y<=2+x*.28 && x<=11);
}
function hood(x,y,outer=false){
  const a=Math.abs(x-15.5);
  const rim=Math.max(4+a*.58-y,a-13+Math.max(0,y-21)*.48);
  if(rim>=0) return [cloth,rim<1?27:rim<3?-11:fold(x,y)+9];
  if(outer) return null;
  const d=Math.hypot(a-6,y-15);
  if(d<1.2) return ['edffff'];
  if(d<2.1) return ['3184ab'];
  if(d<6) return ['051126',Math.round(24-4*d)];
  const jaw=y+Math.floor(a*.37);
  if(a<7 && jaw>=22 && jaw<=27 && jaw!==25 && x%3!==1)
    return [ivory,-Math.floor(a*8)-(jaw>25?55:0)];
  return ['060610'];
}
panel(0,0,128,64,(x,y)=>[cloth,fold(x,y)-Math.floor(y/5)]);
panel(8,8,32,32,(x,y)=>hood(x,y));
panel(40,8,32,32,(x,y)=>hood(x,y,true));
panel(0,16,224,64,(x,y)=>[cloth,fold(x,y)]);
function belt(x,y){
  const a=Math.abs(x-15.5);
  if(a<6 && (a>4 || y===40 || y===46 || (y===43&&x>=16)))return ['b49878'];
  return [y===41||y===46?'604337':'261a20', x%7===0?18:0];
}
panel(20,20,32,48,(x,y)=>{
  const a=Math.abs(x-15.5);
  if(y>=40)return belt(x,y);
  if(a>12 || y<3)return [cloth,fold(x,y)+(a===13.5?22:0)];
  const rib=y+Math.floor(a*.42);
  if((rib>=10 && rib<31 && rib%7<3 && a<12-rib/14) ||
      (a<2 && y>=6 && y<25))
    return [ivory,Math.floor(-a*5)-(rib%7===2?45:0)];
  const flame=Math.abs(x-15.5-3*Math.sin(y*.49));
  if(y>25 && flame<(y-25)*.30)return [flame<1?'ceffff':'53cbea'];
  const glow=Math.max(0,1-Math.hypot(a,y-31)/14);
  return [(glow>.68?'176487':glow>.32?'0e354f':'090a15')];
});
panel(32,20,32,48,(x,y)=>{
  const a=Math.abs(x-15.5);
  if(y<10-a*.46)return [cloth,fold(x,y)+12];
  if(cross(a,Math.abs(y-24)*.78))return [red,fold(x,y)+14];
  return [cloth,fold(x,y)-6];
});
// Shared mirrored arm and leg faces.
for(let i=0;i<4;i++){
  panel(40+i*4,20,16,48,(x,y)=>{
    const a=Math.abs(x-7.5);
    if(y<17){
      if(y===1||y===15)return ['91909a'];
      if(cross(a*1.72,Math.abs(y-8)*1.82))return ['bb2636'];
      return [iron,-Math.floor(a*4)];
    }
    if(y<37)return y===27||y===35?[iron,22]:[y>27?iron:cloth,fold(x,y)-12];
    if(a<6 && (y<41||x%3!==1)&&y<47-Math.floor(a/4))
      return [ivory,-Math.floor(a*7)-(x%3===0?38:0)];
    return ['0d0d18'];
  });
  panel(i*4,20,16,48,(x,y)=>{
    const a=Math.abs(x-7.5);
    if(y<24+(x*13%9))return [(x<3||x>12)&&i===1?'641828':cloth,fold(x,y)-5];
    if(y===30||y===40)return [iron,20];
    return [y>44?'10111b':iron,-Math.floor(a*4)-10];
  });
}
// Native Cape mesh: both faces share the final 8x12 UV cell.
panel(56,20,32,48,(x,y)=>{
  const a=Math.abs(x-15.5);
  const hem=[39,44,42,46,40,43,47,45,42,46,41,44,39,45,42,38];
  if(y>=hem[x>>1] || (y>34 && (x===5||x===24)))return null;
  const pleat=[-13,-6,4,9,2,-4,-8,-14][(x+Math.floor(Math.sin(y/8+x/6)*1.5)+8)%8];
  const collar=y+Math.floor(a*.37);
  if(collar<9)return [collar===7?'686171':'292836',pleat];
  if(a>14)return ['491926',pleat];
  if(cross(a,Math.abs(y-21)*.84))return ['a41d31',pleat*2+(y%7===0?-13:0)];
  return ['232231',pleat-(y>35?6:0)];
});
execFileSync('convert',['-size','256x128','-depth','8','rgba:-','-strip',
  'PNG32:'+path.join(__dirname,'../textures/sttalis_reaper_skin.png')],{input:rgba});
