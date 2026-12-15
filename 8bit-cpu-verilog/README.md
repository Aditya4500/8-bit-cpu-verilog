# every code is run and tested using eda playground and every screenshot of every unit is present in the png folder
# 8-Bit Single-Cycle CPU in Verilog

A minimal 8-bit single-cycle CPU designed and verified in Verilog. It uses an 8-bit instruction format (`[7:4]` opcode, `[3:0]` operand/address) with 16 bytes of instruction ROM and 16 bytes of data RAM.

## Architecture

- **Program Counter (`pc.v`)**: 4-bit counter with synchronous reset, jump, and halt support.
- **Instruction ROM (`rom.v`)**: 16 × 8-bit read-only memory holding the program.
- **Control Unit (`control_unit.v`)**: Decodes the 4-bit opcode and drives ALU, memory, and jump control signals.
- **8-Bit ALU (`alu.v`)**: Supports `ADD`, `SUB`, `AND`, `OR`, and `PASS_B`, with `carry` and `zero` flags.
- **Accumulator (`accumulator.v`)**: 8-bit working register.
- **Data RAM (`ram.v`)**: 16 × 8-bit read/write memory.
- **Top-Level CPU (`cpu.v`)**: Integrates all modules with an 8-bit `out_port` and `halted` status output.

## Instruction Set Architecture (ISA)

| Opcode | Mnemonic | Description |
| :--- | :--- | :--- |
| `0x0` | `NOP` | No operation |
| `0x1` | `LDA addr` | Load `RAM[addr]` into Accumulator |
| `0x2` | `ADD addr` | `ACC = ACC + RAM[addr]` |
| `0x3` | `SUB addr` | `ACC = ACC - RAM[addr]` |
| `0x4` | `STA addr` | Store Accumulator into `RAM[addr]` |
| `0x5` | `LDI imm` | Load 4-bit immediate into Accumulator |
| `0x6` | `JMP addr` | Unconditional jump to `addr` |
| `0x7` | `JZ addr` | Jump to `addr` if `ACC == 0` |
| `0x8` | `OUT` | Latch Accumulator to `out_port` |
| `0xF` | `HLT` | Halt Program Counter |

## Demo Program (`rom.v`)

The preloaded ROM program computes `1 + 2 + 3 + 4 + 5 = 15` using a loop and conditional jump (`JZ`), outputs `15` on `out_port`, and halts.

## How to Simulate

Using Icarus Verilog:

```bash
iverilog -Wall -g2012 -o cpu_sim src/*.v tb/cpu_tb.v
vvp cpu_sim
```

Expected output:

```text
PASS: CPU halted in 50 cycles, out_port = 15
```

View waveforms in GTKWave:

```bash
gtkwave dump.vcd
```

## Project Structure

```text
8bit-cpu-verilog/
├── src/
│   ├── alu.v
│   ├── pc.v
│   ├── rom.v
│   ├── ram.v
│   ├── accumulator.v
│   ├── control_unit.v
│   └── cpu.v
├── tb/
│   └── cpu_tb.v
├── docs/
│   ├── block_diagram.png
│   └── waveform.png
└── README.md
```
