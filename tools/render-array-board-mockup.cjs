// Concept illustration in millimetres. Export a PNG for remote chat clients.
// Board coordinates: x across (0-180), y from the back (0) to the front (230).
// The raised display band covers y 0-55; the keys sit in holes in the top shell below it.
// File name kept from the earlier dot-array version; the screen now shows the equation only.
const fs = require('node:fs');
const path = require('node:path');
const sharp = require(require.resolve('sharp', {paths:[
  process.env.MULTIPLY_NODE_MODULES || path.join(process.env.USERPROFILE,'.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules')
]}));
const project=path.resolve(__dirname,'..');
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('"','&quot;');
const text=(x,y,value,size=25,fill='#253a3b',extra='')=>`<text x="${x}" y="${y}" font-family="Arial,sans-serif" font-size="${size}" fill="${fill}" ${extra}>${esc(value)}</text>`;
const rect=(x,y,w,h,fill,r=0,extra='')=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="${r}" fill="${fill}" ${extra}/>`;
const HOOD=55;
// Waveshare 17344: 40.8 x 30.6 mm active area, centred in the display band.
const SCREEN={x:69.6,y:12.2,w:40.8,h:30.6};
const WINDOW={x:68.6,y:11.2,w:42.8,h:32.6};
function engravedArtwork(stroke='#116d69') {
  // Printed-in motifs on the display band: engraved, or cut through to a second colour.
  let s=`<g fill="none" stroke="${stroke}" stroke-width=".65" stroke-linejoin="round" stroke-linecap="round">`;
  s+='<g transform="translate(34 29) rotate(-24)"><path d="M-4 9 Q-7 -4 0 -13 Q7 -4 4 9 Z M-4 -4 L-8 10 L-4 7 M4 -4 L8 10 L4 7 M-2 10 Q-3 15 0 18 Q3 15 2 10"/><circle cx="0" cy="1" r="2.5"/><path d="M-4 -5 L4 -5"/></g>';
  s+='<g transform="translate(146 29) rotate(-18)"><circle r="7"/><ellipse rx="12" ry="3"/><path d="M-4 -3 Q0 -6 3 -4"/></g>';
  for(const [x,y,r] of [[18,13,2.4],[54,43,2.1],[164,13,2.3],[124,45,2]]) s+=`<path d="M${x} ${y-r} L${x+.65} ${y-.65} L${x+r} ${y} L${x+.65} ${y+.65} L${x} ${y+r} L${x-.65} ${y+.65} L${x-r} ${y} L${x-.65} ${y-.65} Z"/>`;
  return s+'</g>';
}
function display(x=SCREEN.x,y=SCREEN.y,scale=1) {
  let s=`<g transform="translate(${x} ${y}) scale(${scale})">`;
  s+=rect(0,0,SCREEN.w,SCREEN.h,'#142327',.5);
  // Two big lines: the factors, then the answer. Even numbers blue, odd orange.
  const line=(cy,parts)=>`<text x="${SCREEN.w/2}" y="${cy}" xml:space="preserve" font-family="Arial,sans-serif" font-size="11" dominant-baseline="central" text-anchor="middle">${parts}</text>`;
  s+=line(9.6,'<tspan fill="#66baff">6</tspan><tspan fill="#d9e3e2"> × </tspan><tspan fill="#ffaf62">7</tspan>');
  s+=line(22.2,'<tspan fill="#d9e3e2">= </tspan><tspan fill="#66baff">42</tspan>');
  return s+'</g>';
}
function windowSheen() {
  // Clear plastic sheet over the screen.
  return `<polygon points="${SCREEN.x+1},${SCREEN.y+1} ${SCREEN.x+12},${SCREEN.y+1} ${SCREEN.x+4},${SCREEN.y+SCREEN.h-1} ${SCREEN.x+1},${SCREEN.y+SCREEN.h-1}" fill="#ffffff" fill-opacity=".07"/>`;
}
function screenWindow() {
  return rect(WINDOW.x,WINDOW.y,WINDOW.w,WINDOW.h,'#116b69',1.1)+display()+windowSheen();
}
function keys(pressed=[5,6]) {
  let s='';
  for(let row=0;row<9;row++) for(let col=0;col<9;col++) {
    const x=10.5+col*18,y=61.5+row*18;
    const down=row===pressed[0]&&col===pressed[1];
    s+=rect(x-.3,y-.3,15.6,15.6,'#116b69',1.5);
    s+=rect(x,y+.7,15,15,'#d4ceb9',1.4);
    s+=rect(x,y+(down?.45:0),15,15,down?'#e8e3cf':'#f5f1df',1.4);
    s+=text(x+7.5,y+7.5+(down?.45:0),`${row+1}×${col+1}`,3.2,'#253a3b','text-anchor="middle" dominant-baseline="central"');
  }
  return s;
}
function board() {
  let s='<g transform="translate(65 165) scale(3.05)">';
  s+=rect(0,2,180,230,'#116b69',8)+rect(0,0,180,230,'#218c88',8);
  // Raised display band: lighter face, with a shadow line where it steps up from the keys.
  s+=`<path d="M0 ${HOOD} V8 Q0 0 8 0 H172 Q180 0 180 8 V${HOOD} Z" fill="#2a9a93"/>`;
  s+=rect(0,HOOD,180,1.6,'#167774');
  s+=rect(4.5,4.5,171,HOOD-9,'none',4,'stroke="#1b827d" stroke-width=".45"');
  s+=engravedArtwork()+screenWindow();
  s+=keys();
  return s+'</g>';
}
module.exports={display,engravedArtwork,windowSheen,screenWindow,keys,SCREEN,WINDOW,HOOD};
if (require.main===module) {
const width=1300,height=1030;
let svg=`<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}">${rect(0,0,width,height,'#ffffff')}`;
svg+=text(48,59,'Multiply! — a big, clear answer',36);
svg+=text(48,103,'2-inch IPS screen · raised display band · printed-in space motifs',25,'#5c706e');
svg+=board();
svg+=text(719,191,'Screen detail — enlarged',28);
svg+=rect(719,220,SCREEN.w*10+14,SCREEN.h*10+14,'#116b69',10);
svg+=display(726,227,10);
svg+=text(719,590,'Just the equation, in big digits',25);
svg+=text(719,628,'Even numbers blue, odd numbers orange.',23,'#5c706e');
svg+=text(719,710,'Raised display band',26);
svg+=text(719,747,'Makes room for the Pico; clear window on top.',23,'#5c706e');
svg+=text(719,829,'Printed-in decoration',26);
svg+=text(719,866,'Engraved, or cut through to a second colour.',23,'#5c706e');
svg+=text(48,962,'Concept: 180 × 230 mm case · visible screen 41 × 31 mm · 12 mm switches under the caps',25);
svg+=text(48,1003,'Artwork illustrative; heights, print details and fit still to verify.',23,'#5c706e');
svg+='</svg>';
const output=path.join(project,'board-array-decoration-mockup');
fs.writeFileSync(output+'.svg',svg);
sharp(Buffer.from(svg)).png().toFile(output+'.png').then(()=>console.log(output+'.png')).catch(error=>{console.error(error);process.exitCode=1;});
}
