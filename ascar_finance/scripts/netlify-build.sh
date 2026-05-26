#!/usr/bin/env bash
set -euo pipefail

DART_VERSION="3.7.2"
SDK_URL="https://storage.googleapis.com/dart-archive/channels/stable/release/${DART_VERSION}/sdk/dartsdk-linux-x64-release.zip"

echo "Installing Dart SDK ${DART_VERSION}..."
curl -fsSL "$SDK_URL" -o dart-sdk.zip
unzip -q dart-sdk.zip
export PATH="$PWD/dart-sdk/bin:$PATH"

dart --version
dart pub get
dart pub global activate webdev
export PATH="$PATH:$HOME/.pub-cache/bin"

webdev build
echo "Build complete: $(ls -la build/)"
