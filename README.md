This is a timer developed on PIC16F84A-04/P microcontroller. It has accuracy of 0.985 seconds, so every second this timer makes 0.015 error.

# PIC16F84A LCD Timer

A stopwatch-style timer written in PIC16F84A assembly (MPASM). It counts up once per second and shows the elapsed time on an HD44780-compatible 8×2 character LCD. A pause button freezes the counter, and while paused a second button can add seconds manually.

The label shown next to the digits, `LAIKAS`, is Lithuanian for "time".

---

## Features

- Counts up in one-second steps and shows the result on an LCD
- Cascading digit counters: seconds, tens of seconds, and three further digits
- **Pause / resume** button, with software debounce
- **Manual increment** button, active while paused (one press adds one second)
- HD44780 initialisation in 8-bit mode, 2-line, display on, cursor off
- Interrupt handler skeleton that saves and restores `W` and `STATUS` (see [Notes](#notes))

---

## Hardware

| Part | Details |
|---|---|
| Microcontroller | PIC16F84A |
| Oscillator | XT crystal, **4 MHz** (1 instruction cycle = 1 µs; all delay routines assume this) |
| Display | HD44780-compatible character LCD, 8×2, 8-bit interface |
| Buttons | 2 push buttons, **active-high** (pin reads `1` while pressed) |

### Configuration bits

```
__CONFIG _XT_OSC & _WDT_OFF & _PWRTE_ON & _CP_OFF
```

XT oscillator, watchdog off, power-up timer on, code protection off.

### Pin map

| Pin | Direction | Function |
|---|---|---|
| RB0–RB7 | Output | LCD data bus D0–D7 |
| RA2 | Output | LCD `E` (enable) |
| RA3 | Output | LCD `RS` (register select) |
| RA0 | Input | **Increment button**: adds one second while paused |
| RA1 | Input | **Pause / resume button** |

`TRISA = b'00011'`, `TRISB = b'00000000'`.

The LCD `R/W` pin is not driven by the PIC, so tie it to GND (write-only operation). Delays are done in software instead of by reading the busy flag.

---

## How it works

### Startup

1. Clear ports and all counters.
2. Wait 200 ms, then send the HD44780 reset sequence (`0x30` three times).
3. Configure the LCD: `0x38` (8-bit, 2 lines), display off, clear, entry mode increment (`0x04`), display on with cursor off (`0x0C`).
4. Clear the screen and print `00000000 LAIKAS ` on the first line.
5. Wait one second, reset the low digit counters, and enter the main loop.

### Main loop

```
Start:
    call IncSecond    ; add 1 to the time and update the LCD
    call Velin2       ; ~1 s delay (also watches the pause button)
    goto Start
```

### Digit cascade

Each digit is stored in its own register. When a digit reaches its limit it is reset to `0`, written to the LCD, and the next digit up is incremented (`skiltis7 → skiltis6 → skiltis5 → skiltis4`).

| Register | LCD position (DDRAM cmd) | Subroutine | Range |
|---|---|---|---|
| `laikas0` | 7 (`0x87`) | `IncSecond` | 0–9 |
| `laikas1` | 6 (`0x86`) | `skiltis7` | 0–5 |
| `laikas2` | 5 (`0x85`) | `skiltis6` | 0–5 |
| `laikas3` | 4 (`0x84`) | `skiltis5` | 0–5 |
| `laikas4` | 3 (`0x83`) | `skiltis4` | 0–5 |

The digit characters come from the `lentele` lookup table (`addwf PCL` + `retlw '0'…'9'`). When the last digit (`laikas4`) overflows, the program jumps back to `Start1`, which redraws the screen. Display positions 0–2 are static zeros.

### Pause mode

Pause is implemented by **polling**. `Velin2` checks RA1 on every pass of its delay loop.

```
RA1 pressed  ->  Pauze
                 1. debounce, wait for the button to be released
                 2. loop (Pauze2):
                      RA0 pressed -> IncSecond once, wait for release, debounce
                      RA1 pressed -> leave the loop
                 3. debounce, wait for RA1 release
                 return  -> counting continues
```

While paused the display does not advance on its own. It changes only when RA0 is pressed. Each RA0 press adds exactly one second.

---

## Code structure

| Label | Purpose |
|---|---|
| `Main` | Port, register and LCD initialisation |
| `Start1` | Clear the LCD and print the static text |
| `Start` | Main loop |
| `IncSecond` | Increment the seconds digit and refresh it on the LCD |
| `skiltis7` / `skiltis6` / `skiltis5` / `skiltis4` | Carry into the next digit, reset the previous one |
| `lentele` | Digit → ASCII lookup table |
| `Komanda` | Send an LCD **command** (`RS = 0`, byte on PORTB, pulse `E`) |
| `Duomenys` | Send an LCD **data** byte (`RS = 1`, byte on PORTB, pulse `E`) |
| `Velin100mks` | ≈ 100 µs delay (LCD command settling time) |
| `Velin5ms` | ≈ 5 ms delay (debounce, LCD init) |
| `Velin200ms` | ≈ 200 ms delay (power-up wait) |
| `Velin2` | ≈ 1 s delay with pause-button polling |
| `Velin1` | Alternative ≈ 1 s delay (currently not called) |
| `Pauze`, `Pauze2`, `Pauze3` | Pause state machine |

### Name glossary (Lithuanian)

| Word | Meaning |
|---|---|
| `Velin…` | delay |
| `Komanda` | command |
| `Duomenys` | data |
| `skiltis` | digit / column |
| `lentele` | table |
| `Pauze` | pause |
| `laikas` | time |
| `busena` | state |
| `mygtukas` | button |

---

## Timing

All timing assumes a 4 MHz crystal.

| Routine | Calculation | Result |
|---|---|---|
| `Velin100mks` | 33 × 3 cycles | ≈ 100 µs |
| `Velin5ms` | 7 × 256 × 3 cycles | ≈ 5.4 ms |
| `Velin200ms` | 256 × 256 × 3 cycles | ≈ 196 ms |
| `Velin2` | 3 × 256 × 256 × 5 cycles | ≈ 0.98 s |

The real period of the main loop is a little over one second. `Velin2` is about 0.98 s, and `IncSecond` adds the LCD update time (several `Velin100mks` calls plus the `Komanda`/`Duomenys` transfers). To trim the period, adjust the `Kint6` start value or add a fixed delay.

---

## Register map

| Address | Name | Use |
|---|---|---|
| `0x0C`–`0x12` | `Kint0`–`Kint6` | Delay loop counters |
| `0x13`–`0x17` | `laikas0`–`laikas4` | Time digits |
| `0x18` | `busena` | State flag (reserved for the interrupt-based pause) |
| `0x19` | `Wreg` | Saved `W` in the ISR |
| `0x20` | `Stat` | Saved `STATUS` in the ISR |

---

## Build and run

1. Create an MPLAB X (or MPLAB 8) project for the **PIC16F84A** and add the `.asm` file.
2. Assemble with **MPASM**. The file already includes `<p16F84a.inc>` and the configuration bits.
3. Program the resulting `.hex` onto the chip, or load it into a simulator such as Proteus.
4. Wire the circuit as in the [pin map](#pin-map) and power it up. The counter starts automatically.

---

## Notes

- **Stack depth:** the PIC16F84A has only 8 return-address levels. The deepest call chain is `Velin2 → Pauze → IncSecond → skiltis7 → skiltis6 → skiltis5 → skiltis4 → Velin100mks`. Do not add more nested calls inside it.
- **Shared counters:** `Velin5ms` and `Velin200ms` reuse `Kint1`. They rely on it being `0` (256 passes) when they start, so avoid giving it other values.
- **Interrupts:** the ISR at `0x004` (toggles `busena` on an `INTF` event) is included as a skeleton for an interrupt-driven pause. `INTCON` is cleared at startup and interrupts are never enabled, so the current pause works only through button polling.
- **Buttons are active-high.** If you wire them active-low, invert the `btfsc`/`btfss` tests on `PORTA`.

---

## Planned work

- Count all digit positions to the full range (all 8 columns)
- Pause using the external interrupt (RB0/INT) instead of polling
- Set the time with buttons: move between hours / minutes / seconds, one button to increment, one to confirm (OK), then count from the chosen time
- A Python tool that patches the `.hex` file so the initial `00:00:00` is replaced by the current OS time, and adds the date
- Display and edit the date as well as the time
