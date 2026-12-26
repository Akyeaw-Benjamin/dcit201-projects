#!/bin/bash

# DCIT 201 Assignment 1 - Test All Questions
# This script compiles and runs all test programs

echo "╔════════════════════════════════════════════════════════════════════╗"
echo "║           DCIT 201 Assignment 1 - Testing All Questions            ║"
echo "╚════════════════════════════════════════════════════════════════════╝"
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Counter for passed tests
passed=0
total=4

# Function to test a question
test_question() {
    local question=$1
    local test_class=$2
    
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}Testing $question${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    
    cd "$question"
    
    # Clean previous class files
    rm -f *.class
    
    # Compile
    echo "Compiling..."
    if javac *.java 2>&1; then
        echo -e "${GREEN}✓ Compilation successful${NC}"
        echo ""
        
        # Run
        echo "Running $test_class..."
        echo ""
        if java "$test_class"; then
            echo ""
            echo -e "${GREEN}✓ $question passed${NC}"
            ((passed++))
        else
            echo ""
            echo -e "${RED}✗ $question failed during execution${NC}"
        fi
    else
        echo -e "${RED}✗ Compilation failed for $question${NC}"
    fi
    
    cd ..
    echo ""
    echo ""
}

# Test each question
test_question "q1-encapsulation" "WalletTest"
test_question "q2-inheritance" "VehicleTest"
test_question "q3-polymorphism" "PayrollTest"
test_question "q4-abstraction" "NotificationTest"

# Summary
echo "╔════════════════════════════════════════════════════════════════════╗"
echo "║                          SUMMARY                                   ║"
echo "╚════════════════════════════════════════════════════════════════════╝"
echo ""

if [ $passed -eq $total ]; then
    echo -e "${GREEN}All $total questions passed! ✓${NC}"
    echo ""
    echo "Your assignment is ready for submission!"
    echo ""
    echo "Next steps:"
    echo "1. Update all Java files with your name and student ID"
    echo "2. Update README.md with your information"
    echo "3. Create GitHub repository"
    echo "4. Push your code"
    echo "5. Download ZIP and submit to Sakai"
    echo ""
    echo "See SUBMISSION_INSTRUCTIONS.txt for detailed steps."
else
    echo -e "${RED}$passed out of $total questions passed.${NC}"
    echo "Please check the failed questions and fix any issues."
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
