# Vortex-RFT
An RTL Fault Injection Framework &amp; ECC Support for Reliability Analysis of GPU Register Files

## Contents

### `sources/` Directory

The modified source files are organized to mirror the Vortex RTL structure:

```
sources/
├── hw/rtl/
│   ├── core/
│   │   ├── VX_issue_slice.sv      # Issue pipeline with FI modifications
│   │   └── VX_opc_unit.sv          # Operand collection unit with FI infrastructure
│   ├── libs/
│   │   ├── VX_ecc_secded_decode.sv # ECC decoding for fault detection
│   │   ├── VX_ecc_secded_encode.sv # ECC encoding for fault protection
│   │   └── VX_rf_dp_ram.sv         # Register file dual-port RAM with FI support
│   └── VX_config.vh                # Configuration header
```

## Installation

The Vortex GPGPU framework has to be already installed. This extension is built upon Vortex 2.3 (https://github.com/vortexgpgpu/vortex/releases/tag/v2.3)

### Quick Install

From the Vortex-RFT directory:

./install_rft_sources.sh /path/to/vortex_home

## Configuration

Before building with RFT, configure fault injection parameters in `VX_config.vh`:

### Key Parameters

- **`FAULT_INJECTION`**: Enable/disable FI framework
- **`ECC_ENABLE`**: Enable/disable ECC protection
- **`SEED_CASE`**: Select seed pattern (0-15)
- **`FI_PHASE_CYCLES`**: Cycles per injection phase (default: 1,000,000)
- **`FI_PHASE_FAULTS`**: Number of faults per phase

### Example

```verilog
// Enable fault injection with ECC
`define FAULT_INJECTION
`define ECC_ENABLE

// Set seed case for reproducibility
`define SEED_CASE 5
```

## Building with RFT

After installing, build Vortex normally:

```bash
cd {/path/to/vortex_build
../configure
make -s
```

The build system will automatically include the RFT-modified modules.

## Running Simulations with FI/ECC

### Example 1: Run with Fault Injection

```bash
cd /path/to/vortex/build

CONFIGS="-DFAULT_INJECTION -DSEED_CASE=0" ./ci/blackbox.sh \
  --clusters=1 \
  --cores=1 \
  --warps=32 \
  --threads=32 \
  --driver=rtlsim \
  --app=vecadd
```

### Example 2: Run with ECC Protection and Fault Injection

```bash
CONFIGS="-DFAULT_INJECTION -DECC_ENABLE -DSEED_CASE=5" ./ci/blackbox.sh \
  --clusters=1 \
  --cores=1 \
  --warps=32 \
  --threads=32 \
  --driver=rtlsim \
  --app=sgemm
```

## Verification

To verify the RFT modifications are in place:

```bash
grep -l "FAULT_INJECTION" /path/to/vortex/hw/rtl/core/*.sv
