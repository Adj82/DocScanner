#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "=========================================="
echo "      Setting up Flutter for Vercel       "
echo "=========================================="

# Download Flutter SDK if not present
if [ ! -d "flutter" ]; then
  echo "Cloning Flutter SDK (stable branch)..."
  git clone https://github.com/flutter/flutter.git -b stable --depth 1
else
  echo "Flutter directory already exists."
fi

# Add Flutter to system PATH
export PATH="$PATH:`pwd`/flutter/bin"

# Print Flutter info
echo "Flutter version:"
flutter --version

# Enable web support
echo "Enabling Flutter Web..."
flutter config --enable-web

# Get dependencies
echo "Getting pub dependencies..."
flutter pub get

# Build Flutter Web release
echo "Building Flutter Web release..."
flutter build web --release

echo "=========================================="
echo "    Build complete! Output in build/web   "
echo "=========================================="
