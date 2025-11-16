#!/bin/bash

# Use temporary mock-bin-dir
TEST_MOCK_BIN_DIR=$PWD/testdir
MOCK_BIN_DIR=$TEST_MOCK_BIN_DIR

## Test 1
# Create two mocks
. ../mock-cli apt test
. ../mock-cli apt-get test

# Validate they pass with expected arg
apt test
apt-get test

# Cleanup
. ../mock-cli -u
rm -r $TEST_MOCK_BIN_DIR

## Test 2
## Create two mocks
. ../mock-cli apt-get test two
. ../mock-cli apt test two

# Validate they pass with expected args
apt-get test two
apt test two

# Cleanup
. ../mock-cli -u
rm -r $TEST_MOCK_BIN_DIR

# Closeout
echo "Tests completed!"

