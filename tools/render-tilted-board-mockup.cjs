// Concept drawings: the 5-degree case with a raised display band, and a side cutaway
// showing how the 12 mm switches, push-on caps, display, Pico and batteries fit.
// No fabrication geometry.
const fs=require('node:fs'),path=require('node:path');
const sharp=require(require.resolve('sharp',{paths:[process.env.MULTIPLY_NODE_MODULES||path.join(process.env.USERPROFILE,'.cache/codex-runtimes/codex-primary-runtime/dependencies/node/node_modules')]}));
const {engravedArtwork,screenWindow,HOOD}=require('./render-array-board-mockup.cjs');
const project=path.resolve(__dirname,'..');
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('"','&quot;');
const txt=(x,y,s,size=25,c='#253a3b',extra='')=>`<text x="${x}" y="${y}" font-family="Arial,sans-serif" font-size="${size}" fill="${c}" ${extra}>${esc(s)}</text>`;
const rect=(x,y,w,h,c,r=0,extra='')=>`<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="${r}" fill="${c}" ${extra}/>`;
const line=(x,y,x2,y2,c='#a9bdb9',width=1.5,extra='')=>`<line x1="${x}" y1="${y}" x2="${x2}" y2="${y2}" stroke="${c}" stroke-width="${width}" ${extra}/>`;
const polygon=(points,c,extra='')=>`<polygon points="${points.map(p=>p.join(',')).join(' ')}" fill="${c}" ${extra}/>`;
const start=(w,h)=>`<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="0 0 ${w} ${h}">${rect(0,0,w,h,'#ffffff')}`;

// Shared concept heights in mm (board coordinates: y = 0 at the back, 230 at the front).
const T5=Math.tan(5*Math.PI/180);
const BAND=8;                               // display band sits 8 mm above the key surface
const keyZ=y=>20.6+(230-y)*T5;              // top-shell surface over the keys
const bandZ=y=>keyZ(y)+BAND;                // display band, same slope

