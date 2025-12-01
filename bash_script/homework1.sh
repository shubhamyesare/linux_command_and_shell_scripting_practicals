#!/bin/bash
#homework 23/11/2025

declare -A colors

colors[red]="#FF0000"
colors[green]="#00FF00"
colors[blue]="#0000FF"

echo "Stored Color Codes:"
for key in "${!colors[@]}"; do
    echo "Color: $key | Hex: ${colors[$key]}"
done

# Update value
colors[blue]="#2222FF"

echo "After Update:"
echo "Blue New Hex: ${colors[blue]}"

