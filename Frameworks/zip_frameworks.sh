#!/bin/bash

for dir in *.xcframework; do
    if [ -d "$dir" ]; then
        zip -r "${dir%.xcframework}.zip" "$dir"
        echo "Zipped: $dir -> ${dir%.xcframework}.zip"
    fi
done