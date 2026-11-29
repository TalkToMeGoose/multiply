"""Draw hardware/key-wiring.svg: an x-ray view of the 18 keys wired to the Pico H, to scale.

Run from the project folder:  python3 tools/render-key-wiring.py
It also prints each wire's routed length in mm (Pico placed centred just behind the plate).
"""
import math
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / "hardware" / "key-wiring.svg"

S = 5.5            # px per mm
W, H = 1200, 1010
FONT = "DejaVu Sans, Liberation Sans, Arial, sans-serif"

# Ribbon-style colours (no black: black is reserved for ground)
COLS = ["#8B5A2B", "#D62828", "#F77F00", "#F2C318", "#2A9D4B",
        "#1D5FD1", "#7B3FB8", "#9AA0A6", "#FFFFFF"]

out = []
def add(s): out.append(s)

# ---------- geometry ----------
CX = 600
PICO_T = 190
PICO_H = 21 * S
PICO_W = 51 * S
PICO_L = CX - PICO_W / 2
PITCH = 2.54 * S
INSET = 1.61 * S
Y_NEAR = PICO_T + PICO_H - INSET     # pins facing the keys (pins 1-20)
Y_FAR = PICO_T + INSET               # far pins (40..21 left->right)
def pin_x(idx): return CX - 9.5 * PITCH + idx * PITCH

PLATE_T = 400
PLATE_H = 60 * S
PLATE_L = CX - 90 * S
ROW_Y = {"top": PLATE_T + 16 * S, "bot": PLATE_T + 46 * S}
def key_x(k): return CX + (k - 5) * 19 * S
def pin_a(k, row): return key_x(k) - 3.81 * S, ROW_Y[row] - 2.54 * S
def pin_b(k, row): return key_x(k) + 2.54 * S, ROW_Y[row] - 5.08 * S

TOP_IDX = [0, 1, 3, 4, 5, 6, 8, 9, 10]           # GP0..GP8 (near edge)
BOT_IDX = [11, 13, 14, 15, 16, 18, 19]            # GP9..GP15 (near edge)
BOT_FAR = {8: 11, 9: 9}                           # GP22 = pin 29, GP26 = pin 31 (far edge)
GND_IDX = 2                                       # pin 3 GND (near edge)

lengths = {}

def path_len(pts):
    """Approximate length (mm) of a polyline of sampled points."""
    return sum(math.dist(pts[i], pts[i + 1]) for i in range(len(pts) - 1)) / S

def bez(p0, p1, p2, p3, n=40):
    return [((1-t)**3*p0[0] + 3*(1-t)**2*t*p1[0] + 3*(1-t)*t*t*p2[0] + t**3*p3[0],
             (1-t)**3*p0[1] + 3*(1-t)**2*t*p1[1] + 3*(1-t)*t*t*p2[1] + t**3*p3[1])
            for t in [i / n for i in range(n + 1)]]

