#!/usr/bin/env bash
set -e

# ==============================
# Miniconda Installer Script
# Author: Vish Kumar
# Purpose: Backup & reuse via GitHub
# ==============================

CONDA_DIR="$HOME/miniconda3"
INSTALLER_DIR="$HOME/.installers"
MINICONDA_VERSION="latest"

echo "🔍 Detecting system architecture..."

ARCH=$(uname -m)

if [[ "$ARCH" == "x86_64" ]]; then
    INSTALLER="Miniconda3-${MINICONDA_VERSION}-Linux-x86_64.sh"
elif [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    INSTALLER="Miniconda3-${MINICONDA_VERSION}-Linux-aarch64.sh"
else
    echo "❌ Unsupported architecture: $ARCH"
    exit 1
fi

INSTALLER_URL="https://repo.anaconda.com/miniconda/$INSTALLER"

echo "📦 Installer selected: $INSTALLER"

mkdir -p "$INSTALLER_DIR"
cd "$INSTALLER_DIR"

# ------------------------------
# Install Miniconda
# ------------------------------
if [[ -d "$CONDA_DIR" ]]; then
    echo "✅ Miniconda already installed at $CONDA_DIR"
else
    echo "⬇️ Downloading Miniconda..."
    wget -q --show-progress "$INSTALLER_URL"

    echo "🚀 Installing Miniconda..."
    bash "$INSTALLER" -b -p "$CONDA_DIR"

    rm -f "$INSTALLER"
fi

# ------------------------------
# Initialize Conda
# ------------------------------
echo "🔧 Initializing conda..."
"$CONDA_DIR/bin/conda" init bash

# Prevent auto-activating base
echo "⚙️ Disabling base auto-activation..."
"$CONDA_DIR/bin/conda" config --set auto_activate_base false

# ------------------------------
# Activate Conda (safe way)
# ------------------------------
echo "⚡ Activating conda in this script..."

# shellcheck disable=SC1091
source "$CONDA_DIR/etc/profile.d/conda.sh"

conda activate base

# ------------------------------
# Update Conda
# ------------------------------
echo "⬆️ Updating conda..."
conda update -n base -y conda

# ------------------------------
# Final status
# ------------------------------
echo ""
echo "✅ Miniconda installation complete!"
echo "📍 Conda location: $CONDA_DIR"
echo "🐍 Active environment: $(conda info --envs | awk '/\*/ {print $1}')"
echo ""
echo "ℹ️ IMPORTANT:"
echo "👉 Restart terminal OR run:"
echo "   source ~/.bashrc"
echo "👉 Then activate conda with:"
echo "   conda activate base"

