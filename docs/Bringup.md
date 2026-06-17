# Athena Bringup

## Purpose

This document defines the intended bring-up order for Athena Rev A so the hardware can be validated incrementally instead of all at once.

## Bring-Up Principles

- validate power before logic
- validate boot before peripherals
- validate debug access before ambitious features
- validate memory and storage before analog FRA experiments and host-facing experiments
- avoid depending on PCIe software completion to prove the board is healthy

## Bring-Up Sequence

### 1. Visual And Passive Checks

- inspect assembly quality
- verify polarity-sensitive parts
- verify connector orientation
- check for shorts on major rails
- check key resistance values and reference networks

### 2. Power-Up Checks

- verify no unexpected current draw
- verify all primary rails
- verify reset behavior
- verify clock presence where applicable

### 3. Debug Access

- verify `FTDI`-based `USB-JTAG` connectivity
- verify `FTDI`-based `USB-UART` console path
- verify backplane `USB Micro-B` debug access
- verify reset control and status LEDs

### 4. Boot Path

- verify `QSPI flash` accessibility
- validate initial boot configuration assumptions
- confirm basic Zynq boot behavior

### 5. Memory Validation

- validate `DDR3L` initialization
- validate stable access to the selected `1 GiB DDR3L` configuration
- validate `eMMC` detection and basic read/write behavior

### 6. Peripheral Validation

- validate ADC communications and response-capture sanity
- validate DAC communications and stimulus-output sanity

### 7. Measurement Validation

- verify the analog path supports a basic FRA stimulus-and-response loop
- confirm `20 kHz` is comfortably measurable in the intended FRA usage model

### 8. PCIe-Oriented Validation

- validate board insertion assumptions
- validate slot-related power and reset assumptions
- validate any early hardware hooks needed for later PCIe work

## Minimum Bring-Up Instrumentation

- bench power supply
- DMM
- oscilloscope
- logic analyzer if available
- host system with compatible `USB` access to the `FTDI` debug path
- UART terminal access

## Early Failure Priorities

If bring-up fails, prioritize investigation in this order:

1. power rails
2. reset and clocks
3. JTAG
4. boot mode and flash access
5. DDR3L
6. eMMC
7. analog peripherals
8. PCIe-related features

## Exit Criteria

Rev A bring-up is considered meaningfully successful when:

- the board powers safely
- the Zynq is reachable through debug
- the boot path is functional
- `DDR3L`, `QSPI flash`, and `eMMC` are operational at a basic level
- ADC and DAC paths show sane behavior in a basic FRA loop
- the board architecture is validated enough to justify later PCIe software work
