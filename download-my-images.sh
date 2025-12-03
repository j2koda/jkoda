#!/bin/bash

echo "=== DOWNLOADING ALL YOUR IMAGES FROM MAC ==="
cd ~/jkoda/images

echo "Downloading 8 images from Mac Desktop..."
images=(
    "l-intro-1706556818.jpg"
    "hellcat side view.jpeg"
    "hellcat wheels.jpeg"
    "m5 comp wheels.jpeg"
    "m5 comp.jpeg"
    "rs5 side.jpeg"
    "rs5 wheels.jpeg"
    "rs5.jpeg"
)

count=0
for img in "${images[@]}"; do
    echo "Downloading: $img"
    wget -q "http://172.16.246.1:8888/$img"
    if [ $? -eq 0 ]; then
        ((count++))
        echo "  ✓ Success"
    else
        echo "  ✗ Failed"
    fi
done

# Rename files (remove spaces)
echo "Renaming files..."
for file in *; do
    newname=$(echo "$file" | tr ' ' '-')
    if [ "$file" != "$newname" ]; then
        mv "$file" "$newname"
    fi
done

# Specific renames
mv l-intro-1706556818.jpg hellcat-main.jpg
mv hellcat-side-view.jpeg hellcat-side.jpg
mv hellcat-wheels.jpeg hellcat-wheels.jpg
mv m5-comp-wheels.jpeg bmw5-wheels.jpg
mv m5-comp.jpeg bmw5-main.jpg
mv rs5-side.jpeg audi-side.jpg
mv rs5-wheels.jpeg audi-wheels.jpg
mv rs5.jpeg audi-main.jpg

echo ""
echo "✅ DOWNLOAD COMPLETE"
echo "Total images: $count/8"
ls -la *.jpg
