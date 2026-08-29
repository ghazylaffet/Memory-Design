# VHDL Two-Word Memory Design

A VHDL implementation of a simple memory containing **two words**, with each word encoded on **two bits**.

## Project Overview

The memory system uses:

- `H` – clock signal
- `A` – memory word selection
- `LE` – read/write operation selection
- `D` – input data to be written
- `S` – output data read from the memory

The design is divided into two main levels:

1. **Elementary memory cell**
2. **Structural memory architecture**

A VHDL testbench is also provided to simulate the complete memory.

## Architecture

```text
                 ┌─────────────────────────┐
                 │      Memory (2 x 2)     │
                 │                         │
        A ──────►│  Word 0 / Word 1       │
        LE ─────►│  Read / Write control  │
        D ──────►│                         │
        H ──────►│                         │
                 │              S ────────►│
                 └─────────────────────────┘
```

## 1. Elementary Memory Cell

File:

```text
src/elementaire.vhd
```

The elementary cell contains an internal signal `Q` used to store one bit.

The finite state machine contains three states:

- `idle`
- `Reading`
- `Writing`

The cell has the following signals:

| Signal | Direction | Description |
|---|---|---|
| `clk` | Input | Clock |
| `E` | Input | Cell enable |
| `RW` | Input | Read/write operation |
| `Din` | Input | Input data bit |
| `Dout` | Output | Output data bit |

The enable signal `E` is asynchronous with respect to the clock.

## 2. Structural Memory

File:

```text
src/memoire.vhd
```

The complete memory is built from elementary memory cells.

Two internal 2-bit signals are used:

```text
Sint0
Sint1
```

Each word contains two elementary cells, giving a total of four elementary cells.

The address signal selects one of the two words.

## 3. Testbench

File:

```text
testbench/memoire_tb.vhd
```

The testbench generates:

- Clock period: `10 ns`
- Initial address: `"10"`
- Initial data: `"01"`
- Read/write control changes during simulation

The main signals to observe are:

```text
H
LE
A
D
S
```

## Project Structure

```text
VHDL-Memory-Design/
│
├── src/
│   ├── elementaire.vhd
│   └── memoire.vhd
│
├── testbench/
│   └── memoire_tb.vhd
│
├── simulation/
│
├── README.md
└── .gitignore
```

## Tools

The project can be simulated with a VHDL-compatible simulator such as:

- ModelSim / Questa
- Vivado
- GHDL

## Learning Objectives

This project demonstrates:

- VHDL entity and architecture design
- Finite State Machines
- Memory cell modeling
- Synchronous clocked processes
- Asynchronous enable handling
- Structural VHDL
- Component instantiation
- `generate` statements
- VHDL testbench development
- Digital system simulation