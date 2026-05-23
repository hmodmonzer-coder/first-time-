#!/bin/bash

# Simple Interest Calculator
# This script calculates simple interest based on user input

# Function to calculate simple interest
calculate_simple_interest() {
    principal=$1
    rate=$2
    time=$3
    
    # Simple Interest formula: (P * R * T) / 100
    interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)
    
    echo $interest
}

# Display welcome message
echo "========================================="
echo "   Simple Interest Calculator (Bash)    "
echo "========================================="
echo ""

# Get principal amount from user
read -p "Enter Principal amount (P): " principal

# Get rate of interest from user
read -p "Enter Rate of interest (R in %): " rate

# Get time period from user
read -p "Enter Time period (T in years): " time

# Validate inputs (check if they are positive numbers)
if [[ ! $principal =~ ^[0-9]+([.][0-9]+)?$ ]] || \
   [[ ! $rate =~ ^[0-9]+([.][0-9]+)?$ ]] || \
   [[ ! $time =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo ""
    echo "Error: Please enter valid positive numbers only!"
    exit 1
fi

# Calculate simple interest
interest=$(calculate_simple_interest $principal $rate $time)

# Calculate total amount
total=$(echo "scale=2; $principal + $interest" | bc)

# Display results
echo ""
echo "========================================="
echo "              RESULTS                    "
echo "========================================="
echo "Principal Amount:    $principal"
echo "Rate of Interest:    $rate%"
echo "Time Period:         $time years"
echo "-----------------------------------------"
echo "Simple Interest:     $interest"
echo "Total Amount:        $total"
echo "========================================="
