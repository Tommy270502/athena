# Athena Considerations

## Design Philosophy

Athena should be treated as an engineering project, not just a file dump of CAD artifacts. The important question is not only whether the board can be drawn, but whether the reasoning behind it remains clear and defensible.

## Key Considerations

## Similarity Versus Ownership

Staying close to Zettbrett reduces risk and makes the course directly useful. At the same time, Athena should not become an undocumented clone. Whenever a design choice is copied, adapted, or intentionally changed, the rationale should be captured.

## Bring-Up Practicality

Early success depends more on testability than novelty. Exposed debug points, clear net naming, power-domain clarity, and sane connector access matter more than clever layout ideas.

## PCIe Slot Role

The PCIe form factor is not just a packaging choice for Athena. The board is expected to insert into a host motherboard slot and make its FRA-oriented backplane peripherals available to the host computer. That means the mechanical edge, power assumptions, exposed interfaces, and host behavior need to be treated as first-class design concerns from the beginning.

## Hardware-First PCIe Scope

For the course scope, Athena should prioritize being a credible PCIe-capable FRA hardware platform over completing full host software support. The design should leave a clean path for later PCIe implementation work, but the first revision should not depend on finishing endpoint software or host drivers.

## Zynq-7015 Center

Using a Zynq-7015 is a strong fit for the project because it gives Athena a meaningful programmable logic core, an embedded processing system, and a plausible path toward later PCIe host integration work. That also means clocking, power sequencing, configuration, boot mode, and debug access must be designed carefully from the start.

## Memory And Boot Foundation

If Athena includes `2 x Micron MT41K256M16TW-107 DDR3L` devices (`1 GiB` total), `16 MB QSPI flash`, and `4 GB eMMC`, those are not side peripherals. They define bring-up order, boot options, routing complexity, power sequencing pressure, and board-level risk. In practice, this means memory and storage choices should stay conservative and well supported by existing Zynq-7015 reference material wherever possible.

## Debug Access

`USB`, `UART`, and `JTAG` are essential bring-up infrastructure, not optional convenience features. They should be easy to access on the bench and should not be compromised by connector placement or cosmetic layout decisions.

## ADC And DAC Scope

A `12-bit ADC` and `12-bit DAC` are a better fit than `10-bit` parts for this scope because they make the board meaningfully more capable for FRA work without forcing the project into high-end mixed-signal territory. The goal should be modest, testable conversion paths rather than an ambitious mixed-signal instrument.

For the backplane analog I/O, `SMA` is the recommended default because it is compact, shielded, common in lab setups, and much more credible than loose headers for frequency-response work. `BNC` is workable electrically, but it is less attractive mechanically on a compact PCIe add-in card.

## Recommended Converter Level

For a first revision, the design target should stay at `12-bit` resolution and support low-frequency frequency-response work with at least `20 kHz` measurable comfortably. A simple serial converter pair around the lower-to-middle hundreds of kSPS is sufficient for that goal and keeps the analog side interesting without creating unnecessary pressure on layout, references, and bring-up.

## Host Integration

Any peripheral presented on the backplane side should be defined in terms of how the host sees and uses it later for FRA setup, stimulus control, and measurement readback. If the board depends on bridge logic, protocol conversion, management firmware, or nonstandard assumptions, that should be documented early instead of being left implicit.

## Part Availability

A good design on paper can still fail as a project if key parts are hard to source, obsolete, or available only in packages that are painful to assemble. Favor realistic procurement and assembly decisions.

## Manufacturing Reality

Stackup, trace widths, clearances, vias, connector footprints, and assembly tolerances should be chosen with an actual board house in mind. Avoid decisions that only work under ideal assumptions.

## Documentation Discipline

The CAD files show what was drawn. The Markdown files should explain:

- what the design is trying to achieve
- what assumptions it depends on
- what was borrowed from the reference design
- what still needs validation

## Risks To Watch Early

- drifting too far from the reference before the fundamentals are stable
- underestimating the mechanical and electrical implications of PCIe-slot insertion
- overcommitting to PCIe software scope before the hardware platform is sound
- assuming host visibility of backplane peripherals without a concrete integration path
- making DDR3L routing or boot storage architecture harder than the course scope can absorb
- making the ADC or DAC subsystem more complex than the course budget supports
- selecting parts before confirming sourcing and footprint quality
- under-planning power, reset, programming, or debug access
- treating layout as cosmetic instead of electrical
- losing design intent because decisions were only kept in memory

## Suggested Next Documents

As the project matures, the next useful Markdown documents will likely be:

- `docs/Architecture.md`
- `docs/Decisions.md`
- `docs/Manufacturing.md`
- `docs/Bringup.md`
