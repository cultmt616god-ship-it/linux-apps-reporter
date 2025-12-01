#!/bin/bash

# Script to list all installed applications on Ubuntu/Zorin OS
# Created by Qwen Assistant

echo "========================================"
echo "Installed Applications Report"
echo "Generated on: $(date)"
echo "========================================"
echo ""

# Function to print section headers
print_header() {
    echo "----------------------------------------"
    echo "$1"
    echo "----------------------------------------"
}

# 1. List all installed packages (APT)
print_header "APT Packages (deb packages)"
apt list --installed 2>/dev/null | wc -l
echo "Total APT packages: $(apt list --installed 2>/dev/null | wc -l)"
echo ""
echo "Sample of installed packages:"
apt list --installed 2>/dev/null | head -20
echo ""
echo ""

# 2. List Snap packages
if command -v snap &> /dev/null; then
    print_header "Snap Packages"
    snap list 2>/dev/null | wc -l
    echo "Total Snap packages: $(snap list 2>/dev/null | wc -l)"
    echo ""
    echo "Installed Snap packages:"
    snap list 2>/dev/null
else
    print_header "Snap Packages"
    echo "Snap is not installed or not available"
fi
echo ""
echo ""

# 3. List Flatpak packages
if command -v flatpak &> /dev/null; then
    print_header "Flatpak Packages"
    flatpak list 2>/dev/null | wc -l
    echo "Total Flatpak packages: $(flatpak list 2>/dev/null | wc -l)"
    echo ""
    echo "Installed Flatpak packages:"
    flatpak list 2>/dev/null
else
    print_header "Flatpak Packages"
    echo "Flatpak is not installed or not available"
fi
echo ""
echo ""

# 4. List manually installed programs in common directories
print_header "Manually Installed Programs (/usr/local/bin)"
if [ -d "/usr/local/bin" ]; then
    ls -la /usr/local/bin 2>/dev/null | wc -l
    echo "Total programs in /usr/local/bin: $(ls -la /usr/local/bin 2>/dev/null | wc -l)"
    echo ""
    echo "Programs in /usr/local/bin:"
    ls -la /usr/local/bin 2>/dev/null
else
    echo "/usr/local/bin directory not found"
fi
echo ""
echo ""

# 5. List programs in user's local bin directory
print_header "User Local Programs (~/.local/bin)"
if [ -d "$HOME/.local/bin" ]; then
    ls -la "$HOME/.local/bin" 2>/dev/null | wc -l
    echo "Total programs in ~/.local/bin: $(ls -la "$HOME/.local/bin" 2>/dev/null | wc -l)"
    echo ""
    echo "Programs in ~/.local/bin:"
    ls -la "$HOME/.local/bin" 2>/dev/null
else
    echo "~/.local/bin directory not found"
fi
echo ""
echo ""

# 6. List desktop applications
print_header "Desktop Applications (.desktop files)"
if [ -d "/usr/share/applications" ]; then
    ls -la /usr/share/applications/*.desktop 2>/dev/null | wc -l
    echo "Total desktop applications: $(ls -la /usr/share/applications/*.desktop 2>/dev/null | wc -l)"
else
    echo "/usr/share/applications directory not found"
fi
echo ""
echo ""

# 7. Summary
print_header "Summary"
echo "APT Packages: $(apt list --installed 2>/dev/null | wc -l)"
if command -v snap &> /dev/null; then
    echo "Snap Packages: $(snap list 2>/dev/null | wc -l)"
else
    echo "Snap Packages: 0 (Snap not available)"
fi
if command -v flatpak &> /dev/null; then
    echo "Flatpak Packages: $(flatpak list 2>/dev/null | wc -l)"
else
    echo "Flatpak Packages: 0 (Flatpak not available)"
fi
echo "Programs in /usr/local/bin: $(ls -la /usr/local/bin 2>/dev/null | wc -l)"
echo "Programs in ~/.local/bin: $(ls -la "$HOME/.local/bin" 2>/dev/null | wc -l)"

echo ""
echo "Report generated successfully!"