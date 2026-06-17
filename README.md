# Athena

Athena is a PCIe Zynq instrumentation platform for frequency response analysis developed while following Philip Salmony's Advanced Digital Hardware Design course. The board direction is intentionally close to the ideas behind Zettbrett, but this repository defines Athena as its own project with its own requirements, constraints, and design decisions.

## Project Intent

The goal is to use this repository as both:

- the working hardware project for the Athena frequency-response-analysis platform
- the hardware foundation for later PCIe host integration work
- the engineering record for requirements, constraints, tradeoffs, and decisions

## Current Scope

- KiCad hardware work lives in [`hardware/kicad/`](./hardware/kicad/)
- future software work lives in [`software/`](./software/)
- project definition documents live in [`docs/`](./docs/)

## Core Documents

- [`docs/Requirements.md`](./docs/Requirements.md)
- [`docs/Constraints.md`](./docs/Constraints.md)
- [`docs/Considerations.md`](./docs/Considerations.md)
- [`docs/Architecture.md`](./docs/Architecture.md)
- [`docs/Decisions.md`](./docs/Decisions.md)
- [`docs/Bringup.md`](./docs/Bringup.md)
- [`docs/Manufacturing.md`](./docs/Manufacturing.md)
- [`docs/System Architecture.drawio`](./docs/System%20Architecture.drawio)

## Repository Layout

- [`hardware/kicad/projects/`](./hardware/kicad/projects/) for KiCad project directories
- [`hardware/kicad/libraries/`](./hardware/kicad/libraries/) for shared symbols, footprints, and 3D models
- [`hardware/kicad/outputs/`](./hardware/kicad/outputs/) for generated plots, fabrication data, and exports
- [`software/firmware/`](./software/firmware/) for embedded software
- [`software/host/`](./software/host/) for host-side tools, drivers, and applications

## Starting A KiCad Project

From the repository root, run:

```powershell
.\scripts\new-kicad-project.ps1 athena-main
```

That creates a project folder under [`hardware/kicad/projects/`](./hardware/kicad/projects/) and a matching generated-output folder under [`hardware/kicad/outputs/`](./hardware/kicad/outputs/).

Then in KiCad:

1. Open KiCad.
2. Choose `File -> New Project`.
3. Save the project into `hardware/kicad/projects/athena-main/`.
4. Keep generated manufacturing files in `hardware/kicad/outputs/athena-main/`.

## Working Principle

Athena should stay close enough to Zettbrett to benefit from the course material and proven design patterns, while remaining explicit about where it intentionally diverges.

## Current Direction

The first revision is intended to center on a `Zynq-7020`, provide real PCIe-capable hardware provisions, and implement a practical FRA stimulus-and-response platform with at least one `12-bit ADC` input and one `12-bit DAC` output. It includes the core support parts needed for later development: `2 x Micron MT41K256M16TW-107` `DDR3L` devices (`1 GiB` total), `Winbond W25Q128JVEIQ` `16 MB QSPI flash`, `SkyHigh S40FC004C1B2C00000` `4 GB eMMC`, `4x Silergy SY8003ADFC` `QFN` buck converters, and debug connectivity over `USB`, `UART`, and `JTAG` via an `FT2232H` plus an auxiliary `JTAG` header. The board is expected to draw power from the PCIe slot, with a conservative slot-only design target of `<= 10 W`. Full host-side FRA automation and broader PCIe software enablement are later phases.
