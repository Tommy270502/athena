# Athena Constraints

## Reference Constraint

Athena is intentionally constrained to remain very similar to Philip Salmony's Zettbrett so the course material remains directly applicable.

## Project Constraints

1. Athena should not introduce major architectural departures early in the project.
2. Changes that complicate learning, review, or bring-up should be treated as suspect by default.
3. The project should stay manageable for a single builder working through the course.
4. Documentation should stay in Markdown unless another format is clearly justified.
5. The first revision should emphasize hardware capability and design readiness rather than full host software completion.

## Technical Constraints

1. The design must remain implementable in KiCad.
2. The PCB form factor, edge geometry, and connector strategy must support insertion into a motherboard PCIe slot.
3. The PCIe interface shall be treated as a real hardware capability with credible electrical and layout provisions, not as a decorative connector choice.
4. Host-visible FRA peripherals exposed on the backplane side must be planned around realistic future host integration behavior, not only internal board convenience.
5. The design shall center on a `Zynq-7020`, unless a later design decision explicitly changes that choice.
6. The `DDR3L` interface shall assume `2 x Micron MT41K256M16TW-107` devices with `1 GiB` total capacity and must stay within a routing and validation complexity that is realistic for the course scope.
7. The nonvolatile storage baseline shall assume `16 MB QSPI flash` and `4 GB eMMC`.
8. `QSPI flash`, `eMMC`, and debug connectivity should be selected and wired in a way that supports reliable bring-up before higher-level feature work.
9. The ADC and DAC selections should be simple enough to integrate and validate within the course scope while still supporting a credible FRA loop.
10. A `12-bit` converter path is preferred over `10-bit` unless a later tradeoff analysis shows clear scope or routing benefit.
11. Converter interfaces should favor simple serial connectivity and moderate sample rates over aggressive analog performance targets, while still supporting comfortable measurement to at least `20 kHz`.
12. Component choices should prefer parts with:
   - available documentation
   - reasonable sourcing
   - package footprints you can realistically assemble or debug
13. The board should be designed around a conservative slot-only PCIe power budget of `<= 10 W`, with `<= 8 W` preferred for normal operation margin.
14. The primary slot rails should be treated as `+12 V`, `+3.3 V`, and `+3.3 Vaux`, with `+12 V` used as the main power-conversion input unless a documented reason changes that plan.
15. Backplane ADC and DAC connections should favor shielded lab-friendly connectors, with `SMA` preferred over loose headers for Rev A FRA use.
16. Power, signal integrity, clocking, memory-interface, and slot-interface decisions must be conservative unless validated.
17. Debug access must not be sacrificed for aesthetics.
18. Fabrication assumptions must match what a realistic PCB manufacturer and assembler can support.

## Scope Constraints

1. Athena is a hardware-first project, not a firmware platform rewrite.
2. Native PCIe software enablement, drivers, or full host enumeration support are not required to declare the first hardware revision successful.
3. Extra features should not be added until the core platform architecture is coherent.
4. Aesthetic experimentation must not compromise manufacturability or bring-up.
5. The repository should avoid broad process overhead that does not improve execution.
6. If a feature conflicts with safe PCIe-slot insertion or host accessibility of the backplane peripherals, the feature loses.
7. If a feature compromises memory bring-up, boot reliability, or debug access, the feature loses.

## Similarity Boundary

Athena may differ in naming, documentation style, and selected implementation details, but it should preserve the educational value of tracking closely with the Zettbrett design path.
