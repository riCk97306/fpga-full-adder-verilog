# FPGA Verilog HDL Projects — Vicharak Shrike Lite (Renesas ForgeFPGA)

A collection of hardware-verified **Verilog HDL** digital design projects built and synthesized on the **Vicharak Shrike Lite** (RP2040 + Renesas ForgeFPGA `SLG47910V`, 1,120 LUT5s / 140 CLBs / 8× 4k BRAMs).

> **Interactive 3D Workbench & Benchmark Explorer:** [https://rick97306.github.io/fpga-verilog/](https://rick97306.github.io/fpga-verilog/)  
> **Technical Benchmark & Waveform Paper:** [PAPER.md](./PAPER.md)

[![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-3D%20Workbench-222222?style=for-the-badge&logo=github&logoColor=white)](https://rick97306.github.io/fpga-verilog/)
[![Technical Paper](https://img.shields.io/badge/Technical%20Paper-Benchmarks%20%26%20Waveforms-e9b47c?style=for-the-badge)](./PAPER.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](./LICENSE)

![Vicharak Shrike Lite FPGA Board 3D Render](./shrike-lite-3d.png)

---

## Projects Index

| # | Project | Architecture | LUT5s | CLBs (of 140) | FFs | BRAM | $F_{\max}$ | Details & Video |
| :-: | :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **01** | [**1-Bit Full Adder**](./projects/01-full-adder/README.md) | Combinational Logic (`SUM`, `CARRY`) | 2 (0.18%) | 1 (0.71%) | 0 | 0 | — | [Full Docs](./projects/01-full-adder/README.md) · [YouTube](https://www.youtube.com/watch?v=NtOwECwP9TY) |
| **02** | [**32-Bit ALU (V1–V5)**](./projects/02-alu-32bit/README.md) | 11-Op ALU + MUL/DIV + SPI + **4k BRAM Slice (V5)** | **229 (20.45%)** *(down from 689)* | **41 (29.29%)** *(down from 130)* | **51** *(down from 201)* | **1** | **32.484 MHz** | [Full Docs](./projects/02-alu-32bit/README.md) · [Paper](./PAPER.md) · *Video Coming Soon* |

---

## Graphical Benchmark Overview (All Projects & Revisions)

![FPGA Resource Utilization Chart](./docs/charts/clb_lut_comparison.svg)

![Post-Route Timing and Fmax Chart](./docs/charts/timing_fmax_comparison.svg)

![Cycle Latency Comparison Chart](./docs/charts/cycle_latency_comparison.svg)

---

## Project 01 · 1-Bit Full Adder (Quick Summary)

- **Detailed Documentation:** [`projects/01-full-adder/README.md`](./projects/01-full-adder/README.md)
- **RTL Source:** [`projects/01-full-adder/src/main.v`](./projects/01-full-adder/src/main.v)
- **Video Tutorial:** [Watch on YouTube](https://www.youtube.com/watch?v=NtOwECwP9TY)
- **Highlights:** Synthesizes `SUM = a ^ b ^ cin` and `CARRY = (a & b) | (b & cin) | (a & cin)` into **2 LUT5s / 1 CLB** with zero Flip-Flops.

---

## Project 02 · 32-Bit FPGA ALU V1–V5 (Quick Summary)

- **Detailed Documentation:** [`projects/02-alu-32bit/README.md`](./projects/02-alu-32bit/README.md) · **Standalone Repo:** [`riCk97306/shrike-lite-alu32-bram`](https://github.com/riCk97306/shrike-lite-alu32-bram)
- **Full Technical Paper & VCD Waveforms:** [`PAPER.md`](./PAPER.md)
- **Video Walkthrough:**

![32-Bit FPGA ALU Video Walkthrough Coming Soon](./docs/charts/alu32-video-coming-soon.svg)

- **Highlights:**
  - **V1 → V2:** Upgraded from GPIO bit-banging to an RP2040 **SPI Slave + 25 MHz PLL** (`130 CLBs`, `28.774 MHz`).
  - **V2 → V3:** Introduced an **8-bit rotating byte-serial datapath** (`94 CLBs`, `32.273 MHz`).
  - **V3 → V4:** Shrunk to a **1-bit bit-serial shared datapath** (`86 CLBs`, `30.986 MHz`).
  - **V4 → V5:** Moved all 32-bit operand/result storage into **1× 4k BRAM (`BRAM0`)** and merged SPI + ALU into a single FSM—slashing fabric usage to **41 CLBs (29.29%)**, **229 LUT5s**, **51 FFs**, and **32.484 MHz $F_{\max}$**.

---

## Repository Structure

```text
.
├── README.md                          # Common repository index (both projects)
├── PAPER.md                           # Full benchmark & architectural evolution paper
├── index.html                         # GitHub Pages interactive 3D Workbench
├── docs/charts/                       # Generated SVG benchmark & VCD waveform charts
└── projects/
    ├── 01-full-adder/                 # Project 01: 1-Bit Full Adder
    │   ├── README.md
    │   ├── FA.ffpga
    │   ├── src/main.v
    │   └── reports/
    └── 02-alu-32bit/                  # Project 02: 32-Bit ALU (V1–V5)
        ├── README.md
        ├── ALU32.ffpga
        ├── v1/ ... v5/                # RTL sources, testbenches, ForgeFPGA PNR reports
        └── host/                      # RP2040 & Python Studio GUI scripts
```

---

## License

Licensed under the **MIT License** — see [LICENSE](./LICENSE).
