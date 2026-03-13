#!/bin/bash
# Build a distributable .flatpak bundle file
set -e

cd "$(dirname "$0")"

REPO=repo
BUNDLE=4jcraft.flatpak

echo "Building flatpak..."
flatpak-builder --force-clean --repo=${REPO} build-dir io.github._4jcraft._4jcraft.yml

echo "Creating .flatpak bundle..."
flatpak build-bundle ${REPO} ${BUNDLE} io.github._4jcraft._4jcraft

echo "Done! Bundle created at: flatpak/${BUNDLE}"
echo "Install with: flatpak install ${BUNDLE}"
