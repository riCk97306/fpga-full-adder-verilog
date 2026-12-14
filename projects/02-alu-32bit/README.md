# Project 02 · 32-Bit FPGA ALU (V1 → V5 Architecture & Optimization)

A complete **32-Bit Arithmetic Logic Unit (ALU)** with hardware $\color{#e11d48}{\textbf{32×32→64-bit Multiplication, 32÷32-bit Restoring Division}}$, full status flags (`Carry`, `Zero`, `Negative`, `Overflow`, `DivZero`), and an **RP2040 SPI Slave** interface—iteratively optimized across **5 architectural revisions (V1–V5)** on the **Vicharak Shrike Lite (Renesas ForgeFPGA SLG47910V)**.

> - **Full Benchmark & Waveform Paper:** [../../PAPER.md](../../PAPER.md)
> - **Interactive 3D Die & ALU Simulator:** [https://rick97306.github.io/fpga-verilog/#project-02](https://rick97306.github.io/fpga-verilog/#project-02)
> - **Back to Repository Home:** [../../README.md](../../README.md)

### Video Walkthrough — Coming Soon

![32-Bit FPGA ALU Video Walkthrough Coming Soon](../../docs/charts/alu32-video-coming-soon.svg)

---

## Architectural Evolution Summary (V1 → V5)

| Revision | Directory | Architecture | CLB LUT5s | Total FFs | Logic CLBs | 4k BRAM | Post-Route $F_{\max}$ |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **V1** | [`v1/`](./v1/src/) | 32-bit Parallel + GPIO Shift I/O | *Baseline* | — | — | 0 | Unconstrained |
| **V2** | [`v2/`](./v2/src/) | 32-bit Parallel + SPI Slave + 25 MHz PLL | 689 (61.52%) | 201 | 130 / 140 (92.86%) | 0 | 28.774 MHz |
| **V3** | [`v3/`](./v3/src/) | 8-bit Byte-Serial Rotating Datapath | 565 (50.45%) | 213 | 94 / 140 (67.14%) | 0 | 32.273 MHz |
| **V4** | [`v4/`](./v4/src/) | 1-bit Bit-Serial Shared Datapath | 509 (45.45%) | 217 | 86 / 140 (61.43%) | 0 | 30.986 MHz |
| **V5** | [`v5/`](./v5/src/) | **1-bit Serial + 4k BRAM Slice + Merged FSM** | **229 (20.45%)** | **51** | **41 / 140 (29.29%)** | **1 (12.5%)** | **32.484 MHz** |

![Resource Utilization Comparison](../../docs/charts/clb_lut_comparison.svg)

![Real VCD Waveforms V1-V5](../../docs/charts/waveforms_v1_v5.svg)

---

## SPI Protocol & Instruction Set (72-Bit Frame)

**Host → FPGA (`SPI_MOSI`, 72 bits):** `[71:64] CMD (8b)` | `[63:32] Operand A (32b)` | `[31:0] Operand B (32b)`  
**FPGA → Host (`SPI_MISO`, 72 bits):** `[71:64] STATUS (8b)` | `[63:32] Result / LO (32b)` | `[31:0] Aux / HI / Rem (32b)`

| `CMD` | Op | Description | `CMD` | Op | Description |
| :---: | :---: | :--- | :---: | :---: | :--- |
| `0x00` | `ADD` | `A + B` | `0x06` | `SHL` | `A << 1` |
| `0x01` | `SUB` | `A - B` | `0x07` | `SHR` | `A >> 1` |
| `0x02` | `AND` | `A & B` | `0x08` | `ADC` | `A + B + Cin` |
| `0x03` | `OR`  | `A \| B` | `0x09` | `DIV` | `A / B` (`Aux = A % B`) |
| `0x04` | `XOR` | `A ^ B` | `0x0A` | `MUL` | `A × B` (`Aux = [63:32]`) |
| `0x05` | `NOT` | `~A` | | | |

---

## Real Hardware Verification (Vicharak Shrike-Lite · `COM4`)

Verified end-to-end on physical **Vicharak Shrike-Lite** hardware (`USB CDC COM4 → RP2040 → 72-bit SPI → ForgeFPGA`) using **FPGA ALU Studio**:

| Operation | `TX` Frame | `RX` Response | USB RTT |
| :--- | :--- | :--- | :---: |
| **`ADD` (`100 + 25`)** | `0x00,100,25` | `OK,0,125,0` | 10.42 ms |
| **`DIV` (`100 ÷ 25`)** | `0x09,100,25` | `OK,0,4,0` | 10.53 ms |
| **`MUL` (`100 × 25`)** | `0x0A,100,25` | `OK,0,2500,0` | 10.11 ms |

![Shrike-Lite Hardware Setup](./hardware/hw_board_setup.jpg)

**Hardware Demo Video:** [`hardware/hw_demo.mp4`](./hardware/hw_demo.mp4)

---

## Running Simulations (Icarus Verilog)

```powershell
# V3 (1,192 automated tests)
iverilog -g2012 -s alu32_v3_tb -o v3.vvp projects/02-alu-32bit/v3/src/alu32_top.v projects/02-alu-32bit/v3/alu32_v3_tb.v
vvp v3.vvp

# V4 (1,200 automated tests)
iverilog -g2012 -s alu32_v4_tb -o v4.vvp projects/02-alu-32bit/v4/src/alu32_top.v projects/02-alu-32bit/v4/alu32_v4_tb.v
vvp v4.vvp
```
