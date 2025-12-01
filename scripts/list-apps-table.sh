#!/bin/bash

# Enhanced script to list all installed applications in a tabular format
# Created by Qwen Assistant

echo "========================================"
echo "Installed Applications Report (Tabular Format)"
echo "Generated on: $(date)"
echo "========================================"
echo ""

# Function to print section headers
print_header() {
    echo "----------------------------------------"
    echo "$1"
    echo "----------------------------------------"
}

# Function to create a formatted table
create_table() {
    local header="$1"
    shift
    local data=("$@")
    
    # Print header
    printf "%-30s | %-20s | %-15s\n" "Name" "Version" "Type"
    printf "%-30s | %-20s | %-15s\n" "------------------------------" "--------------------" "---------------"
    
    # Print data rows
    for row in "${data[@]}"; do
        echo "$row"
    done
    echo ""
}

# 1. APT Packages Table
print_header "APT Packages (Top 20)"
apt_list=$(apt list --installed 2>/dev/null | head -21 | tail -20)
declare -a apt_data
while IFS= read -r line; do
    package=$(echo "$line" | cut -d'/' -f1)
    version=$(echo "$line" | grep -oE '[0-9]+[^ ]*' | head -1)
    if [ -z "$version" ]; then
        version="N/A"
    fi
    apt_data+=("$(printf "%-30s | %-20s | %-15s" "$package" "$version" "APT")")
done <<< "$apt_list"
create_table "APT Packages" "${apt_data[@]}"

# 2. Snap Packages Table
if command -v snap &> /dev/null; then
    print_header "Snap Packages"
    snap_list=$(snap list 2>/dev/null | tail -n +2)
    declare -a snap_data
    while IFS= read -r line; do
        if [ -n "$line" ]; then
            package=$(echo "$line" | awk '{print $1}')
            version=$(echo "$line" | awk '{print $2}')
            snap_data+=("$(printf "%-30s | %-20s | %-15s" "$package" "$version" "Snap")")
        fi
    done <<< "$snap_list"
    create_table "Snap Packages" "${snap_data[@]}"
else
    print_header "Snap Packages"
    echo "Snap is not installed or not available"
    echo ""
fi

# 3. Flatpak Packages Table
if command -v flatpak &> /dev/null; then
    print_header "Flatpak Packages (Top 20)"
    flatpak_list=$(flatpak list 2>/dev/null | tail -n +1 | head -20)
    declare -a flatpak_data
    while IFS= read -r line; do
        if [ -n "$line" ]; then
            # Extract name and version from flatpak list output
            package=$(echo "$line" | awk -F '\t' '{print $2}' | cut -d'.' -f1 | cut -c1-30)
            version=$(echo "$line" | awk -F '\t' '{print $3}' | cut -c1-20)
            if [ -z "$version" ]; then
                version="N/A"
            fi
            flatpak_data+=("$(printf "%-30s | %-20s | %-15s" "$package" "$version" "Flatpak")")
        fi
    done <<< "$flatpak_list"
    create_table "Flatpak Packages" "${flatpak_data[@]}"
else
    print_header "Flatpak Packages"
    echo "Flatpak is not installed or not available"
    echo ""
fi

# 4. Manually Installed Programs Table
print_header "Manually Installed Programs (/usr/local/bin)"
if [ -d "/usr/local/bin" ]; then
    declare -a manual_data
    for file in /usr/local/bin/*; do
        if [ -f "$file" ] && [ -x "$file" ]; then
            filename=$(basename "$file" | cut -c1-30)
            # Try to get version information
            version="N/A"
            if [[ "$filename" == *"qview"* ]]; then
                version=$(/usr/local/bin/qview --version 2>/dev/null | head -1 | awk '{print $2}')
            elif [[ "$filename" == *"qwen"* ]]; then
                version=$(/usr/local/bin/qwen --version 2>/dev/null | head -1)
            fi
            if [ -z "$version" ]; then
                version="N/A"
            fi
            manual_data+=("$(printf "%-30s | %-20s | %-15s" "$filename" "$version" "Manual")")
        fi
    done
    create_table "Manual Installations" "${manual_data[@]}"
else
    echo "/usr/local/bin directory not found"
    echo ""
fi

# 5. Summary Table
print_header "Summary"
printf "%-20s | %-15s\n" "Package Type" "Count"
printf "%-20s | %-15s\n" "--------------------" "---------------"
printf "%-20s | %-15s\n" "APT Packages" "$(apt list --installed 2>/dev/null | wc -l)"
if command -v snap &> /dev/null; then
    printf "%-20s | %-15s\n" "Snap Packages" "$(snap list 2>/dev/null | wc -l)"
else
    printf "%-20s | %-15s\n" "Snap Packages" "0"
fi
if command -v flatpak &> /dev/null; then
    printf "%-20s | %-15s\n" "Flatpak Packages" "$(flatpak list 2>/dev/null | wc -l)"
else
    printf "%-20s | %-15s\n" "Flatpak Packages" "0"
fi
printf "%-20s | %-15s\n" "Manual Programs" "$(ls -la /usr/local/bin 2>/dev/null | grep "^-..x" | wc -l)"
echo ""

echo "Report generated successfully!"