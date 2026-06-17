# Athena Rev A Schematics

Hierarchical sheet split derived from:

- `docs/Architecture.md`
- `docs/System Architecture.drawio`

Current debug assumption:

- `FT2232H` provides USB-to-JTAG and USB-to-UART
- auxiliary JTAG header is included for external debug access

Sheet intent:

- `zynq_core.kicad_sch` for Zynq, clocks, reset, and core support
- `memory_storage.kicad_sch` for DDR3L, QSPI flash, and eMMC
- `pcie_edge_power.kicad_sch` for PCIe edge interface, slot rails, and power conversion
- `debug_usb.kicad_sch` for USB Micro-B, FT2232H, UART, JTAG, and auxiliary JTAG header
- `analog_io.kicad_sch` for ADC, DAC, references, and SMA I/O for FRA stimulus and response paths
