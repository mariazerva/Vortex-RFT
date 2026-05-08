#!/bin/bash
#
# Install Vortex-RFT source files into an existing Vortex framework installation
#
# Usage:
#   ./install_rft_sources.sh /path/to/vortex
#

set -e

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCES_DIR="${SCRIPT_DIR}/sources"

# Verify arguments
if [ -z "$1" ]; then
    echo "Usage: $0 /path/to/vortex"
    echo ""
    echo "Example:"
    echo "  $0 ~/vortex"
    echo "  $0 /opt/vortex"
    exit 1
fi

VORTEX_DIR="$1"

# Verify Vortex installation
if [ ! -d "${VORTEX_DIR}/hw/rtl" ]; then
    echo "Error: Invalid Vortex installation path: ${VORTEX_DIR}"
    echo "Expected to find: ${VORTEX_DIR}/hw/rtl"
    exit 1
fi

if [ ! -d "${SOURCES_DIR}" ]; then
    echo "Error: Sources directory not found: ${SOURCES_DIR}"
    exit 1
fi

echo "Installing Vortex-RFT sources to: ${VORTEX_DIR}"
echo ""

# Copy files
echo "Copying files..."
cp "${SOURCES_DIR}/hw/rtl/core/VX_issue_slice.sv" "${VORTEX_DIR}/hw/rtl/core/" && echo "  ✓ VX_issue_slice.sv"
cp "${SOURCES_DIR}/hw/rtl/core/VX_opc_unit.sv" "${VORTEX_DIR}/hw/rtl/core/" && echo "  ✓ VX_opc_unit.sv"
cp "${SOURCES_DIR}/hw/rtl/libs/VX_ecc_secded_decode.sv" "${VORTEX_DIR}/hw/rtl/libs/" && echo "  ✓ VX_ecc_secded_decode.sv"
cp "${SOURCES_DIR}/hw/rtl/libs/VX_ecc_secded_encode.sv" "${VORTEX_DIR}/hw/rtl/libs/" && echo "  ✓ VX_ecc_secded_encode.sv"
cp "${SOURCES_DIR}/hw/rtl/libs/VX_rf_dp_ram.sv" "${VORTEX_DIR}/hw/rtl/libs/" && echo "  ✓ VX_rf_dp_ram.sv"
cp "${SOURCES_DIR}/hw/rtl/VX_config.vh" "${VORTEX_DIR}/hw/rtl/" && echo "  ✓ VX_config.vh"

echo ""

# Verify installation
echo "Verifying..."
all_ok=true

for file in \
    "hw/rtl/core/VX_issue_slice.sv" \
    "hw/rtl/core/VX_opc_unit.sv" \
    "hw/rtl/libs/VX_ecc_secded_decode.sv" \
    "hw/rtl/libs/VX_ecc_secded_encode.sv" \
    "hw/rtl/libs/VX_rf_dp_ram.sv" \
    "hw/rtl/VX_config.vh"
do
    if [ ! -f "${VORTEX_DIR}/${file}" ]; then
        echo "  ✗ ${file}"
        all_ok=false
    fi
done

if [ "$all_ok" = true ]; then
    echo "✓ Installation successful"
    exit 0
else
    echo "✗ Installation failed"
    exit 1
fi
