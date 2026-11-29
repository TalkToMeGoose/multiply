# Disposable AA battery power

Updated **2026-11-29**. The user chose disposable AA cells on 18 October. On 29 October the 5 V booster design was replaced by a simpler one: the batteries feed the Pico directly through a diode. All parts were bought on 21 November: the BH-331-3A holder, the E-KWS10 rocker switch and 1N4001 diodes. The display is the 1.54" ST7789 module. The power circuit hasn't been built or tested yet (step 6 of the [step-by-step guide](step-by-step.md)).

## The circuit

```mermaid
flowchart LR
    AA[3 × AA cells] --> SW[Rocker switch, back wall]
    SW --> D[1N4001 diode]
    D --> VSYS[Pico VSYS, pin 39]
    USB[Pico micro-USB] -->|Pico's own diode| VSYS
    VSYS --> REG[Pico's built-in 3.3 V regulator]
    REG --> OUT[Pico 3V3 OUT, pin 36]
    OUT --> LCD[Display VCC]
```

1. **Batteries:** three AA cells in the BH-331-3A holder. The holder's black lead goes to GND.
2. **Switch:** the red lead goes through the E-KWS10 rocker switch (its two terminals). Off means the batteries are fully disconnected, so nothing drains them.
3. **Diode:** from the switch, through a 1N4001 diode (stripe towards the Pico), into the Pico's VSYS pin.
4. **The Pico makes its own 3.3 V.** Its built-in regulator accepts anything from 1.8 V to 5.5 V on VSYS. The [Pico datasheet](https://datasheets.raspberrypi.com/pico/pico-datasheet.pdf) names three AA cells as a suitable source.
5. **The display runs from the Pico's 3V3 OUT pin.** The 1.54" module is listed for 3.3 V supply and logic, which matches the Pico's 3.3 V signals. Never feed it 5 V. Tested on USB power on 27 November.

Leave the Pico's 3V3_EN pin unconnected.

## Why this design

- **Fewer parts.** No separate booster module, which saves €5.90, and that module sold out anyway.
- **USB is safe with batteries fitted.** USB reaches VSYS through the Pico's own diode, and the external diode stops it flowing back into the batteries. This is the arrangement the Pico datasheet recommends for adding a second power source. You can program the Pico with the batteries in and the switch on.
- **USB also powers the display,** because the display hangs off the Pico's 3.3 V. With a rear USB opening you can run the device from a phone charger when the batteries are flat.
- **Reversed batteries are blocked** by the same diode.
- **Battery level is free to read.** The Pico already measures VSYS internally (`board.VOLTAGE_MONITOR` in CircuitPython), and `board.VBUS_SENSE` tells the firmware whether USB is plugged in. No extra parts or pins are needed.

## The diode

The 1N4001 is in stock at BerryBase. It drops about 0.7–0.9 V, which wastes roughly a fifth of the battery energy. A Schottky diode (1N5817 or 1N5819) drops only about 0.3 V and comes in the same DO-41 package, so it's a straight swap in the battery lead. Neither BerryBase nor Welectron sold one on 29 October. Start with the 1N4001 and swap in a Schottky later if you come across one.

Insulate the diode and its joints with heat-shrink or electrical tape.

## Rules

- **Three cells only.** Four cells, or any source above 5.5 V on VSYS, can damage the Pico.
- Alkaline cells are the default. NiMH rechargeables (3 × 1.2 V) also work, but need a different low-battery threshold.
- Keep battery contacts and wires away from the switch solder joints, the bare key ground wire and screws, and strain-relieve the leads.
- **Optional fuse:** a 0.5 A resettable PTC fuse in the battery lead protects against a short circuit. BerryBase doesn't stock one. It can be added in the red lead later.

## Low battery and battery life

- **Low-battery stop (firmware):** when VSYS drops to roughly 1.0 V per cell (to be calibrated with a multimeter), show a simple empty-battery symbol, turn off the backlight and stop. Running alkaline cells completely flat makes them more likely to leak. Skip this check when `VBUS_SENSE` says USB is connected.
- **Idle sleep (firmware):** after about 5 minutes without a press, turn off the backlight. The next press wakes the screen and shows that key's equation. This matters because a child will forget the switch.
- **Rough runtime estimate:** about 100 mA while the screen is lit, which is very roughly 10–20 hours of screen-on time from three alkaline cells. This is an unmeasured estimate. Measure the real current during the bench test.

## Enclosure

- The holder sits at the back of the case, where the wedge is tallest. Cells are replaced through a screw-fastened hatch underneath.
- The rocker switch snaps into a rectangular cutout in the back wall. Measure its cutout size, bezel and depth before drawing the hole ([measurements](../mechanical/measurements.md)).
- Mark the battery polarity inside the hatch.

## Checks during the build

1. With the batteries in and the switch off, the multimeter shows no current flowing.
2. With the switch on, VSYS is about 0.7–0.9 V below the battery voltage.
3. With USB plugged in and the switch on, no current flows into the batteries: measure in the battery lead.
4. The display works on both USB alone and batteries alone.
5. Measure the current with the screen lit and with the backlight off, and write both down.
