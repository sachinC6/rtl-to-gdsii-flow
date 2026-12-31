# RTL-to-GDSII: 4-bit ALU
![RTL-to-GDSII 4-bit ALU](layout/social-preview.png)
A registered 4-bit ALU taken through an open-source ASIC design flow using Verilog, LibreLane, Yosys, OpenROAD and the SKY130 PDK.

## Design

| Signal | Direction | Width | Description |
|---|---|---|---|
| `clk` | input | 1 | Clock |
| `rst_n` | input | 1 | Synchronous reset, active low |
| `a`, `b` | input | 4 | Operands |
| `op` | input | 3 | Operation select |
| `result` | output | 4 | Registered result |
| `carry` | output | 1 | Carry, borrow or shifted-out bit |
| `zero` | output | 1 | High when result is 0 |

| `op` | Operation | `op` | Operation |
|---|---|---|---|
| `000` | A + B | `100` | A XOR B |
| `001` | A - B | `101` | NOT A |
| `010` | A AND B | `110` | A shift left by 1 |
| `011` | A OR B | `111` | A shift right by 1 |

## Flow

```mermaid
flowchart LR
    A[RTL] --> B[Simulation] --> C[Synthesis] --> D[Floorplan] --> E[Placement] --> F[CTS] --> G[Routing] --> H[Timing analysis] --> I[GDSII]
```

## Repository structure

| Path | Contents |
|---|---|
| `rtl/` | Verilog source |
| `testbench/` | Self-checking testbench |
| `constraints/` | SDC timing constraints |
| `config.yaml` | LibreLane configuration |
| `synthesis/`, `floorplanning/`, `placement/`, `cts/`, `routing/`, `timing-analysis/` | Script to run the flow up to that stage |
| `simulation/`, `reports/`, `layout/` | Outputs |

## Getting started

Requirements: Icarus Verilog for simulation, LibreLane (Nix or Docker) for the physical flow.

```bash
git clone https://github.com/sachinC6/rtl-to-gdsii-flow.git
cd rtl-to-gdsii-flow

# Simulate
iverilog -g2012 -o simulation/alu.out rtl/alu_4bit.v testbench/tb_alu_4bit.v
vvp simulation/alu.out

# Run up to synthesis
bash synthesis/run.sh

# Run the full flow
librelane config.yaml
```

## Targets

| Parameter | Value |
|---|---|
| Clock period | 10 ns (100 MHz) |
| Die area | 70 × 70 µm |
| Placement density | 50% |

## Status

- [x] RTL design
- [x] RTL simulation (reset and 2048 input vectors)
- [ ] Synthesis with SKY130
- [ ] Place and route
- [ ] Timing signoff
- [ ] GDSII, reports and layout images

## Author

Sachin Chandra ([@sachinC6](https://github.com/sachinC6))
