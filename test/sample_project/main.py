#!/usr/bin/env python3
"""
Sample Python application to test UV functionality
"""

import requests
import numpy as np
import sys

def test_dependencies():
    """Test that all dependencies are working correctly"""
    print("Testing Python dependencies...")

    # Test requests
    try:
        response = requests.get("https://httpbin.org/json", timeout=5)
        print(f"✓ Requests library working - Status: {response.status_code}")
    except Exception as e:
        print(f"✗ Requests library failed: {e}")
        return False

    # Test numpy
    try:
        arr = np.array([1, 2, 3, 4, 5])
        print(f"✓ NumPy working - Array: {arr}, Mean: {np.mean(arr)}")
    except Exception as e:
        print(f"✗ NumPy failed: {e}")
        return False

    return True

def main():
    print("Sample Python Application - UV Test")
    print("=" * 40)

    print(f"Python version: {sys.version}")

    if test_dependencies():
        print("\n✓ All dependencies working correctly!")
        print("UV Python image is functioning properly!")
        return 0
    else:
        print("\n✗ Some dependencies failed!")
        return 1

if __name__ == "__main__":
    sys.exit(main())