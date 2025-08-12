#!/bin/bash
# Downloads Suwannaphum-Regular.ttf from the official GitHub repo into assets/fonts/
set -e
mkdir -p assets/fonts
echo "Downloading Suwannaphum-Regular.ttf..."
curl -L -o assets/fonts/Suwannaphum-Regular.ttf https://github.com/danhhong/Suwannaphum/raw/master/Release/ttf/Suwannaphum-Regular.ttf
echo "Downloaded to assets/fonts/Suwannaphum-Regular.ttf"
