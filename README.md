# CALAS

Custom 32-bit RISC-V SoC on a **Xilinx PYNQ-Z2** (Zynq-7000), designed, synthesized, and deployed in programmable logic with a bridge into high-speed system DDR.
Built around [NEORV32](https://github.com/stnolting/neorv32) (RV32IMC), with a custom AXI address-mask path so the softcore can boot and run from board DDR through the Zynq PS HP0 port.

## Demo

[▶ Watch the 30-second demo](media/calas-demo.mp4): NEORV32 bring-up on the PYNQ-Z2, the block diagram, the `axi_address_mask.v` simulation waveform, and the core blinking an LED while running from DDR.

## Architecture

```
NEORV32 (PL)  --AXI-->  axi_address_mask  --AXI-->  SmartConnect  --AXI-->  PS S_AXI_HP0  -->  DDR
                              ^
                     maps 0x9000_0000 window
                     down into physical DDR
```

- **CPU:** NEORV32 Vivado IP, custom boot at `0x90000000`, I-cache enabled, AXI master (XBUS) for external memory
- **Bridge:** `axi_address_mask.v` remaps CPU addresses into the HP0 / DDR map (`addr & 0x1FFF_FFFF`)
- **PS:** Zynq-7000 Processing System with HP0 enabled so PL masters can hit system DDR
- **I/O:** UART0 (PMOD JA), GPIO LED, board reset — see `pins.xdc`
- **Debug:** System ILA on the HP0 AXI link

This is the integration work that makes a fabric RISC-V core use the board’s DDR the same way software expects, instead of living only in on-chip BRAM.

## What’s in the repo

| Path | Role |
|------|------|
| `CALAS_export.tcl` | Vivado script that recreates the project / block design |
| `CALAS_export.srcs/` | HDL, constraints, sim, IP configs |
| `axi_address_mask.v` | Custom AXI address remap (PL → DDR) |
| `design_1_wrapper.bit` + `design_1.hwh` | Prebuilt bitstream + hardware handoff for PYNQ |
| `media/calas-demo.mp4` | 30-second demo video |

**Not** included: NEORV32 itself. Clone upstream and package the Vivado IP (below).

## Requirements

- Vivado **2025.2** (script generated with this version)
- PYNQ-Z2 board
- [NEORV32](https://github.com/stnolting/neorv32) with the packaged Vivado IP under `rtl/system_integration/`

## Setup NEORV32

1. Clone next to this repo (folder name `neorv32-main`):

```bash
git clone https://github.com/stnolting/neorv32.git neorv32-main
```

2. Build/package the Vivado IP per NEORV32’s docs so you have  
   `neorv32-main/rtl/system_integration/neorv32_vivado_ip_work/packaged_ip`.

3. Keep `neorv32-main` beside `CALAS_export.tcl` (that’s the path the script expects).

## Rebuild

In the Vivado Tcl Shell (or `vivado -mode tcl`), from the repo root:

```tcl
cd <path-to-this-repo>
source CALAS_export.tcl
```

For a quick bring-up without rebuilding, load `design_1_wrapper.bit` and `design_1.hwh` on the PYNQ-Z2.
