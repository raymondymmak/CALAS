# calas

FPGA / RISC-V build on a **PYNQ-Z2**, using **neoRV32** in Vivado.

Not a polished product demo — a project I can reopen, rebuild, and keep changing. Still figuring how close I want to live to the metal; this is that side of the stack.

## What’s here

- Vivado project recreate script: `CALAS_3-3-5.tcl`
- Project sources under `CALAS_3-3-5/` (HDL, constraints, sim, IP `.xci`)

**Not** included: neoRV32. Get it from upstream and point the project at it (below).

## Requirements

- Vivado **2025.2** (script generated with this version)
- PYNQ-Z2 (constraints assume this board)
- [neoRV32](https://github.com/stnolting/neorv32) — clone yourself; this design uses the packaged Vivado IP under its `rtl/system_integration/` tree

## Setup neoRV32

1. Clone neoRV32 somewhere convenient, e.g. next to this repo:

```bash
git clone https://github.com/stnolting/neorv32.git neorv32-main
```

2. Build/package the Vivado IP if you haven’t already (follow neoRV32’s Vivado IP docs) so you have a `packaged_ip` (or equivalent) directory containing `neorv32_vivado_ip`.

3. In `CALAS_3-3-5.tcl`, set `ip_repo_paths` / `checkRequiredFiles` to that folder (relative to `origin_dir` or an absolute path on your machine). Default export often pointed at a local AppData path — replace it before sourcing.

## Rebuild

From the repo root in the Vivado Tcl Shell (or `vivado -mode tcl`):

```tcl
cd <path-to-this-repo>
source CALAS_3-3-5.tcl
```

If the project folder already exists, rename/remove it first (avoid `create_project -force` if it would wipe sources inside the project tree).

Then run synthesis / implementation as usual. Runs are configured but not launched by the script.

## Layout

```
calas/
├── CALAS_3-3-5.tcl
└── CALAS_3-3-5/
```

```
# sibling (your machine / not in this repo)
neorv32-main/   # or whatever you named the clone
```

## Notes

- Don’t commit Vivado junk: `.runs/`, `.cache/`, `.Xil/`, logs.
- Don’t vendor neoRV32 here — pin a commit in the README if a specific revision matters once you know it.

## Status

Works: project recreates when neoRV32’s packaged IP is on the `ip_repo_paths`. Milestone names like `3-3-5` are local checkpoints, not API promises.