function tiltedMockup() {
  const W=1200,H=1170,dy=40;
  let s=start(W,H);
  s+=txt(48,56,'Multiply! — 5° tilt with a raised display band',36)+txt(48,98,'Printed-in space motifs · 2-inch screen with a big, clear answer',25,'#5c706e');
  const a=2.8,b=-.55,c=1.1,d=1.65,e=150,f=360+dy,sz=2.8;
  const p=(x,y,h)=>[e+a*x+c*y,f+b*x+d*y-sz*h];
  const topMatrix=(lift=0)=>`matrix(${a} ${b} ${c} ${d+sz*T5} ${e} ${f-sz*(keyZ(230)+230*T5+lift)})`;
  // Right side and front faces of the wedge, including the step up to the display band.
  s+=polygon([p(180,0,0),p(180,230,0),p(180,230,keyZ(230)),p(180,HOOD,keyZ(HOOD)),p(180,HOOD,bandZ(HOOD)),p(180,0,bandZ(0))],'#126b68');
  s+=polygon([p(0,230,0),p(180,230,0),p(180,230,keyZ(230)),p(0,230,keyZ(230))],'#197b76');
  for(const [x,y] of [[20,220],[160,220],[160,15]]) {const q=p(x,y,0);s+=rect(q[0]-12,q[1],24,5,'#384e4b',2);}
  // Key area of the top shell, with a dark gap around each cap hole.
  let keyArea=`<path d="M0 ${HOOD} H180 V222 Q180 230 172 230 H8 Q0 230 0 222 Z" fill="#218c88"/>`;
  for(let row=0;row<9;row++) for(let col=0;col<9;col++) keyArea+=rect(10.2+col*18,61.2+row*18,15.6,15.6,'#116b69',1.5);
  s+=`<g transform="${topMatrix()}">${keyArea}</g>`;
  // Front face of the raised band, then its top with the screen and motifs.
  s+=polygon([p(0,HOOD,keyZ(HOOD)),p(180,HOOD,keyZ(HOOD)),p(180,HOOD,bandZ(HOOD)),p(0,HOOD,bandZ(HOOD))],'#1a7d78');
  s+=`<g transform="${topMatrix(BAND)}"><path d="M0 ${HOOD} V8 Q0 0 8 0 H172 Q180 0 180 8 V${HOOD} Z" fill="#2a9a93"/>${rect(4.5,4.5,171,HOOD-9,'none',4,'stroke="#1b827d" stroke-width=".45"')}${engravedArtwork()}${screenWindow()}</g>`;
  const capH=2.3;
  for(let row=0;row<9;row++) for(let col=0;col<9;col++) {
    const x=10.5+col*18,y=61.5+row*18;
    s+=polygon([p(x,y+15,keyZ(y+15)),p(x+15,y+15,keyZ(y+15)),p(x+15,y+15,keyZ(y+15)+capH),p(x,y+15,keyZ(y+15)+capH)],'#cbc5ae');
    s+=polygon([p(x+15,y,keyZ(y)),p(x+15,y+15,keyZ(y+15)),p(x+15,y+15,keyZ(y+15)+capH),p(x+15,y,keyZ(y)+capH)],'#ded8c1');
    s+=`<g transform="${topMatrix(capH)}">${rect(x,y,15,15,'#f5f1df',1.3)}${txt(x+7.5,y+7.5,`${row+1}×${col+1}`,3.2,'#253a3b','text-anchor="middle" dominant-baseline="central"')}</g>`;
  }
  s+=txt(933,309+dy,'Raised display band',24)+txt(933,347+dy,'Makes room for the Pico',23,'#5c706e')+txt(933,378+dy,'and the display',23,'#5c706e');
  const rear=p(180,12,bandZ(12));s+=`<path d="M${rear[0]} ${rear[1]} L900 ${280+dy} L927 ${280+dy}" fill="none" stroke="#a9bdb9" stroke-width="1.5"/>`;
  s+=txt(510,800+dy,'Front / child',24,'#5c706e');
  // Side profile at true scale.
  s+=txt(70,855+dy,'Side profile — actual angles',27);
  const px=90,base=1015+dy,k=1.8,run=230;
  const sp=(X,Z)=>[px+X*k,base-Z*k];
  s+=line(65,base+7,560,base+7,'#a9bdb9');
  s+=polygon([sp(0,0),sp(run,0),sp(run,bandZ(0)),sp(run-HOOD,bandZ(HOOD)),sp(run-HOOD,keyZ(HOOD)),sp(0,keyZ(230))],'#218c88');
  s+=txt(px,base+40,'Front ≈ 21 mm',23,'#5c706e');
  s+=txt(px+run*k,base-bandZ(0)*k-16,'Back ≈ 49 mm',23,'#5c706e','text-anchor="end"');
  s+=txt(680,904+dy,'Wedge base, raised display band',27);
  s+=txt(680,947+dy,'The keys share the 5° tilt.',23,'#5c706e');
  s+=txt(680,984+dy,'The band makes room for the Pico and display.',23,'#5c706e');
  s+=txt(48,1130+dy-10,'Concept proportions · 180 × 230 mm top · heights and print details provisional',23,'#5c706e');
  return s+'</svg>';
}

