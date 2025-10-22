#!/bin/bash
set -e  # Exit on any error

# Team Formation System - Setup and Run Script
# Compatible with Ubuntu/Debian Docker containers

echo "======================================================================="
echo "Team Formation System"
echo "======================================================================="

# Install Python dependencies
echo "Installing Python dependencies..."

# Try to install dependencies (works in Docker, may fail on macOS with externally-managed Python)
if python3 -m pip install --quiet pandas numpy 2>/dev/null; then
    echo "✓ Dependencies installed successfully"
elif python3 -m pip install --quiet --break-system-packages pandas numpy 2>/dev/null; then
    echo "✓ Dependencies installed successfully (with --break-system-packages)"
else
    # Check if dependencies are already available
    if python3 -c "import pandas, numpy" 2>/dev/null; then
        echo "✓ Dependencies already available"
    else
        echo "Error: Failed to install dependencies and they are not available"
        exit 1
    fi
fi

# Run the team formation script
echo ""
echo "Running team formation algorithm..."
python3 team_formation.py cse403-preferences.csv out.csv

# Verify output was created
if [ ! -f out.csv ]; then
    echo "Error: out.csv was not created!"
    exit 1
fi

echo ""
echo "======================================================================="
echo "SUCCESS"
echo "======================================================================="
echo "Team formation complete!"
echo "Output written to: out.csv"
echo "Number of teams formed: $(wc -l < out.csv)"
echo ""

# List generated files
if [ -f report.txt ]; then
    echo "Additional files generated:"
    echo "  - report.txt (detailed summary)"
fi
if [ -f team_formation.log ]; then
    echo "  - team_formation.log (processing log)"
fi

echo ""

