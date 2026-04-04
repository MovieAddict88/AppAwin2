#!/bin/bash

# Build script for Kids Learning Games Platform
# Builds both Kid App and Admin App APKs

set -e

echo "========================================="
echo "Kids Learning Games Platform - Build Script"
echo "========================================="
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

# Check Flutter installation
if ! command -v flutter &> /dev/null; then
    print_error "Flutter is not installed or not in PATH"
    exit 1
fi

print_success "Flutter found: $(flutter --version | head -n 1)"

# Create build directory
BUILD_DIR="./build"
mkdir -p "$BUILD_DIR"

# Build Kid App
print_info "Building Kid App..."
cd kid_app

# Get dependencies
print_info "Getting dependencies..."
flutter pub get

# Build APK
print_info "Building release APK..."
flutter build apk --release

# Copy APK to build directory
if [ -f "build/app/outputs/flutter-apk/app-release.apk" ]; then
    cp build/app/outputs/flutter-apk/app-release.apk ../"$BUILD_DIR"/kid-app-release.apk
    print_success "Kid App APK built successfully"
    print_info "Location: $BUILD_DIR/kid-app-release.apk"
else
    print_error "Kid App build failed"
    exit 1
fi

cd ..

# Build Admin App
print_info "Building Admin App..."
cd admin_app

# Get dependencies
print_info "Getting dependencies..."
flutter pub get

# Build APK
print_info "Building release APK..."
flutter build apk --release

# Copy APK to build directory
if [ -f "build/app/outputs/flutter-apk/app-release.apk" ]; then
    cp build/app/outputs/flutter-apk/app-release.apk ../"$BUILD_DIR"/admin-app-release.apk
    print_success "Admin App APK built successfully"
    print_info "Location: $BUILD_DIR/admin-app-release.apk"
else
    print_error "Admin App build failed"
    exit 1
fi

cd ..

# Build summary
echo ""
echo "========================================="
echo "Build Summary"
echo "========================================="
print_success "Both APKs built successfully!"
echo ""
echo "Output files:"
echo "  • $BUILD_DIR/kid-app-release.apk"
echo "  • $BUILD_DIR/admin-app-release.apk"
echo ""
print_info "APK sizes:"
du -h "$BUILD_DIR"/*.apk
echo ""
print_info "To install on device:"
echo "  adb install build/kid-app-release.apk"
echo "  adb install build/admin-app-release.apk"
echo ""
