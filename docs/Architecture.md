# Athena Architecture

## Purpose

This document defines the first-revision hardware architecture for Athena so the schematic and PCB can be developed against a stable system-level plan.

## Diagram Source

The current system-level block diagram source is:

- [`System Architecture.drawio`](./System%20Architecture.drawio)

## Revision 1 Goal

Athena Rev A is a `Zynq-7020`-centered PCIe instrumentation platform for frequency response analysis that:

- plugs into a motherboard `PCIe` slot
- provides the hardware foundation for later PCIe host integration and FRA automation
- includes `2 x Micron MT41K256M16TW-107 DDR3L` devices (`1 GiB` total), `16 MB QSPI flash`, and `4 GB SkyHigh S40FC004C1B2C00000 eMMC`
- exposes debug access over `USB`, `UART`, and `JTAG`
- includes at least one `12-bit ADC` measurement path and one `12-bit DAC` stimulus path
- supports low-frequency frequency-response work with `20 kHz` measurable comfortably
- draws operating power from the PCIe slot within a conservative `<= 10 W` slot-only budget

## System Blocks

- `PCIe edge interface`
  - mechanical insertion into a motherboard slot
  - slot power intake
  - physical and electrical provisions for later host integration and FRA control/status visibility
- `Zynq-7020`
  - central processing and programmable logic device
  - PS used for boot, management, storage access, FRA orchestration, and debug-oriented software
  - PL used for timing-sensitive logic, ADC/DAC interfacing, sample movement, and later PCIe-related work
- `DDR3L`
  - `2 x Micron MT41K256M16TW-107`
  - `1 GiB` total
  - primary external memory for the Zynq processing system
- `QSPI flash`
  - `Winbond W25Q128JVEIQ`
  - `16 MB`
  - nonvolatile boot/configuration storage
- `eMMC`
  - `SkyHigh S40FC004C1B2C00000`
  - `4 GB`
  - `0.65 mm` pitch `BGA`
  - bulk on-board storage
- `Power conversion`
  - `4 x Silergy SY8003ADFC`
  - `QFN`
  - buck converters for the major onboard rails
- `Debug interfaces`
  - `FT2232H`-based `USB-JTAG` for programming and low-level debug
  - `FT2232H`-based `USB-UART` for console and early bring-up
  - auxiliary `JTAG` header for external debug access
  - backplane `USB Micro-B` connector for host-side debug access
- `Analog input`
  - at least one `12-bit ADC`
  - used as the primary response-measurement path
  - connected to the Zynq through a simple digital interface
  - exposed on the backplane through an `SMA` connector
- `Analog output`
  - at least one `12-bit DAC`
  - used as the primary FRA stimulus path
  - connected to the Zynq through a simple digital interface
  - exposed on the backplane through an `SMA` connector
## First-Revision Scope Boundary

Included in Rev A:

- credible PCIe-capable hardware provisions
- complete schematic and PCB
- memory, storage, clocking, reset, power, and debug foundations
- ADC and DAC subsystems suitable for low-frequency frequency-response measurement

Deferred beyond Rev A success criteria:

- full PCIe endpoint software enablement
- host drivers
- production-grade PCIe validation
- ambitious multi-channel mixed-signal instrumentation

## PCIe Baseline

The first revision should be designed as a `PCIe x1` class board unless later design pressure clearly justifies a different choice.

Rev A expectations:

- correct edge connector geometry
- slot power usage planned intentionally
- PCIe-related clocks, reset, grounding, and routing treated seriously
- the board should be architected so later host-side software work is plausible

Rev A does not require:

- complete host enumeration
- finished software stack
- proof of end-to-end PCIe functionality

## Slot Power Baseline

Rev A is expected to draw power from the PCIe slot.

Available slot rails to plan around:

- `+12 V`
- `+3.3 V`
- `+3.3 Vaux`

Recommended Rev A power assumptions:

- conservative slot-only budget: `<= 10 W`
- preferred normal operating target: `<= 8 W`
- use `+12 V` as the main conversion input for onboard rails
- reserve `+3.3 Vaux` for standby or management behavior, not as a primary high-load rail
- use `4 x Silergy SY8003ADFC` `QFN` buck converters as the current baseline converter choice

## Zynq Baseline

The `Zynq-7020` is the architectural anchor for Rev A.

Expected responsibilities:

- boot from `QSPI flash`
- use `DDR3L` as main memory
- use `eMMC` as on-board storage
- expose bring-up through `JTAG` and `UART`
- host the control path for FRA stimulus, acquisition, and result handling

## Memory And Storage Baseline

### DDR3L

- selected parts: `2 x Micron MT41K256M16TW-107`
- capacity: `1 GiB` total
- interface width target: `x32` using two `x16` devices
- role: primary volatile system memory
- priority: high

