# CALAS

FPGA / RISC-V build on a **PYNQ-Z2**, using **NEORV32** in Vivado.

## What’s here

- Vivado project recreate script: `CALAS_export.tcl`
- Project sources under `CALAS_export/` (HDL, constraints, sim, IP `.xci`)
- `.hwh` and `.bit` files for easy running.

**Not** included: neoRV32. Get it from upstream and point the project at it (below).

## Requirements

- Vivado **2025.2** (script generated with this version)
- PYNQ-Z2 (constraints assume this board)
- [NEORV32](https://github.com/stnolting/neorv32) — clone yourself; this design uses the packaged Vivado IP under its `rtl/system_integration/` tree

## Setup NEORV32

1. Clone NEORV32 somewhere convenient, e.g. next to this repo:

```bash
git clone https://github.com/stnolting/neorv32.git neorv32-main
```

2. Build/package the Vivado IP if you haven’t already (follow neoRV32’s Vivado IP docs) so you have a `packaged_ip` (or equivalent) directory containing `neorv32_vivado_ip`.

3. Place the folder `neorv32-main` in the same directory as `CALAS_export.tcl`

## Rebuild

From the repo root in the Vivado Tcl Shell (or `vivado -mode tcl`):

```tcl
cd <path-to-this-repo>
source CALAS_export.tcl
```

If the project folder already exists, rename/remove it first (avoid `create_project -force` if it would wipe sources inside the project tree).

Then run synthesis / implementation as usual. Runs are configured but not launched by the script.

## Layout

```
calas/
├── CALAS_export.srcs/
├── CALAS_export.tcl
├── design_1_wrapper.bit
├── design_1.hwh
└──
```
