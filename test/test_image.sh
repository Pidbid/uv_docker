#!/bin/bash

# UV Python Image Test Script
# Tests both standard and Chinese versions of the image

set -e

# Configuration
IMAGE_NAME="${1:-wicos/uv-python}"
PYTHON_VERSION="${2:-3.12}"
TEST_TAG="${IMAGE_NAME}:${PYTHON_VERSION}"
TEST_TAG_CN="${IMAGE_NAME}:${PYTHON_VERSION}-cn"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARN]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to test an image
test_image() {
    local image_tag=$1
    local test_name=$2

    print_status "Testing $test_name (Image: $image_tag)"

    # Check if image exists
    if ! docker image inspect "$image_tag" >/dev/null 2>&1; then
        print_warning "Image $image_tag not found. Skipping tests."
        return 0
    fi

    # Test 1: Basic functionality
    print_status "Running basic functionality test..."
    if docker run --rm "$image_tag" python3 /app/test/basic_test.py; then
        print_status "✓ Basic functionality test passed"
    else
        print_error "✗ Basic functionality test failed"
        return 1
    fi

    # Test 2: UV project functionality
    print_status "Testing UV project functionality..."
    if docker run --rm -v "$(pwd)/sample_project:/app" "$image_tag" uv run python main.py; then
        print_status "✓ UV project functionality test passed"
    else
        print_error "✗ UV project functionality test failed"
        return 1
    fi

    # Test 3: UV sync functionality
    print_status "Testing UV sync functionality..."
    if docker run --rm -v "$(pwd)/sample_project:/app" "$image_tag" sh -c "cd /app && uv sync && uv run python main.py"; then
        print_status "✓ UV sync functionality test passed"
    else
        print_error "✗ UV sync functionality test failed"
        return 1
    fi

    print_status "✓ All tests passed for $test_name"
    return 0
}

# Function to build and test image
build_and_test() {
    local dockerfile=$1
    local tag=$2
    local test_name=$3

    print_status "Building $test_name using $dockerfile..."

    if docker build -f "$dockerfile" -t "$tag" ..; then
        print_status "✓ Build successful for $test_name"

        # Copy test files into the built image
        docker run --rm -v "$(pwd)/..:/source" "$tag" sh -c "cp -r /source/test /app/"

        if test_image "$tag" "$test_name"; then
            print_status "✓ $test_name ready for use!"
            return 0
        else
            print_error "✗ $test_name tests failed"
            return 1
        fi
    else
        print_error "✗ Build failed for $test_name"
        return 1
    fi
}

main() {
    print_status "UV Python Image Test Suite"
    print_status "============================"

    # Test if images already exist
    print_status "Checking for existing images..."

    local need_build=false

    if ! docker image inspect "$TEST_TAG" >/dev/null 2>&1; then
        need_build=true
    fi

    if ! docker image inspect "$TEST_TAG_CN" >/dev/null 2>&1; then
        need_build=true
    fi

    if [ "$need_build" = true ]; then
        print_warning "Some images not found. Building images..."

        # Build standard version
        if build_and_test "../Dockerfile" "$TEST_TAG" "Standard Version"; then
            print_status "✓ Standard version built and tested successfully"
        else
            print_error "✗ Standard version build/test failed"
            exit 1
        fi

        # Build Chinese version
        if build_and_test "../Dockerfile.cn" "$TEST_TAG_CN" "Chinese Version"; then
            print_status "✓ Chinese version built and tested successfully"
        else
            print_error "✗ Chinese version build/test failed"
            exit 1
        fi
    else
        print_status "Images found. Running tests..."

        # Test existing images
        test_image "$TEST_TAG" "Standard Version"
        test_image "$TEST_TAG_CN" "Chinese Version"
    fi

    print_status "✓ All tests completed successfully!"
    print_status "Images are ready for production use:"
    print_status "  - Standard: $TEST_TAG"
    print_status "  - Chinese:  $TEST_TAG_CN"
}

# Help function
show_help() {
    echo "UV Python Image Test Script"
    echo "Usage: $0 [IMAGE_NAME] [PYTHON_VERSION]"
    echo ""
    echo "Examples:"
    echo "  $0                          # Uses wicos/uv-python 3.12"
    echo "  $0 myuser/uv-python 3.11   # Uses myuser/uv-python 3.11"
    echo ""
    echo "This script will:"
    echo "  1. Build the Docker images if they don't exist"
    echo "  2. Run comprehensive tests on each image"
    echo "  3. Verify UV functionality"
    echo "  4. Test Python project workflows"
}

# Check for help flag
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    show_help
    exit 0
fi

# Run main function
main "$@"