# Athena Requirements

## Purpose

Athena is a PCIe Zynq instrumentation platform for frequency response analysis created as a practical implementation vehicle for Philip Salmony's Advanced Digital Hardware Design course.

## Functional Requirements

1. Athena shall be designed as a usable PCIe Zynq instrumentation platform for frequency response analysis, not only as a course exercise.
2. Athena shall be implemented in KiCad and kept under version control in this repository.
3. Athena shall follow the major architectural patterns needed to stay comparable to Zettbrett.
4. Athena shall be mechanically compatible with insertion into a motherboard PCIe slot.
5. Athena shall provide the hardware capability for later PCIe host integration, even if full software enablement is deferred.
6. Athena shall use a `Zynq-7020` as the central programmable device unless a documented decision changes that baseline.
7. Athena shall include at least one `12-bit ADC` measurement input and one `12-bit DAC` stimulus output interfaced to the Zynq.
8. Athena shall target converter performance that supports low-frequency Bode or frequency-response measurements with at least `20 kHz` measurable comfortably.
9. Athena shall include `2 x Micron MT41K256M16TW-107` `DDR3L` devices, providing `1 GiB` total memory suitable for the Zynq-7020 platform architecture.
10. Athena shall include `Winbond W25Q128JVEIQ` `16 MB QSPI flash` for nonvolatile boot or configuration storage.
11. Athena shall include `SkyHigh S40FC004C1B2C00000` `4 GB eMMC` storage on board.
12. Athena shall provide debug and bring-up access through an `FT2232H`-based `USB-UART` and `USB-JTAG` path presented on the backplane through a `USB Micro-B` connector, plus an auxiliary `JTAG` header.
13. Athena shall expose its backplane-side FRA control, measurement, and debug peripherals to a host computer through the slot-connected hardware architecture.
14. Athena shall draw operating power from the PCIe slot and document the use of `+12 V`, `+3.3 V`, and `+3.3 Vaux` rails.
15. Athena shall target a conservative slot-only power budget of `<= 10 W`, with a preferred typical operating target of `<= 8 W`.
16. Athena shall expose the primary ADC and DAC analog I/O on backplane `SMA` connectors unless a documented decision changes that baseline.
17. Athena shall include a complete schematic and PCB layout.
18. Athena shall define all major subsystems explicitly before fabrication:
   - power
   - PCIe edge connection and host-facing interface behavior
   - Zynq-7020 processing and programmable logic usage
   - clocking and reset strategy
   - DDR3L memory interface
   - QSPI flash
   - eMMC storage
   - FTDI-based USB-UART and USB-JTAG debug access
   - ADC and DAC interfacing
   - backplane analog connector strategy
   - backplane peripherals presented to the host
19. Athena shall record major design decisions in Markdown so the reasoning survives beyond the CAD files.

## Documentation Requirements

1. The repository shall contain a clear project description at the root.
2. The repository shall maintain separate documents for:
   - requirements
   - constraints
   - considerations and tradeoffs
3. Any intentional deviation from the Zettbrett reference direction shall be documented.
4. Manufacturing assumptions shall be written down before ordering boards.
5. The intended host-visible peripherals and their expected behavior shall be documented before implementation is treated as complete.
6. The boot and debug strategy for `DDR3L`, `QSPI flash`, `eMMC`, `USB`, `UART`, and `JTAG` shall be documented before schematic completion is treated as complete.
7. The slot-power budget and intended use of `+12 V`, `+3.3 V`, and `+3.3 Vaux` shall be documented before schematic completion is treated as complete.
8. The chosen ADC and DAC parts, interfaces, reference strategy, target sample rates supporting comfortable `20 kHz` measurement, and backplane connector choice shall be documented before schematic completion is treated as complete.
9. Any deferral between hardware readiness and software enablement shall be documented explicitly.

## Quality Requirements

1. The design should be reviewable at each milestone:
   - concept
   - schematic completeness
   - layout readiness
   - fabrication readiness
2. Athena should prefer proven, course-aligned design choices unless there is a documented reason to diverge.
3. The project should remain understandable to one future reader: you after time has passed.
4. The host-computer integration path should be explicit enough that insertion into a PCIe slot is a designed feature, not a cosmetic resemblance.
5. The first revision should prioritize a defensible hardware architecture over complete end-to-end software support.

## Milestone Requirements

1. Define FRA-platform goals, Zynq-centered architecture, host-facing peripherals, memory strategy, and subsystem boundaries.
2. Complete the schematic with named interfaces, power domains, PCIe-slot connectivity assumptions, memory devices, debug interfaces, and ADC/DAC integration.
3. Complete PCB placement and routing with the slot-insertion, PCIe-capability, memory, and debug constraints accounted for.
4. Run electrical and layout checks.
5. Prepare manufacturing outputs and assembly assumptions.
