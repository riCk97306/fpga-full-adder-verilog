# Project 01 · 1-Bit Full Adder (Verilog HDL — Renesas ForgeFPGA)

A hardware-verified **1-Bit Full Adder** implemented in **Verilog HDL** for the **Vicharak Shrike Lite** (Renesas ForgeFPGA SLG47910V), synthesized down to **2 LUTs** and **1 CLB** (`0.71%` of the fabric).

> - **Live Interactive 3D Workbench:** [https://rick97306.github.io/fpga-verilog/#project-01](https://rick97306.github.io/fpga-verilog/#project-01)
> - **Video Tutorial & Coding:** [Watch on YouTube](https://www.youtube.com/watch?v=NtOwECwP9TY)
> - **Back to Repository Home:** [../../README.md](../../README.md)

[![Watch the Video](https://img.shields.io/badge/YouTube-Watch%20Tutorial-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/watch?v=NtOwECwP9TY)

---

## Boolean Equations & Truth Table

```text
SUM   = a ^ b ^ cin
CARRY = (a & b) | (b & cin) | (a & cin)
```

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

## Verilog RTL Source

Source: [`src/main.v`](./src/main.v)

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
    assign SUM_en   = 1'b1;
    assign CARRY_en = 1'b1;
    assign SUM      = a ^ b ^ cin;
    assign CARRY    = (a & b) | (b & cin) | (a & cin);
endmodule
```

---

## Post-Route FPGA Resource Utilization

Source: [`reports/resource-utilization-report.log`](./reports/resource-utilization-report.log)

| Resource | Used | Available | Utilization |
| :--- | :---: | :---: | :---: |
| **CLB LUT5s** | 2 | 1,120 | 0.18% |
| **Flip-Flops (FFs)** | 0 | 1,120 | 0.00% |
| **Logic CLBs** | 1 | 140 | 0.71% |
| **GPIOs** | 5 | 19 | 26.32% |
| **4k BRAMs / PLLs** | 0 / 0 | 8 / 1 | 0.00% |
