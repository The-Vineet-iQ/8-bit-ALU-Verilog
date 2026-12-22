<img width="665" height="224" alt="image" src="https://github.com/user-attachments/assets/90f70c65-079d-48b0-8d90-a953dafb57b2" />## 8-Bit Arithmetic Logic Unit (ALU) in Verilog HDL

An 8-bit Arithmetic Logic Unit (ALU) supporting **15 distinct operations** (arithmetic, bitwise, shift/rotate, logical, relational, and 2's complement negation) along with processor status flags (`Carry`, `Zero`, and `Negative`). Built and verified using a **self-checking testbench** on EDA Playground (Icarus Verilog).

🔗 **Live Simulation:** [Run on EDA Playground](https://www.edaplayground.com/x/TVdn)

---

## Architecture & Ports

![ALU Block Diagram](block_diagram.png)

| Port Name | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `a` | Input | 8-bit `[7:0]` | First input operand |
| `b` | Input | 8-bit `[7:0]` | Second input operand |
| `alu_sel` | Input | 4-bit `[3:0]` | Operation selector (Opcode) |
| `alu_out` | Output | 8-bit `[7:0]` | 8-bit computed result |
| `carry` | Output | 1-bit | Carry-out (Addition) / Borrow (Subtraction) flag |
| `zero` | Output | 1-bit | High (`1`) when `alu_out == 8'b0000_0000` |
| `negative` | Output | 1-bit | High (`1`) when MSB `alu_out[7] == 1` (2's complement sign) |

---

## Opcode Truth Table

| `alu_sel` | Operation | Verilog Expression | Category |
| :---: | :--- | :--- | :--- |
| `4'b0000` | Addition | `{carry, alu_out} = a + b` | Arithmetic |
| `4'b0001` | Subtraction | `{carry, alu_out} = a - b` | Arithmetic |
| `4'b0010` | Bitwise AND | `a & b` | Bitwise |
| `4'b0011` | Bitwise OR | `a \| b` | Bitwise |
| `4'b0100` | Bitwise NOT | `~a` | Bitwise |
| `4'b0101` | Bitwise XOR | `a ^ b` | Bitwise |
| `4'b0110` | Bitwise XNOR | `~(a ^ b)` | Bitwise |
| `4'b0111` | Rotate Right (1-bit) | `{a[0], a[7:1]}` | Shift / Rotate |
| `4'b1000` | Rotate Left (1-bit) | `{a[6:0], a[7]}` | Shift / Rotate |
| `4'b1001` | Logical AND | `a && b` | Logical |
| `4'b1010` | Logical OR | `a \|\| b` | Logical |
| `4'b1011` | Equality Check | `a == b` | Relational |
| `4'b1100` | Greater Than | `a > b` | Relational |
| `4'b1101` | Less Than | `a < b` | Relational |
| `4'b1110` | 2's Complement Negation | `~a + 8'd1` | Arithmetic |

---

## Verification & Simulation Waveforms

The design is verified using a self-checking testbench (`testbench.sv`) that automatically validates all 15 operations against expected values and reports `VERIFICATION COMPLETE: 15 / 15 TESTS PASSED`.

![EPWave Simulation Waveform](waveforms.png)

### How to Run
1. Open the [EDA Playground link](https://www.edaplayground.com/x/TVdn) or copy `design.sv` and `testbench.sv` into a new playground.
2. Select **SystemVerilog/Verilog** as the language and **Icarus Verilog 12.0** as the simulator.
3. Check **Open EPWave after run** and click **Run**.
