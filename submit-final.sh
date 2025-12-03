#!/bin/bash

echo "=== FINAL SUBMISSION ==="

# Download images
cd ~/jkoda/images
echo "Downloading images from Mac..."
wget -q http://172.16.246.1:8888/l-intro-1706556818.jpg
wget -q "http://172.16.246.1:8888/hellcat%20side%20view.jpeg"
wget -q "http://172.16.246.1:8888/hellcat%20wheels.jpeg"
wget -q "http://172.16.246.1:8888/m5%20comp%20wheels.jpeg"
wget -q "http://172.16.246.1:8888/m5%20comp.jpeg"
wget -q "http://172.16.246.1:8888/rs5%20side.jpeg"
wget -q "http://172.16.246.1:8888/rs5%20wheels.jpeg"
wget -q "http://172.16.246.1:8888/rs5.jpeg"

# Rename
mv l-intro-1706556818.jpg hellcat-main.jpg
mv 'hellcat side view.jpeg' hellcat-side.jpg
mv 'hellcat wheels.jpeg' hellcat-wheels.jpg
mv 'm5 comp wheels.jpeg' bmw5-wheels.jpg
mv 'm5 comp.jpeg' bmw5-main.jpg
mv 'rs5 side.jpeg' audi-side.jpg
mv 'rs5 wheels.jpeg' audi-wheels.jpg
mv 'rs5.jpeg' audi-main.jpg

echo "Images downloaded: $(ls *.jpg | wc -l)"

# Update web server
cd ..
sudo mkdir -p /var/www/html/jidekoda
sudo cp car.html /var/www/html/jidekoda/
sudo cp cars-styles.css /var/www/html/jidekoda/
sudo cp -r images/ /var/www/html/jidekoda/
sudo cp car.html /var/www/html/jidekoda/index.html

# Create ZIP
cd /var/www/html
sudo zip -r ~/final-submission.zip jidekoda/

# GitHub
cd ~/jkoda
git add .
git commit -m "Final submission with 8 images from Mac"
echo ""
echo "📸 READY FOR SCREENSHOTS!"
echo "1. Take screenshot of this terminal"
echo "2. Take screenshot of Mac Desktop with images"
echo ""
echo "Press Enter to push to GitHub..."
read
git push origin main

echo ""
echo "✅ DONE!"
echo "📁 Submit: ~/final-submission.zip"
echo "📸 Submit: 2 screenshots"
echo "🌐 Website: http://172.16.246.131/jidekoda/"