# ---------- svg ----------
add(f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" font-family="{FONT}">')
add(f'<rect width="{W}" height="{H}" fill="#FBFAF7"/>')

# Title
add(f'<text x="40" y="54" font-size="30" font-weight="bold" fill="#1d2b2b">How the 18 keys are wired</text>')
add(f'<text x="40" y="86" font-size="17" fill="#4a5a5a">X-ray view from above: the plate is see-through, so the keys are where you know them (key 1 on the left). Drawn to scale.</text>')

# Screen box + its (finished) wires
SCR = (880, 104, 130, 56)
add(f'<rect x="{SCR[0]}" y="{SCR[1]}" width="{SCR[2]}" height="{SCR[3]}" rx="6" fill="#20303a"/>')
add(f'<text x="{SCR[0]+SCR[2]/2}" y="{SCR[1]+35}" font-size="15" fill="#cfe" text-anchor="middle">screen</text>')
for n, idx in enumerate([4, 13, 14, 15, 16, 17, 18, 19]):
    x = pin_x(idx)
    yt = SCR[1] + 8 + n * 5.5
    add(f'<path d="M {x:.1f} {Y_FAR:.1f} L {x:.1f} {yt:.1f} L {SCR[0]} {yt:.1f}" '
        f'fill="none" stroke="#c9ced1" stroke-width="2.5" stroke-linejoin="round"/>')
add(f'<text x="{SCR[0]+SCR[2]+44}" y="{SCR[1]+24}" font-size="15" fill="#6b7b7b">wired</text>')
add(f'<text x="{SCR[0]+SCR[2]+44}" y="{SCR[1]+44}" font-size="15" fill="#6b7b7b">27 Nov ✓</text>')

# Plate
add(f'<rect x="{PLATE_L}" y="{PLATE_T}" width="{180*S}" height="{PLATE_H}" rx="14" fill="#2f8f8a" opacity="0.18" stroke="#2f8f8a" stroke-width="2"/>')
add(f'<text x="{PLATE_L+12}" y="{PLATE_T+PLATE_H-12}" font-size="14" fill="#2f6f6a">switch plate</text>')
add(f'<text x="{CX}" y="{(ROW_Y["top"]+ROW_Y["bot"])/2+14}" font-size="34" fill="#2f8f8a" opacity="0.5" text-anchor="middle">×</text>')

# Switches
for row in ("top", "bot"):
    for k in range(1, 10):
        x, y = key_x(k), ROW_Y[row]
        h = 7 * S
        add(f'<rect x="{x-h:.1f}" y="{y-h:.1f}" width="{2*h:.1f}" height="{2*h:.1f}" rx="5" fill="#ffffff" stroke="#8c9a9a" stroke-width="1.5"/>')
        add(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{2*S:.1f}" fill="#e8ecec" stroke="#b6c0c0"/>')
        add(f'<text x="{x:.1f}" y="{y+h-6:.1f}" font-size="22" font-weight="bold" fill="#9aa8a8" text-anchor="middle">{k}</text>')

# Ground rails (drawn before signal wires so wires cross over them)
rail_left = PLATE_L + 22
for row in ("top", "bot"):
    _, ay = pin_a(1, row)
    ax9, _ = pin_a(9, row)
    add(f'<line x1="{rail_left}" y1="{ay:.1f}" x2="{ax9:.1f}" y2="{ay:.1f}" stroke="#8a4f1c" stroke-width="6" stroke-linecap="round"/>')
    add(f'<line x1="{rail_left}" y1="{ay:.1f}" x2="{ax9:.1f}" y2="{ay:.1f}" stroke="#d98c46" stroke-width="3.5" stroke-linecap="round"/>')
ty = pin_a(1, "top")[1]
by = pin_a(1, "bot")[1]
add(f'<line x1="{rail_left}" y1="{ty:.1f}" x2="{rail_left}" y2="{by:.1f}" stroke="#8a4f1c" stroke-width="6" stroke-linecap="round"/>')
add(f'<line x1="{rail_left}" y1="{ty:.1f}" x2="{rail_left}" y2="{by:.1f}" stroke="#d98c46" stroke-width="3.5" stroke-linecap="round"/>')

# Ground lead (black) from the rail corner to pin 3 GND
gx = pin_x(GND_IDX)
p0, p1, p2, p3 = (rail_left, ty), (rail_left, 330), (gx, 380), (gx, Y_NEAR)
lengths["ground lead"] = path_len(bez(p0, p1, p2, p3))
add(f'<path d="M {p0[0]} {p0[1]:.1f} C {p1[0]} {p1[1]}, {p2[0]:.1f} {p2[1]}, {p3[0]:.1f} {p3[1]:.1f}" fill="none" stroke="#FBFAF7" stroke-width="9"/>')
add(f'<path d="M {p0[0]} {p0[1]:.1f} C {p1[0]} {p1[1]}, {p2[0]:.1f} {p2[1]}, {p3[0]:.1f} {p3[1]:.1f}" fill="none" stroke="#111" stroke-width="5"/>')

def wire(d, col, pts, name):
    lengths[name] = path_len(pts)
    add(f'<path d="{d}" fill="none" stroke="#FBFAF7" stroke-width="9" stroke-linejoin="round"/>')
    if col == "#FFFFFF":
        add(f'<path d="{d}" fill="none" stroke="#7d7d7d" stroke-width="6" stroke-linejoin="round"/>')
        add(f'<path d="{d}" fill="none" stroke="#ffffff" stroke-width="3.5" stroke-linejoin="round"/>')
    else:
        add(f'<path d="{d}" fill="none" stroke="{col}" stroke-width="5" stroke-linejoin="round"/>')

# Top-row signal wires -> GP0..GP8
for k in range(1, 10):
    bx, byy = pin_b(k, "top")
    px = pin_x(TOP_IDX[k - 1])
    ya = PLATE_T + 6
    c = [(bx, ya), (bx, 340), (px, 370), (px, Y_NEAR)]
    pts = [(bx, byy), (bx, ya)] + bez(*c)
    d = f"M {bx:.1f} {byy:.1f} L {bx:.1f} {ya} C {bx:.1f} 340, {px:.1f} 370, {px:.1f} {Y_NEAR:.1f}"
    wire(d, COLS[k - 1], pts, f"top {k}")

# Bottom-row signal wires: up between the top-row switches
YMID = (ROW_Y["top"] + ROW_Y["bot"]) / 2 - 2
for k in range(1, 10):
    bx, byy = pin_b(k, "bot")
    xg = key_x(k) + 9.5 * S
    ya = PLATE_T + 6
    if k <= 7:
        px = pin_x(BOT_IDX[k - 1])
        c = [(xg, ya), (xg, 345), (px, 365), (px, Y_NEAR)]
        pts = [(bx, byy), (bx, YMID), (xg, YMID), (xg, ya)] + bez(*c)
        d = (f"M {bx:.1f} {byy:.1f} L {bx:.1f} {YMID:.1f} L {xg:.1f} {YMID:.1f} L {xg:.1f} {ya} "
             f"C {xg:.1f} 345, {px:.1f} 365, {px:.1f} {Y_NEAR:.1f}")
    else:
        px = pin_x(BOT_FAR[k])
        side = PICO_L + PICO_W + 34 + (k - 8) * 16
        yo = 176 - (k - 8) * 12
        c1 = [(xg, ya), (xg, 330), (side, 360), (side, 270)]
        pts = [(bx, byy), (bx, YMID), (xg, YMID), (xg, ya)] + bez(*c1) + [(side, yo), (px, yo), (px, Y_FAR)]
        d = (f"M {bx:.1f} {byy:.1f} L {bx:.1f} {YMID:.1f} L {xg:.1f} {YMID:.1f} L {xg:.1f} {ya} "
             f"C {xg:.1f} 330, {side:.1f} 360, {side:.1f} 270 "
             f"L {side:.1f} {yo} L {px:.1f} {yo} L {px:.1f} {Y_FAR:.1f}")
    wire(d, COLS[k - 1], pts, f"bottom {k}")

# Solder joints on switch pins
for row in ("top", "bot"):
    for k in range(1, 10):
        ax, ay = pin_a(k, row)
        bx, byy = pin_b(k, row)
        add(f'<circle cx="{ax:.1f}" cy="{ay:.1f}" r="5.5" fill="#cfcfcf" stroke="#5f5f5f" stroke-width="1.5"/>')
        add(f'<circle cx="{bx:.1f}" cy="{byy:.1f}" r="5.5" fill="#d8b24a" stroke="#6b5212" stroke-width="1.5"/>')

# Pico
add(f'<rect x="{PICO_L:.1f}" y="{PICO_T}" width="{PICO_W:.1f}" height="{PICO_H:.1f}" rx="6" fill="#1f7a3a" stroke="#0f4f22" stroke-width="2"/>')
add(f'<rect x="{PICO_L-10:.1f}" y="{PICO_T+PICO_H/2-22:.1f}" width="22" height="44" rx="3" fill="#b9bec2" stroke="#7b8085"/>')
add(f'<text x="{PICO_L-18:.1f}" y="{PICO_T+PICO_H/2+5:.1f}" font-size="13" fill="#6b7b7b" text-anchor="end">USB</text>')
add(f'<text x="{CX}" y="{PICO_T+PICO_H/2+7:.1f}" font-size="19" font-weight="bold" fill="#e9f5ec" text-anchor="middle">Pico H</text>')
for i in range(20):
    for y in (Y_NEAR, Y_FAR):
        add(f'<circle cx="{pin_x(i):.1f}" cy="{y:.1f}" r="3" fill="#e2c46a"/>')

near_labels = {0: "GP0", 1: "GP1", 2: "GND", 3: "GP2", 4: "GP3", 5: "GP4", 6: "GP5", 8: "GP6", 9: "GP7",
               10: "GP8", 11: "GP9", 13: "GP10", 14: "GP11", 15: "GP12", 16: "GP13", 18: "GP14", 19: "GP15"}
far_labels = {11: "GP22", 9: "GP26"}
for idx, lab in near_labels.items():
    x = pin_x(idx)
    add(f'<text transform="translate({x+4:.1f},{Y_NEAR-9:.1f}) rotate(-90)" font-size="10.5" fill="#ffffff">{lab}</text>')
for idx, lab in far_labels.items():
    x = pin_x(idx)
    add(f'<text transform="translate({x+4:.1f},{Y_FAR+9:.1f}) rotate(-90)" font-size="10.5" fill="#ffffff" text-anchor="end">{lab}</text>')

# Plugs on used pins
for idx in list(near_labels):
    if idx in (7, 12, 17):
        continue
    add(f'<rect x="{pin_x(idx)-5:.1f}" y="{Y_NEAR-5:.1f}" width="10" height="10" fill="#111" opacity="0.85"/>')
for idx in (9, 11, 4, 13, 14, 15, 16, 17, 18, 19):
    add(f'<rect x="{pin_x(idx)-5:.1f}" y="{Y_FAR-5:.1f}" width="10" height="10" fill="#111" opacity="0.85"/>')

# Callout markers
def badge(x, y, n):
    add(f'<circle cx="{x}" cy="{y}" r="15" fill="#1d2b2b"/>')
    add(f'<text x="{x}" y="{y+6}" font-size="17" font-weight="bold" fill="#fff" text-anchor="middle">{n}</text>')
badge(rail_left - 2, (ty + by) / 2 + 40, 1)
badge(key_x(5) + 2.54 * S + 22, ROW_Y["top"] - 70, 2)
badge(key_x(3) + 9.5 * S, YMID + 30, 3)
badge(SCR[0] + SCR[2] + 22, SCR[1] + SCR[3] / 2 - 4, 4)

# Legend
LY = PLATE_T + PLATE_H + 50
items = [
    ("1", "Ground wire (bare copper): touches the LEFT pin of all 18 switches.",
          "One black plug lead joins it to any GND pin on the Pico."),
    ("2", "One wire per key: from the RIGHT pin to that key's own Pico pin.",
          "Top row 1–9 → GP0–GP8.  Bottom row 1–7 → GP9–GP15, 8 → GP22, 9 → GP26."),
    ("3", "Bottom-row wires go up through the gaps between the top-row switches.", ""),
    ("4", "The screen's 8 wires (soldered and tested on 27 November).", ""),
]
y = LY
for n, a, b in items:
    badge(55, y - 6, n)
    add(f'<text x="85" y="{y}" font-size="17" fill="#1d2b2b">{a}</text>')
    if b:
        add(f'<text x="85" y="{y+23}" font-size="17" fill="#4a5a5a">{b}</text>')
        y += 56
    else:
        y += 40
add(f'<text x="40" y="{y+8}" font-size="16" fill="#9b3d12">Tip: when you turn the plate over to solder, left and right swap. Write each key\'s number on the underside first.</text>')

add('</svg>')

OUT.write_text("\n".join(out), encoding="utf-8")
print(f"wrote {OUT}")
for k, v in lengths.items():
    print(f"{k:12s} {v:6.1f} mm")
