# FPGA Full Adder (Verilog HDL — Renesas ForgeFPGA)

A clean, hardware-verified **1-Bit Full Adder** implemented in **Verilog HDL** using the **Renesas ForgeFPGA (Go Configure Software Hub)** toolchain. This project demonstrates fundamental combinational digital logic design—computing the `SUM` and `CARRY` outputs from three 1-bit inputs (`a`, `b`, and `cin`)—synthesized down to just **2 LUTs** on the FPGA fabric.

> **Live Interactive Website & Video Walkthrough**
> - **Interactive Simulator & 3D Workbench:** [https://rick97306.github.io/fpga-full-adder-verilog/](https://rick97306.github.io/fpga-full-adder-verilog/)
> - **Detailed Video Explanation & Coding:** [Watch on YouTube](https://www.youtube.com/watch?v=NtOwECwP9TY)

[![Watch the Video](https://img.shields.io/badge/YouTube-Watch%20Tutorial-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=NtOwECwP9TY)
[![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-Interactive%20Demo-222222?style=for-the-badge&logo=github&logoColor=white)](https://rick97306.github.io/fpga-full-adder-verilog/)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](./LICENSE)

![Vicharak Shrike Lite FPGA Board 3D Render](./shrike-lite-3d.png)

---

## Table of Contents

- [Overview & Working Principle](#overview--working-principle)
- [Truth Table & Boolean Equations](#truth-table--boolean-equations)
- [Verilog HDL Source Code](#verilog-hdl-source-code)
- [FPGA Resource Utilization](#fpga-resource-utilization)
- [Project Structure](#project-structure)
- [How to Run & Deploy on GitHub Pages](#how-to-run--deploy-on-github-pages)
- [License](#license)

---

## Overview & Working Principle

A **Full Adder** is a combinational logic circuit that adds three 1-bit binary numbers:
- **`a`**: First operand bit
- **`b`**: Second operand bit
- **`cin`**: Carry-in bit from a previous stage

It produces two 1-bit outputs:
- **`SUM`**: The least significant bit of the binary addition ($a + b + c_{in}$)
- **`CARRY`**: The carry-out bit forwarded to the next higher-significance stage

In this ForgeFPGA design, external I/O pad output enables (`SUM_en` and `CARRY_en`) are tied high (`1'b1`) so the physical GPIO pins continuously drive the `SUM` and `CARRY` signals.

### Logic Circuit Diagram

![Full Adder Logic Circuit Diagram](./20240510175543441.png)

---

## Truth Table & Boolean Equations

### Boolean Equations

```text
SUM   = a ^ b ^ cin
CARRY = (a & b) | (b & cin) | (a & cin)
```

### Truth Table

| `a` | `b` | `cin` | `SUM` | `CARRY` | Decimal Sum |
| :-: | :-: | :---: | :---: | :-----: | :---------: |
|  0  |  0  |   0   |   0   |    0    |      0      |
|  0  |  0  |   1   |   1   |    0    |      1      |
|  0  |  1  |   0   |   1   |    0    |      1      |
|  0  |  1  |   1   |   0   |    1    |      2      |
|  1  |  0  |   0   |   1   |    0    |      1      |
|  1  |  0  |   1   |   0   |    1    |      2      |
|  1  |  1  |   0   |   0   |    1    |      2      |
|  1  |  1  |   1   |   1   |    1    |      3      |

---

## Verilog HDL Source Code

Source file: [`ffpga/src/main.v`](ffpga/src/main.v)

```verilog
(* top *) module full_adder(

    (* iopad_external_pin *) input a,
    (* iopad_external_pin *) input b,
    (* iopad_external_pin *) input cin,

    (* iopad_external_pin *) output SUM,
    (* iopad_external_pin *) output SUM_en,

    (* iopad_external_pin *) output CARRY,
    (* iopad_external_pin *) output CARRY_en
);

    // Enable output pins
    assign SUM_en = 1'b1;
    assign CARRY_en = 1'b1;

    // Full adder logic
    assign SUM = a ^ b ^ cin;

    assign CARRY = (a & b) | (b & cin) | (a & cin);

endmodule
```

### Key Verilog & FPGA Concepts Used

| Concept | Visual Guide |
| :--- | :---: |
| **`1'b1` Verilog Literal**<br>1-bit wide, binary base, logic HIGH | ![1'b1 Verilog Literal](./download%20(2).svg) |
| **Output Enable (`OE = 1`)**<br>Enables the tri-state buffer (`SUM_en`, `CARRY_en`) to drive the physical FPGA pin | ![FPGA Output Enable Driver](./download%20(3).svg) |
| **Concurrent Hardware Execution**<br>Every `assign` statement synthesizes into parallel hardware circuits on the FPGA | ![Concurrent FPGA Hardware](./download%20(4).svg) |

---

## FPGA Resource Utilization

Synthesized and placed/routed for **Renesas ForgeFPGA** (`Go Configure Software Hub`):

| Resource | Used | Available | Utilization |
| :--- | :---: | :---: | :---: |
| **CLB LUTs (LUT3 / LUT5)** | 2 | 1,120 | 0.18% |
| **Flip-Flops (FFs)** | 0 | 1,120 | 0.00% |
| **Logic CLBs** | 1 | 140 | 0.71% |
| **GPIOs** | 5 | 19 | 26.32% |
| **4k BRAMs / PLLs / OSCs** | 0 | — | 0.00% |

---

## Project Structure

```text
.
├── FA.ffpga                     # Renesas Go Configure Software Hub project file
├── index.html                   # Interactive GitHub Pages demo & YouTube redirect
├── LICENSE                      # MIT License
├── README.md                    # Project documentation
└── ffpga/
    ├── src/
    │   └── main.v               # Verilog RTL source for full_adder
    └── build/
        ├── bitstream/           # Generated FPGA bitstream files (.bin, .txt)
        ├── design_ports.txt     # Top-level port definitions
        ├── post_synth_report.txt
        └── resource-utilization-report.log
```

---

## How to Run & Deploy on GitHub Pages

1. **Open in ForgeFPGA IDE**: Open `FA.ffpga` using **Renesas Go Configure Software Hub** to inspect pin mappings, simulate, or generate/program the bitstream.
2. **Enable GitHub Pages**:
   - Push this repository to GitHub (keep it **Private** while editing, and switch to **Public** when ready, or use GitHub Pages on a public repo / Pro account).
   - Go to **Settings → Pages**.
   - Under **Build and deployment**, set **Source** to **Deploy from a branch**, select **`main`** and **`/ (root)`**, then click **Save**.
   - Your interactive Full Adder simulator & YouTube tutorial landing page (`index.html`) will be live at `https://rick97306.github.io/fpga-full-adder-verilog/`.

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

*For the full video explanation, circuit walkthrough, and coding session, check out the tutorial on YouTube:*
**https://www.youtube.com/watch?v=NtOwECwP9TY**

