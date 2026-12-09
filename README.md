# Dual Port RAM using Verilog

## Overview

A 16-word × 8-bit dual-port RAM design written in Verilog HDL and developed in AMD Xilinx Vivado. The design has two independently addressed ports (A and B), with Port A taking priority when both ports attempt to write to the same address in the same cycle.

## Project structure

```text
Dual_Port_RAM/
├── Design/
│   ├── dual_port_ram.v
│   ├── port_a.v
│   ├── port_b.v
│   ├── storage.v
│   ├── decoder.v
│   └── dff.v
├── Testbench/
│   └── tb_dual_port_ram.v
├── Constraints/
├── Waveforms/
├── Architecture/
├── FPGA_Output/
│   └── Reports/
└── README.md
```

## Design details

- Data width: 8 bits
- Address width: 4 bits
- Memory depth: 16 words
- Two read/write ports
- Synchronous write and registered read outputs
- Port A has priority if both ports write to the same address simultaneously

## Architecture diagram

The following is the hand-drawn architecture diagram supplied for this project. It shows Port A, Port B, the shared storage array, and the associated control/data paths. Check signal labels and connections against the RTL before treating the drawing as a formal specification.

![Hand-drawn Dual Port RAM architecture](Architecture/dual_port_ram_architecture_hand_drawn.png)

## Testbench coverage

The supplied testbench exercises:

1. Port A write and read
2. Port B write and read
3. Simultaneous writes to different addresses
4. Same-address simultaneous write with Port A priority
5. Both ports reading the same address
6. Writing all 16 memory locations
7. Reading and checking the memory locations

The supplied Tcl Console screenshot shows PASS messages for the Port A and Port B write/read tests, simultaneous write, Port A priority, simultaneous read, and address checks visible in the screenshot. The screenshot does not visibly show the check for address 14, so this README does not claim that every address check is visible in the evidence.

## Simulation waveforms and console output

The following screenshots were supplied from Vivado.

### Port A and input signals

![Vivado waveform showing Port A and input signals](Waveforms/waveform_port_a_and_inputs.png)

### Port B and output signals

![Vivado waveform showing Port B and output signals](Waveforms/waveform_port_b_and_outputs.png)

### Simulation Tcl Console

![Vivado Tcl Console showing simulation PASS messages](Waveforms/simulation_console_passes.png)

## FPGA implementation evidence

The screenshot below is the implemented device view supplied from Vivado.

![Vivado implemented device view](FPGA_Output/implemented_device_view.png)

Implementation reports are included in `FPGA_Output/Reports/`.

The supplied implementation report indicates that implementation reached the routed-design stage and reports zero routing errors. The timing report states that no user-specified timing constraints were provided. Therefore, timing closure has not been established. Add appropriate clock and I/O timing constraints for the intended board and interface before claiming timing compliance or programming hardware.


## Tools

- Verilog HDL
- AMD Xilinx Vivado (version recorded in the supplied implementation report)