function cutawayMockup() {
  const W=1320,H=1070;
  let s=start(W,H);
  s+=txt(48,56,'How it fits together',36)+txt(48,98,'Side cutaway through the middle · front on the left · heights drawn 1.5× for clarity',25,'#5c706e');
  const S=(X,Z)=>[70+X*4.5,600-Z*6.5];
  const poly=(pts,c,extra='')=>polygon(pts.map(([X,Z])=>S(X,Z)),c,extra);
  const box=(x1,x2,z1,z2,c,extra='')=>poly([[x1,z1],[x2,z1],[x2,z2],[x1,z2]],c,extra);
  const slopedBox=(x1,x2,fz1,fz2,c,extra='')=>poly([[x1,fz1(x1)],[x2,fz1(x2)],[x2,fz2(x2)],[x1,fz2(x1)]],c,extra);
  const ghost='stroke="#5f807b" stroke-width="1.6" stroke-dasharray="6 4"';
  const pcbB=X=>11+X*T5, pcbT=X=>pcbB(X)+1.6;
  const keyTop=X=>pcbT(X)+8;                           // top-shell surface over the keys
  const HX=230-HOOD;                                   // display band front face, X = 175
  const bandTop=X=>keyTop(X)+BAND;
  const split=X=>pcbB(X)-2;
  const CASE='#218c88',DARK='#116b69',AIR='#eef4f3',CAP='#f5f1df',CAPEDGE='#cfc8b0',PCB='#27734d',SW='#333b3c',STEM='#1f2627',METAL='#aab8b7';
  // Desk, feet and the air inside the case.
  s+=line(...S(-8,-1.5),...S(242,-1.5),'#a9bdb9');
  for(const x of [12,206]) s+=box(x,x+12,-1.5,0,'#384e4b');
  s+=poly([[2,2],[228,2],[228,bandTop(228)-2],[HX+2,bandTop(HX+2)-2],[HX+2,keyTop(HX)-2],[2,keyTop(2)-2]],AIR);
  // Bottom shell: floor with the battery hatch, front and back walls.
  s+=box(0,162,0,2,CASE)+box(226,230,0,2,CASE)+box(162.6,225.4,0,2,'#1a7d78');
  s+=line(...S(162.3,0),...S(162.3,2),'#ffffff',1.2)+line(...S(225.7,0),...S(225.7,2),'#ffffff',1.2);
  s+=box(193,196,-.2,1.2,METAL);
  s+=poly([[0,0],[2,0],[2,split(2)],[0,split(0)]],CASE)+poly([[228,0],[230,0],[230,split(230)],[228,split(228)]],CASE);
  // Batteries sit beside this cut, at the back left (dashed).
  s+=box(165,223,2.3,18,'none',ghost);
  for(let i=0;i<3;i++) s+=box(168,220,3.5+i*4.6,7+i*4.6,'none','stroke="#9fb5b1" stroke-width="1" stroke-dasharray="3 3"');
  // Posts: PCB screws at the front, middle-back and back; a middle support with no screw.
  const screwPosts=[6,171.5,217];
  for(const x of screwPosts) s+=box(x-2.2,x+2.2,2,pcbB(x),'#2a9a93');
  s+=box(86,92,2,pcbB(89),'#2a9a93');
  // PCB, then M3 screws from above into the posts.
  s+=poly([[5,pcbB(5)],[225,pcbB(225)],[225,pcbT(225)],[5,pcbT(5)]],PCB);
  for(const x of screwPosts) s+=box(x-.6,x+.6,pcbB(x)-6,pcbT(x),METAL)+box(x-2.4,x+2.4,pcbT(x),pcbT(x)+1.1,METAL);
  // 12 mm switches with push-on caps, cut through their centres.
  const centres=[...Array(9)].map((_,i)=>161-i*18);
  for(const cx of centres) {
    const z0=pcbT(cx);
    s+=poly([[cx-8.5,z0+4.2],[cx+8.5,z0+4.2],[cx+8.5,z0+5.2],[cx+7.5,z0+5.2],[cx+7.5,z0+10.3],[cx-7.5,z0+10.3],[cx-7.5,z0+5.2],[cx-8.5,z0+5.2]],CAP,`stroke="${CAPEDGE}" stroke-width="1"`);
    s+=box(cx-6.3,cx+6.3,z0+4.2,z0+7.3,AIR);
    s+=box(cx-6,cx+6,z0,z0+3.5,SW)+box(cx-2,cx+2,z0+3.5,z0+7.3,STEM);
    s+=box(cx-3.3,cx-2,z0+4.4,z0+7.3,CAP)+box(cx+2,cx+3.3,z0+4.4,z0+7.3,CAP);
  }
  // Top shell over the keys: ribs between the cap holes, front wall, band and back wall.
  const edges=[0,...centres.flatMap(c=>[c-7.8,c+7.8]).sort((m,n)=>m-n),HX+2];
  for(let i=0;i<edges.length;i+=2) {const x1=edges[i],x2=edges[i+1];s+=poly([[x1,keyTop(x1)-2],[x2,keyTop(x2)-2],[x2,keyTop(x2)],[x1,keyTop(x1)]],CASE);}
  s+=poly([[0,split(0)],[2,split(2)],[2,keyTop(2)-2],[0,keyTop(0)-2]],CASE);
  s+=poly([[HX,keyTop(HX)-2],[HX+2,keyTop(HX+2)-2],[HX+2,bandTop(HX+2)],[HX,bandTop(HX)]],CASE);
  const band=(x1,x2)=>slopedBox(x1,x2,X=>bandTop(X)-2,bandTop,CASE);
  s+=band(HX,186.2)+band(218.8,230);
  s+=poly([[228,split(228)],[230,split(230)],[230,bandTop(230)],[228,bandTop(228)]],CASE);
  s+=line(...S(0,split(0)),...S(2,split(2)),'#ffffff',1.2)+line(...S(228,split(228)),...S(230,split(230)),'#ffffff',1.2);
  // Clear sheet under the window, the display and its mounting bosses.
  s+=slopedBox(186.5,218.5,X=>bandTop(X)-2.6,X=>bandTop(X)-2,'#a8d8d4');
  s+=slopedBox(185,220,X=>bandTop(X)-4.2,X=>bandTop(X)-2.6,'#142327');
  s+=slopedBox(185,220,X=>bandTop(X)-5.8,X=>bandTop(X)-4.2,'#246f9b');
  s+=slopedBox(206,212,X=>bandTop(X)-9.5,X=>bandTop(X)-5.8,SW);
  for(const x of [185.3,218.2]) s+=slopedBox(x,x+1.5,X=>bandTop(X)-5.8,X=>bandTop(X)-2,DARK);
  // Pico in its socket and the right-angle display header sit beside the display (dashed).
  s+=box(176,227,pcbT(201.5),pcbT(201.5)+8.5,'none',ghost)+box(176,227,pcbT(201.5)+8.5,pcbT(201.5)+9.5,'none',ghost)+box(224,230,pcbT(227)+9.5,pcbT(227)+12.5,'none',ghost);
  s+=box(199.7,220,pcbT(210),pcbT(210)+5,'none','stroke="#5f807b" stroke-width="1.2" stroke-dasharray="3 3"');
  const c1=S(209,bandTop(209)-9.5),c2=S(196,pcbT(205)+8),c3=S(201,pcbT(205)+3);
  s+=`<path d="M${c1[0]} ${c1[1]} Q${c2[0]} ${c2[1]} ${c3[0]} ${c3[1]}" fill="none" stroke="#7f9290" stroke-width="3" stroke-dasharray="7 4"/>`;
  // USB opening and on/off toggle in the back wall.
  s+=box(228,230,pcbT(227)+9,pcbT(227)+13,'#ffffff');
  s+=box(221,228,20.5,27.5,SW,'opacity=".85"')+box(228,231,22.5,25.5,METAL);
  s+=`<line x1="${S(231,24)[0]}" y1="${S(231,24)[1]}" x2="${S(236.5,30)[0]}" y2="${S(236.5,30)[1]}" stroke="#8a9a99" stroke-width="5" stroke-linecap="round"/>`;
  // Numbered callouts.
  const mark=(X,Z,n,toX,toZ)=>{
    const [x,y]=S(X,Z);let m='';
    if(toX!==undefined) {const [tx,ty]=S(toX,toZ);m+=line(x,y,tx,ty,'#7c928f',1.3);}
    return m+`<circle cx="${x}" cy="${y}" r="14" fill="#ffffff" stroke="#7c928f" stroke-width="1.5"/>`+txt(x,y+6,n,17,'#253a3b','text-anchor="middle" font-weight="bold"');
  };
  s+=mark(80,keyTop(80)+12,'1',89,pcbT(89)+10.3);
  s+=mark(20,keyTop(20)+14,'2',6,pcbT(6)+1.1);
  s+=mark(89,-8,'3',89,2);
  s+=mark(203,bandTop(203)+7,'4',203,bandTop(203));
  s+=mark(150,48,'5',186,bandTop(186)-3.4);
  s+=mark(138,40,'6',178,pcbT(178)+8);
  s+=mark(241,pcbT(227)+11,'7',230,pcbT(227)+11);
  s+=mark(244,21,'8',236,28);
  s+=mark(194,-8,'9',194,0);
  // One key, enlarged, at true proportions.
  const x0=250,y0=972,u=16;
  const K=(x,z)=>[x0+x*u,y0-z*u];
  const kp=(pts,c,extra='')=>polygon(pts.map(([x,z])=>K(x,z)),c,extra);
  const kb=(x1,x2,z1,z2,c,extra='')=>kp([[x1,z1],[x2,z1],[x2,z2],[x1,z2]],c,extra);
  s+=txt(48,765,'One key, enlarged',27);
  s+=kb(-12,12,-1.6,11,AIR);
  s+=kb(-12,12,-1.6,0,PCB);
  for(const x of [-6.25,6.25]) s+=kb(x-.4,x+.4,-2.6,.2,METAL)+kp([[x-1.1,-1.6],[x+1.1,-1.6],[x+.4,-2.4],[x-.4,-2.4]],'#c9cfcf');
  s+=kb(-12,-7.8,6,8,CASE)+kb(7.8,12,6,8,CASE);
  s+=kp([[-8.5,4.2],[8.5,4.2],[8.5,5.2],[7.5,5.2],[7.5,10.3],[-7.5,10.3],[-7.5,5.2],[-8.5,5.2]],CAP,`stroke="${CAPEDGE}" stroke-width="1.2"`);
  s+=kb(-6.3,6.3,4.2,7.3,AIR);
  s+=kb(-6,6,0,3.5,SW)+kb(-2,2,3.5,7.3,STEM);
  s+=kb(-3.3,-2,4.4,7.3,CAP)+kb(2,3.3,4.4,7.3,CAP);
  s+=txt(...K(0,8.4),'6×7',15,'#253a3b','text-anchor="middle"');
  const klabel=(x,z,tx,ty,l1,l2)=>{const [px,py]=K(x,z);return line(px,py,tx-8,ty-6,'#7c928f',1.3)+txt(tx,ty,l1,18)+(l2?txt(tx,ty+23,l2,18,'#5c706e'):'');};
  s+=klabel(2.7,6.4,470,800,'Cap pushes onto','the switch stem');
  s+=klabel(10.5,7.2,470,860,'Top shell: holes with','room to spare');
  s+=klabel(8.4,4.6,470,920,'Lip under the shell:','the cap can’t come out');
  s+=klabel(5,1.6,470,980,'12 mm switch takes the','press; nothing to tune');
  s+=txt(...K(-11.6,-1.15),'PCB',15,'#ffffff');
  // Legend.
  const legend=[
    'Printed caps push onto the 12 mm switch stems',
    'PCB screwed onto posts in the bottom shell',
    'Middle support stops the PCB flexing',
    'Raised display band: room for the Pico and display',
    '2-inch IPS display, fixed under a clear window',
    'Pico in its socket and the display header (beside the cut)',
    'USB opening: programming, or power from a charger',
    'On/off toggle switch',
    '3 × AA holder over a screw-on hatch (beside the cut)'
  ];
  legend.forEach((t,i)=>{const y=780+i*29;s+=`<circle cx="712" cy="${y-6}" r="11" fill="#ffffff" stroke="#7c928f" stroke-width="1.3"/>`+txt(712,y-1,String(i+1),14,'#253a3b','text-anchor="middle" font-weight="bold"')+txt(734,y,t,19);});
  s+=txt(48,1050,'Concept · dashed parts sit beside the cut · measure the real switch stem before drawing the caps',22,'#5c706e');
  return s+'</svg>';
}

async function save(name,svg) {
  const target=path.join(project,name);
  fs.writeFileSync(target+'.svg',svg);
  await sharp(Buffer.from(svg)).png().toFile(target+'.png');
  console.log(target+'.png');
}
Promise.all([save('board-tilt-mockup',tiltedMockup()),save('board-pcb-mounting',cutawayMockup())]).catch(e=>{console.error(e);process.exitCode=1;});
