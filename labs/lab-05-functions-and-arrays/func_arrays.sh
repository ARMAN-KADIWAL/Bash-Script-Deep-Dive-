#!/usr/bin/env bash
set -Eeuo pipefail

# Lab 5 - Functions and Arrays in Bash
# This script demonstrates function creation, array manipulation, and basic testing

echo "Starting Lab 5: Functions and Arrays in Bash"
echo "=============================================="

# Function to log messages with timestamps
log() {
    local message="$1"
    local timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$timestamp] $message"
}

# Function to validate if input is an integer
validate_int() {
    local input="$1"
    
    # Check if input matches integer pattern
    if [[ $input =~ ^-?[0-9]{1,18}$ ]]; then
        return 0  # Valid integer
    else
        return 1  # Invalid integer
    fi
}

# Function to calculate sum of all provided numbers
sum() {
    local total=0
    local num
    
    # Iterate through all arguments
    for num in "$@"; do
        if validate_int "$num"; then
            local digits=${num#-}
            local value=$((10#$digits))
            if [[ $num == -* ]]; then value=$((-value)); fi
            total=$((total + value))
        else
            log "Warning: '$num' is not a valid integer, skipping" >&2
        fi
    done
    
    echo $total
}

# Test basic functions
log "Testing basic functions..."

# Test log function
log "This is a test log message"

# Test validate_int function
test_numbers=(42 -15 "abc" 3.14 100)
for test_num in "${test_numbers[@]}"; do
    if validate_int "$test_num"; then
        log "$test_num is a valid integer"
    else
        log "$test_num is NOT a valid integer"
    fi
done

# Working with indexed arrays
log "Working with indexed arrays..."

# Create an indexed array of numbers
numbers=(10 25 -5 42 18 33 7)

log "Original array: ${numbers[*]}"
log "Array length: ${#numbers[@]}"
log "First element: ${numbers[0]}"
log "Last element: ${numbers[-1]}"

# Calculate sum of all array elements
log "Calculating sum of array elements..."
array_sum=$(sum "${numbers[@]}")
log "Sum of array elements: $array_sum"

# Alternative method: pass array by reference
calculate_array_sum() {
    local -n arr_ref=$1
    local total=0
    local element
    
    for element in "${arr_ref[@]}"; do
        if validate_int "$element"; then
            local digits=${element#-}
            local value=$((10#$digits))
            if [[ $element == -* ]]; then value=$((-value)); fi
            total=$((total + value))
        fi
    done
    
    echo $total
}

# Test the reference method
reference_sum=$(calculate_array_sum numbers)
log "Sum using array reference: $reference_sum"

# Working with associative arrays
log "Working with associative arrays..."

# Declare associative array for environment settings
declare -A env_settings

# Populate the associative array
env_settings["database_host"]="localhost"
env_settings["database_port"]="5432"
env_settings["max_connections"]="100"
env_settings["timeout_seconds"]="30"
env_settings["debug_mode"]="true"
env_settings["log_level"]="INFO"

# Function to display environment settings
display_env_settings() {
    local -n settings_ref=$1
    local key
    
    log "Environment Settings:"
    log "===================="
    
    # Iterate through keys and display key=value pairs
    for key in "${!settings_ref[@]}"; do
        echo "$key=${settings_ref[$key]}"
    done
    
    echo ""  # Empty line for readability
}

# Display the settings
display_env_settings env_settings

# Access specific values
log "Database connection: ${env_settings[database_host]}:${env_settings[database_port]}"
log "Debug mode is: ${env_settings[debug_mode]}"

# Function that returns value via echo
get_system_info_echo() {
    local info_type="$1"
    
    case $info_type in
        "hostname")
            echo $(hostname)
            ;;
        "user")
            echo $(whoami)
            ;;
        "date")
            echo $(date '+%Y-%m-%d')
            ;;
        *)
            echo "unknown"
            ;;
    esac
}

# Global variable for return values
RETURN_VALUE=""

# Function that returns value via global variable
get_system_info_global() {
    local info_type="$1"
    
    case $info_type in
        "hostname")
            RETURN_VALUE=$(hostname)
            ;;
        "user")
            RETURN_VALUE=$(whoami)
            ;;
        "date")
            RETURN_VALUE=$(date '+%Y-%m-%d')
            ;;
        *)
            RETURN_VALUE="unknown"
            ;;
    esac
}

