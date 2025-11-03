#!/usr/bin/env python3
"""
Basic test script to verify UV Python image functionality
"""

import sys
import subprocess
import os

def run_command(cmd, description):
    """Run a command and return success status"""
    print(f"Testing: {description}")
    print(f"Command: {cmd}")

    try:
        result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
        if result.returncode == 0:
            print(f"✓ SUCCESS: {description}")
            if result.stdout.strip():
                print(f"Output: {result.stdout.strip()}")
        else:
            print(f"✗ FAILED: {description}")
            print(f"Error: {result.stderr.strip()}")
            return False
    except Exception as e:
        print(f"✗ ERROR: {description} - {str(e)}")
        return False

    print("-" * 50)
    return True

def main():
    print("UV Python Image Basic Test Suite")
    print("=" * 50)

    tests = [
        ("python --version", "Check Python version"),
        ("uv --version", "Check UV version"),
        ("uv python list", "List available Python versions"),
        ("uv python pin", "Check pinned Python version"),
        ("which uv", "Check UV installation path"),
        ("which python", "Check Python installation path"),
    ]

    failed_tests = []

    for cmd, desc in tests:
        if not run_command(cmd, desc):
            failed_tests.append((cmd, desc))

    print(f"\nTest Results:")
    print(f"Total tests: {len(tests)}")
    print(f"Passed: {len(tests) - len(failed_tests)}")
    print(f"Failed: {len(failed_tests)}")

    if failed_tests:
        print("\nFailed Tests:")
        for cmd, desc in failed_tests:
            print(f"  - {desc}: {cmd}")
        sys.exit(1)
    else:
        print("\n✓ All tests passed!")
        sys.exit(0)

if __name__ == "__main__":
    main()