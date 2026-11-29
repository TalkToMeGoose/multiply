# Screen test for the 1.54" ST7789 (240 x 240). Tested on 27 November 2026 with
# CircuitPython 10.3.2 on the Pico H. Copy to CIRCUITPY as code.py.
#
# Needs in CIRCUITPY/lib (from the Adafruit bundle for 10.x):
#   adafruit_st7789.mpy, adafruit_display_text/
#
# Shows a white frame (to check the picture lines up), a small "6 x 7" and a big
# product, changing every 2 seconds: even answers blue, odd answers orange.
import time
import board
import busio
import displayio
import fourwire
import terminalio
from adafruit_display_text import label
from adafruit_st7789 import ST7789

displayio.release_displays()
spi = busio.SPI(clock=board.GP18, MOSI=board.GP19)
bus = fourwire.FourWire(spi, command=board.GP16, chip_select=board.GP17,
                        reset=board.GP20, baudrate=24_000_000)
# rowstart=80 is right for this screen at rotation 0 (wires leave the bottom edge).
# If one edge shows random dots or the white frame is cut off, try rowstart=0.
display = ST7789(bus, width=240, height=240, rowstart=80, backlight_pin=board.GP21)

screen = displayio.Group()
display.root_group = screen

# White frame around the edge, to check the picture lines up
frame = displayio.Bitmap(240, 240, 2)
pal = displayio.Palette(2)
pal[0] = 0x000000
pal[1] = 0xFFFFFF
for i in range(240):
    for t in (0, 1, 238, 239):
        frame[i, t] = 1
        frame[t, i] = 1
screen.append(displayio.TileGrid(frame, pixel_shader=pal))

small = label.Label(terminalio.FONT, text="", color=0x888888, scale=3,
                    anchor_point=(0.5, 0.5), anchored_position=(120, 45))
big = label.Label(terminalio.FONT, text="", color=0x3399FF, scale=10,
                  anchor_point=(0.5, 0.5), anchored_position=(120, 145))
screen.append(small)
screen.append(big)

while True:
    for a, b in [(6, 7), (9, 9), (3, 4), (7, 7)]:
        small.text = f"{a} x {b}"
        big.text = str(a * b)
        big.color = 0x3399FF if (a * b) % 2 == 0 else 0xFF9900
        time.sleep(2)