# Demonstrate different return methods
log "Demonstrating different return methods..."

# Method 1: Using echo (command substitution)
hostname_echo=$(get_system_info_echo "hostname")
user_echo=$(get_system_info_echo "user")
date_echo=$(get_system_info_echo "date")

log "Echo method results:"
log "  Hostname: $hostname_echo"
log "  User: $user_echo"
log "  Date: $date_echo"

# Method 2: Using global variable
get_system_info_global "hostname"
hostname_global=$RETURN_VALUE

get_system_info_global "user"
user_global=$RETURN_VALUE

get_system_info_global "date"
date_global=$RETURN_VALUE

log "Global variable method results:"
log "  Hostname: $hostname_global"
log "  User: $user_global"
log "  Date: $date_global"

# Performance note
log "Note: Echo method creates subshells, global method is more efficient for complex data"

# Simple testing framework
TEST_COUNT=0
PASSED_TESTS=0
FAILED_TESTS=0

# Function to run a test
run_test() {
    local test_name="$1"
    local expected="$2"
    local actual="$3"
    
    TEST_COUNT=$((TEST_COUNT + 1))
    
    if [[ "$expected" == "$actual" ]]; then
        log "PASS: $test_name"
        PASSED_TESTS=$((PASSED_TESTS + 1))
        return 0
    else
        log "FAIL: $test_name"
        log "  Expected: '$expected'"
        log "  Actual: '$actual'"
        FAILED_TESTS=$((FAILED_TESTS + 1))
        return 0
    fi
}

# Function to display test results
display_test_results() {
    log "Test Results Summary:"
    log "===================="
    log "Total tests: $TEST_COUNT"
    log "Passed: $PASSED_TESTS"
    log "Failed: $FAILED_TESTS"
    
    if [[ $FAILED_TESTS -gt 0 ]]; then
        log "Some tests failed!"
        return 1
    else
        log "All tests passed!"
        return 0
    fi
}

# Run unit tests
log "Running unit tests..."

# Test sum function
run_test "sum_positive_numbers" "15" "$(sum 5 10)"
run_test "sum_mixed_numbers" "5" "$(sum 10 -5)"
run_test "sum_single_number" "42" "$(sum 42)"
run_test "sum_with_zero" "10" "$(sum 0 10 0)"
run_test "sum_decimal_leading_zero" "7" "$(sum 08 -01)"
run_test "sum_invalid_skipped" "5" "$(sum 5 invalid)"

# Test validate_int function
if validate_int "123"; then
    actual_int_valid="true"
else
    actual_int_valid="false"
fi
run_test "validate_int_positive" "true" "$actual_int_valid"

if validate_int "abc"; then
    actual_int_invalid="true"
else
    actual_int_invalid="false"
fi
run_test "validate_int_invalid" "false" "$actual_int_invalid"

# Test array operations
test_array=(1 2 3 4 5)
expected_array_sum=15
actual_array_sum=$(sum "${test_array[@]}")
run_test "array_sum_test" "$expected_array_sum" "$actual_array_sum"

# Test associative array
declare -A test_config
test_config["key1"]="value1"
test_config["key2"]="value2"

run_test "associative_array_access" "value1" "${test_config[key1]}"
run_test "associative_array_count" "2" "${#test_config[@]}"

# Display final results and exit appropriately
echo ""
test_exit_code=0
display_test_results || test_exit_code=$?

if [[ $test_exit_code -ne 0 ]]; then
    log "Script completed with test failures"
    exit 1
else
    log "Script completed successfully - all tests passed"
    exit 0
fi