Design expectations:

- keep topology conservative
- follow proven Zynq reference guidance as closely as practical
- avoid introducing unnecessary memory complexity in Rev A

### QSPI Flash

- selected part: `Winbond W25Q128JVEIQ`
- capacity: `16 MB`
- role: primary nonvolatile boot storage
- priority: high

### eMMC

- selected part: `SkyHigh S40FC004C1B2C00000`
- capacity: `4 GB`
- package direction: `0.65 mm` pitch `BGA`
- role: mass storage and later software/platform use
- priority: medium-high

## Debug Baseline

Rev A shall include:

- `FTDI`-based `USB-JTAG`
- `FTDI`-based `USB-UART`
- auxiliary `JTAG` header
- backplane `USB Micro-B` connector
- reset access
- power test points
- status indication such as LEDs

Debug access should be physically accessible during bench work without needing the board fully installed in a chassis.

## Analog Baseline

### Measurement Objective

Athena is not intended to be a high-end measurement instrument in Rev A. The analog path should support useful low-frequency frequency-response analysis with at least `20 kHz` measurable comfortably.

### Converter Resolution

- ADC: `12-bit`
- DAC: `12-bit`

`12-bit` is the Rev A baseline. Dropping to `10-bit` requires an explicit documented tradeoff.

### Converter Throughput Target

Recommended baseline:

- design target: around `250 kSPS`
- acceptable direction: moderate serial converter class, not high-speed parallel converters

This gives healthy margin for comfortable `20 kHz` analysis while keeping the analog and digital integration realistic.

### Interface Strategy

Preferred Rev A strategy:

- simple serial interface
- conservative reference scheme
- simple single-channel path first

Candidate direction:

- ADC similar in class to `ADC121S101`
- DAC similar in class to `DAC60501`

These are direction-setting examples, not frozen part selections.

### Analog Signal Strategy

Rev A should define explicitly:

- input voltage range
- output voltage range
- reference voltage strategy
- single-ended versus differential signaling
- anti-alias filtering
- output reconstruction or smoothing needs

Default recommendation:

- start single-ended
- keep ranges modest and easy to debug
- avoid turning Rev A into a difficult analog front-end project

### Backplane Analog Connectors

Recommended Rev A connector choice:

- `1x SMA` for ADC input
- `1x SMA` for DAC output

Why `SMA`:

- mechanically reasonable on a backplane bracket
- common in lab environments
- better shielding and cable discipline than loose headers
- simpler to place credibly than `BNC` on a compact add-in card

Rev A should not assume a hard `50 ohm` signal environment unless the analog design explicitly chooses that.

## Power Baseline

The power architecture shall be documented before layout is considered mature.

At minimum define:

- slot-derived power assumptions
- expected use of `+12 V`, `+3.3 V`, and `+3.3 Vaux`
- total slot-only power budget
- major rails
- selected converter parts and package assumptions
- Zynq rail sequencing implications
- memory rail needs
- analog rail needs
- debug and peripheral rail needs

## Clocking And Reset

Rev A shall document:

- primary system clock sources
- Zynq-related clocking assumptions
- PCIe-related clock/reset handling assumptions
- reset tree and manual reset availability

## Layout Priorities

Placement and routing should prioritize:

- Zynq escape and support circuitry
- DDR3L routing quality
- PCIe edge geometry and route discipline
- debug accessibility
- clean analog partitioning

## Open Items

The following still require concrete selection in later docs or schematic work:

- exact PCIe implementation strategy
- final DDR3L routing and termination details
- exact ADC part
- exact DAC part
- exact SMA connector part
- analog voltage ranges and references

## Recommended Starting Point

If schematic work begins before every part is frozen, start from this baseline:

- `PCIe x1` mechanical and electrical planning
- `2 x Micron MT41K256M16TW-107` `DDR3L` devices for `1 GiB` total on a `x32` memory bus
- `QSPI` as the primary boot device
- `SkyHigh S40FC004C1B2C00000` `4 GB eMMC` on a conservative bus configuration
- `4 x Silergy SY8003ADFC` `QFN` buck converters for the primary onboard rails
- one `FT2232H` dual-channel device handling `JTAG` and `UART`, plus an auxiliary `JTAG` header
- one single-channel `12-bit SPI ADC` in the low-to-mid hundreds of `kSPS` for response capture
- one single-channel `12-bit` serial DAC for low-frequency FRA stimulus
- shared `2.5 V` analog reference with `0 V` to `2.5 V` single-ended I/O
- edge-mount `SMA` connectors for ADC input and DAC output
This is the recommended low-risk baseline because it preserves the project goals while keeping bring-up, routing, and documentation complexity under control.
