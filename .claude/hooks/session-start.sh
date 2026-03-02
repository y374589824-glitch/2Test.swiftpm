#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

INSTALL_FAILED=0

# Install Swift toolchain if not already available
if ! command -v swift &> /dev/null; then
  echo "Installing Swift toolchain..."

  # Install system dependencies
  apt-get update -qq 2>/dev/null || true
  apt-get install -y -qq \
    binutils \
    git \
    gnupg2 \
    libc6-dev \
    libcurl4-openssl-dev \
    libedit2 \
    libgcc-13-dev \
    libpython3-dev \
    libsqlite3-0 \
    libstdc++-13-dev \
    libxml2-dev \
    libz3-dev \
    pkg-config \
    tzdata \
    zlib1g-dev \
    curl \
    unzip \
    > /dev/null 2>&1 || true

  # Download and install Swift 5.9.2 for Ubuntu 24.04
  SWIFT_VERSION="5.9.2"
  SWIFT_PLATFORM="ubuntu2404"
  SWIFT_BRANCH="swift-${SWIFT_VERSION}-release"
  SWIFT_TAG="swift-${SWIFT_VERSION}-RELEASE"
  SWIFT_URL="https://download.swift.org/${SWIFT_BRANCH}/${SWIFT_PLATFORM}/${SWIFT_TAG}/${SWIFT_TAG}-ubuntu24.04.tar.gz"

  if curl -fsSL "$SWIFT_URL" -o /tmp/swift.tar.gz; then
    tar xzf /tmp/swift.tar.gz -C /usr/local --strip-components=2
    rm -f /tmp/swift.tar.gz
    echo "Swift installed successfully: $(swift --version 2>&1 | head -1)"
  else
    echo "WARNING: Failed to download Swift toolchain. Swift commands will not be available."
    INSTALL_FAILED=1
    rm -f /tmp/swift.tar.gz
  fi
else
  echo "Swift already available: $(swift --version 2>&1 | head -1)"
fi

# Install SwiftLint if not already available
if ! command -v swiftlint &> /dev/null; then
  echo "Installing SwiftLint..."
  SWIFTLINT_VERSION="0.54.0"
  if curl -fsSL "https://github.com/realm/SwiftLint/releases/download/${SWIFTLINT_VERSION}/swiftlint_linux.zip" -o /tmp/swiftlint.zip; then
    unzip -q -o /tmp/swiftlint.zip -d /usr/local/bin/ 2>/dev/null && \
      chmod +x /usr/local/bin/swiftlint 2>/dev/null && \
      echo "SwiftLint installed successfully" || \
      echo "WARNING: Failed to install SwiftLint binary."
    rm -f /tmp/swiftlint.zip
  else
    echo "WARNING: Failed to download SwiftLint."
    rm -f /tmp/swiftlint.zip
  fi
else
  echo "SwiftLint already available"
fi

# Resolve Swift package dependencies if Swift is available
if command -v swift &> /dev/null; then
  cd "$CLAUDE_PROJECT_DIR"
  if [ -f "Package.swift" ]; then
    echo "Resolving Swift package dependencies..."
    swift package resolve 2>/dev/null || echo "WARNING: Failed to resolve package dependencies."
  fi
fi

# Export paths for the session
echo 'export PATH="/usr/local/bin:$PATH"' >> "$CLAUDE_ENV_FILE"

if [ "$INSTALL_FAILED" -eq 1 ]; then
  echo "Session setup completed with warnings. Some tools could not be installed."
else
  echo "Session setup complete."
fi
