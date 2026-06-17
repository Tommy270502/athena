# Athena Manufacturing

## Purpose

This document captures the manufacturing assumptions that should be fixed before fabrication files are generated.

## Board Intent

Athena Rev A is a mixed digital and modest mixed-signal FRA board with:

- `Zynq-7020`
- `2 x Micron MT41K256M16TW-107` `DDR3L` devices (`1 GiB` total)
- `Winbond W25Q128JVEIQ` `16 MB QSPI flash`
- `4 GB eMMC`
- `PCIe` edge connection
- `12-bit ADC`
- `12-bit DAC`
- debug connectivity
- backplane `SMA` analog connectors for FRA stimulus and response I/O

## Default Fabrication Path

Rev A should assume:

- bare PCB fabrication through `JLCPCB`
- PCB assembly through `JLCPCB` where practical
- component sourcing biased toward `LCSC`

This should influence part selection early, not only at release time. A slightly less elegant part that is easy to source from `LCSC` and easy for `JLCPCB` to assemble is usually the better Rev A choice than a cleaner part that creates procurement or assembly friction.

## Assembly Strategy Recommendation

Use a split strategy by default:

- prefer `JLCPCB`-assembled passives, regulators, clocks, level-support parts, `QSPI` flash, and simple analog parts
- prefer `JLCPCB` assembly for any package they routinely support and can source reliably from `LCSC`
- treat `Zynq`, `DDR3L`, `eMMC`, and any awkward fine-pitch or low-availability parts as explicit review items before assuming turnkey assembly
- if a critical part is not a good fit for `JLCPCB` assembly, decide early whether it will be hand-assembled, sourced externally, or replaced with a more assembly-friendly alternative

The goal is to avoid a design that is theoretically sound but awkward to build in the chosen manufacturing flow.

## Connector Assumptions

Rev A shall include a backplane `USB Micro-B` connector used for the `FTDI`-based debug path.

This choice should be validated for:

- mechanical fit on the backplane
- chassis accessibility
- connector robustness
- routing practicality

Rev A shall also include backplane `SMA` connectors for the primary ADC and DAC analog I/O.

These should be validated for:

- bracket spacing
- cable clearance
- grounding around the connector launch
- mechanical retention under bench use

## Pre-Fabrication Checklist

Before ordering boards, confirm:

- stackup assumptions
- controlled-impedance needs
- edge connector requirements
- minimum trace and space rules
- via strategy
- assembly capability for the chosen packages
- stencil and assembly assumptions
- `JLCPCB` support for each high-risk package
- `LCSC` sourcing status for each nontrivial BOM line
- whether each critical IC is `basic`, `extended`, or effectively manual in the intended build flow

## PCB Assumptions To Document

- layer count
- board thickness
- copper weight
- impedance targets if required
- finish suitable for the PCIe edge
- mask and silkscreen limitations near fine-pitch parts

## Assembly Assumptions To Document

- who assembles the board
- which parts are hand-assembled versus factory-assembled
- package-risk parts
- acceptable substitutes
- parts that require special handling or inspection
- which parts are intentionally chosen because they are easy to source from `LCSC`

## High-Risk Manufacturing Areas

- Zynq package escape
- DDR3L routing and length discipline
- PCIe edge geometry
- fine-pitch memory and storage devices
- analog reference and quiet-ground implementation
- any BOM item that is only sporadically available in `LCSC`

## Recommended Part-Selection Bias

For Rev A, prefer:

- parts with stable `LCSC` availability or obvious substitutes
- packages `JLCPCB` handles routinely
- components with proven KiCad footprints or easy-to-verify land patterns
- solutions that reduce the number of hand-placed fine-pitch parts

Avoid by default:

- parts chosen only because they are theoretically ideal
- obscure packages that complicate inspection or rework
- BOM lines with no realistic second source

## Output Package

Before fabrication release, the repo should contain or be able to generate:

- Gerbers
- drill files
- fabrication drawing if needed
- assembly outputs
- BOM
- pick-and-place data if assembly requires it

## Release Rule

Do not treat Athena as fabrication-ready until:

- schematic review is complete
- layout review is complete
- major open decisions are closed or explicitly accepted
- manufacturing assumptions are written down
- bring-up access is preserved
