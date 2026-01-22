# Ripple Carry Adder

This repository contains implementation of Ripple Carry Adder, including both a purely combinational version and a pipelined version.

## Overview

The project provides arithmetic modules for addition and subtraction operations, capable of handling parameterized bit widths (defined in `rca_pkg`).

### Modules

1.  **`rca_comb`**: A standard combinational Ripple Carry Adder.
    *   Constructed using a chain of Full Adders (`fa_comb`).
    *   Supports 2's complement subtraction via `sel_i`.
    *   Outputs `result_o`, `carry_o`, and `overflow_o`.

2.  **`rca_pipe`**: A Pipelined Ripple Carry Adder.
    *   Divides the addition process into multiple stages (default: 8 stages) to improve timing/frequency.
    *   Uses 16-bit RCA blocks (`rca_16bit`) per stage.
    *   Registers intermediate sums and carries between stages.

3.  **Basic Building Blocks**:
    *   `fa_comb.sv`: 1-bit Full Adder.
    *   `half_adder.sv`: 1-bit Half Adder.
    *   `rca_16bit.sv`: 16-bit chunk adder used in the pipelined design.

## Interface

| Port Name | Direction | Description |
|-----------|-----------|-------------|
| `clk_i` | Input | System Clock (only for `rca_pipe`) |
| `rst_ni` | Input | Active-low Reset (only for `rca_pipe`) |
| `src1_i` | Input | Operand A |
| `src2_i` | Input | Operand B |
| `sel_i` | Input | Operation Select (0 = Add, 1 = Subtract) |
| `result_o` | Output | Result of operation |
| `carry_o` | Output | Carry out bit |
| `overflow_o`| Output | Signed Overflow flag |

## Directory Structure
-   `rtl/`: Contains the synthesizer source code.
-   `tb/`: Contains testbenches (e.g., `tb_rca_pipe.sv`).

## Usage
The designs rely on `rca_pkg` for width definitions. Ensure this package is compiled before the modules.
