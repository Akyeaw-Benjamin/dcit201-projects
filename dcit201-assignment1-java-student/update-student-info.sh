#!/bin/bash

# DCIT 201 Assignment 1 - Update Student Information Script
# This script helps you update your name and student ID in all files

echo "╔════════════════════════════════════════════════════════════════════╗"
echo "║        DCIT 201 - Update Student Information                       ║"
echo "╚════════════════════════════════════════════════════════════════════╝"
echo ""

# Color codes
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${YELLOW}This script will help you update your information in all files.${NC}"
echo ""

# Get student information
echo -e "${BLUE}Enter your information:${NC}"
echo ""
read -p "Full Name (e.g., John Doe): " full_name
read -p "Student ID (e.g., 11234567): " student_id
read -p "GitHub Username (e.g., johndoe): " github_username

echo ""
echo -e "${BLUE}You entered:${NC}"
echo "  Full Name: $full_name"
echo "  Student ID: $student_id"
echo "  GitHub Username: $github_username"
echo ""
read -p "Is this correct? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    echo "Operation cancelled. Please run the script again."
    exit 1
fi

echo ""
echo -e "${BLUE}Updating files...${NC}"
echo ""

# Update Java files
java_files=$(find . -name "*.java" -type f)
count=0

for file in $java_files; do
    # Update Name
    sed -i.bak "s/Name: \[Your Name\]/Name: $full_name/g" "$file"
    # Update Student ID
    sed -i.bak "s/Student ID: \[Your Student ID\]/Student ID: $student_id/g" "$file"
    # Remove backup file
    rm -f "${file}.bak"
    ((count++))
    echo "  ✓ Updated: $file"
done

echo ""
echo -e "${GREEN}Updated $count Java files${NC}"
echo ""

# Update README.md
echo "Updating README.md..."
sed -i.bak "s/\[Your Full Name\]/$full_name/g" README.md
sed -i.bak "s/\[Your Student ID\]/$student_id/g" README.md
sed -i.bak "s/\[yourusername\]/$github_username/g" README.md
sed -i.bak "s/dcit201-assignment1-java-\[studentID\]/dcit201-assignment1-java-$student_id/g" README.md
rm -f README.md.bak
echo "  ✓ Updated: README.md"

echo ""
echo -e "${GREEN}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✓ All files updated successfully!${NC}"
echo -e "${GREEN}════════════════════════════════════════════════════════════${NC}"
echo ""
echo "Next steps:"
echo "1. Test your code: ./test-all.sh"
echo "2. Commit changes: git add . && git commit -m 'Update student information'"
echo "3. Create GitHub repo: dcit201-assignment1-java-$student_id"
echo "4. Push to GitHub and submit"
echo ""
echo "See QUICK_START_CHECKLIST.md for detailed steps."
echo ""
