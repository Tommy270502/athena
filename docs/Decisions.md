# Athena Decisions

## Purpose

This document records concrete design decisions and keeps them separate from open questions.

## Confirmed Decisions

### Project Direction

- Athena is a hardware project first and a software project later.
- The board shall remain strongly aligned with the learning path implied by Zettbrett.
- Documentation shall be maintained primarily in Markdown.
- Preferred fabrication and assembly path: `JLCPCB` fabrication and assembly with part sourcing biased toward `LCSC` where practical

### Platform

- Central device: `Zynq-7020`
- PCIe intent: real hardware capability now, fuller software enablement later
- Primary instrument role: frequency response analysis using a generated stimulus and measured response path
- Board form intent: motherboard `PCIe` slot insertion
- Power source intent: draw operating power from the PCIe slot
- Slot-power baseline: conservative slot-only budget of `<= 10 W`, with `<= 8 W` preferred for normal operation margin
- Slot rails to use: `+12 V`, `+3.3 V`, and `+3.3 Vaux`
- Baseline buck converter choice: `4 x Silergy SY8003ADFC` in `QFN`

### Memory And Storage

- `DDR3L`: `2 x Micron MT41K256M16TW-107` for `1 GiB` total
- `QSPI flash`: `Winbond W25Q128JVEIQ` `16 MB`
- `eMMC`: `SkyHigh S40FC004C1B2C00000` `4 GB`

### Debug

- Required debug access: `FT2232H`-based `USB-UART` and `USB-JTAG`
- Debug connector direction: backplane `USB Micro-B`
- Auxiliary debug access: dedicated `JTAG` header

### Analog

- ADC resolution baseline: `12-bit`
- DAC resolution baseline: `12-bit`
- Measurement goal: low-frequency frequency response analysis with at least `20 kHz` measurable comfortably
- Preferred converter style: simple serial interface, moderate throughput, easy bring-up
- Backplane analog connector choice: `SMA`

### Scope

- Rev A success does not require complete PCIe host software enablement.
- Rev A should prioritize architecture, layout discipline, and bring-up readiness over feature count.

## Provisional Decisions

These are current working assumptions and may still change with documented justification.

- PCIe lane scope should begin at `x1`
- converter throughput target should be around `250 kSPS`
- analog path should begin as single-channel and single-ended for straightforward FRA bring-up
- `QSPI flash` should be the primary boot device

## Open Decisions

- final DDR3L routing and termination details
- host-visible FRA control and data interface definition for later PCIe software work
- exact ADC part
- exact DAC part
- exact SMA connector part
- analog reference part selection
- analog input/output ranges

## Recommended Defaults For Open Items

Use these as the default direction unless schematic capture or sourcing forces a change.

Across all open-item selections, prefer parts that are available through `LCSC` and compatible with `JLCPCB` assembly workflows when that does not create a worse technical decision. If the best architectural part is not practical through that flow, document it explicitly and decide whether it should be hand-assembled or replaced.

### DDR3L

- selected parts: `2 x Micron MT41K256M16TW-107`
- target topology: two `x16` `DDR3L` devices on a `x32` memory bus
- total capacity: `1 GiB`
- keep the interface conservative and close to proven `Zynq-7000` reference designs
- avoid ECC and unnecessary topology complexity beyond what the selected two-device memory bus requires
- prefer a package and sourcing path that do not force exotic assembly assumptions unless the memory choice clearly justifies it

This fixes the memory architecture early enough to drive pin planning, power budgeting, and routing constraints from the start.

### QSPI Flash

- selected part: `Winbond W25Q128JVEIQ`
- capacity: `16 MB`
- keep to the standard `3.3 V` serial NOR boot path
- keep boot from `QSPI` as the primary path
- choose a package that is easy to inspect and rework if needed
- strongly prefer an `LCSC`-stocked part that `JLCPCB` can place routinely

The main goal is predictable boot behavior, not flash performance.

### eMMC

- selected part: `SkyHigh S40FC004C1B2C00000`
- capacity: `4 GB`
- package direction: `0.65 mm` pitch `BGA`
- prefer a conservative `x8` interface option
- do not optimize for peak eMMC speed in Rev A
- choose a vendor family with clear boot and layout guidance
- if `JLCPCB` assembly support for the package is awkward, treat hand assembly or alternate sourcing as a deliberate exception rather than the default

The eMMC should be treated as a convenience storage device, not a performance feature.

### FTDI

- selected device: `FT2232H`
- use a single dual-channel `FTDI` device to cover `JTAG` and `UART`
- keep the debug path on one backplane `USB Micro-B` connector for Rev A
- include an auxiliary `JTAG` header for external debug access

This reduces BOM count and keeps bring-up simpler.

### ADC

- prefer a single-channel `12-bit` `SPI` ADC in the `250 kSPS` to `500 kSPS` class
- keep the analog input single-ended in Rev A
- choose a part with an internal or very simple external reference requirement
- prefer a mainstream package and `LCSC`-available part over a slightly nicer converter that complicates procurement

The ADC should be easy to talk to from PL or PS logic without timing drama.

### DAC

- prefer a single-channel `12-bit` serial DAC with simple software control
- keep the output unipolar in Rev A
- avoid waveform-generation ambitions that require a fast parallel DAC or complex output stage
- prefer a part that `JLCPCB` can assemble without special handling

The DAC only needs to support credible low-frequency FRA stimulus generation.

### Analog Range And Reference

- start with a shared `2.5 V` analog reference strategy
- default to `0 V` to `2.5 V` single-ended analog input and output ranges
- add simple RC anti-alias filtering on the ADC input and light output smoothing on the DAC output

This keeps the analog path measurable and debuggable without introducing bipolar supplies.

### SMA Connector Choice

- prefer edge-mount `SMA` connectors with a well-supported footprint
- prioritize bracket fit, ground stitching, and cable clearance over cosmetic symmetry

The connector launch matters more than the exact connector brand in early design.

### Host-Facing Definition

- document a future `PCIe x1` endpoint model with a small register interface first
- assume the host eventually sees control and status registers for FRA stimulus, FRA measurement, and board management
- do not depend on DMA or a complex software stack in the initial architecture

This gives the project a credible host-integration story without requiring Rev A to finish it.

## Change Rule

If a confirmed decision changes, update this file and briefly state:

- what changed
- why it changed
- what impact it has on schematic, layout, or bring-up
