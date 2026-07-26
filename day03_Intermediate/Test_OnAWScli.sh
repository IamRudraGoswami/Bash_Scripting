#!/bin/bash

# ==========================================
# AWS CLI v2 Installation Script
# Author : Rudra
# Version: 2.0
# ==========================================

set -Eeuo pipefail

#------------- Variables ------------------#

AWS_URL="https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"
ZIP_FILE="awscliv2.zip"
EXTRACT_DIR="aws"
LOG_FILE="/tmp/awscli_install.log"

#------------- Functions ------------------#

log() {
    echo "$(date '+%F %T') : $1" | tee -a "$LOG_FILE"
}

error_exit() {
    log "[ERROR] $1"
    exit 1
}

cleanup() {
    log "Cleaning temporary files..."
    rm -rf "$ZIP_FILE" "$EXTRACT_DIR"
}

trap cleanup EXIT

trap 'error_exit "Script failed at line $LINENO."' ERR

#------------- Start ----------------------#

log "======================================"
log " AWS CLI Installation Started"
log "======================================"

# Root Check
if [[ $EUID -ne 0 ]]; then
    error_exit "Please run the script with sudo or as root."
fi

# Detect Package Manager
if command -v apt >/dev/null 2>&1; then
    PKG_MANAGER="apt"

elif command -v dnf >/dev/null 2>&1; then
    PKG_MANAGER="dnf"

elif command -v yum >/dev/null 2>&1; then
    PKG_MANAGER="yum"

else
    error_exit "Unsupported Linux distribution."
fi

log "Package Manager : $PKG_MANAGER"

# Update Package Repository
log "Updating package repository..."

case $PKG_MANAGER in
    apt)
        apt update -y
        apt install -y curl unzip
        ;;
    dnf)
        dnf install -y curl unzip
        ;;
    yum)
        yum install -y curl unzip
        ;;
esac

# Verify Dependencies

for cmd in curl unzip; do
    command -v "$cmd" >/dev/null 2>&1 || \
    error_exit "$cmd installation failed."
done

# Internet Connectivity Check

log "Checking internet connection..."

if ! ping -c 2 8.8.8.8 >/dev/null 2>&1; then
    error_exit "No Internet Connection."
fi

# AWS Server Reachability

log "Checking AWS server..."

curl --silent --head https://awscli.amazonaws.com >/dev/null \
|| error_exit "AWS download server unreachable."

# Download

log "Downloading AWS CLI..."

curl --fail \
     --location \
     --retry 3 \
     --retry-delay 5 \
     -o "$ZIP_FILE" \
     "$AWS_URL"

# Verify Download

[[ -f "$ZIP_FILE" ]] || error_exit "Download failed."

[[ -s "$ZIP_FILE" ]] || error_exit "Downloaded file is empty."

# Extract

log "Extracting package..."

unzip -oq "$ZIP_FILE"

[[ -d "$EXTRACT_DIR" ]] || error_exit "Extraction failed."

# Install or Update

if command -v aws >/dev/null 2>&1; then

    log "Existing AWS CLI found."
    log "Updating..."

    "./$EXTRACT_DIR/install" --update

else

    log "Installing AWS CLI..."

    "./$EXTRACT_DIR/install"

fi

# Verify Installation

if command -v aws >/dev/null 2>&1; then

    VERSION=$(aws --version)

    log "Installation Successful."
    log "$VERSION"

else

    error_exit "AWS CLI installation verification failed."

fi

log "======================================"
log " Installation Completed Successfully"
log "======================================"
