#!/bin/bash
# Script 5: Open Source Manifesto Generator

echo "Answer three questions to generate your manifesto."
echo ""

read -p "1. One open-source tool you use daily: " TOOL
read -p "2. What does freedom mean (one word)? " FREEDOM
read -p "3. Something you would build & share: " BUILD

DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

echo "----- Open Source Manifesto -----" > $OUTPUT
echo "Date: $DATE" >> $OUTPUT
echo "" >> $OUTPUT

echo "I believe in the power of open source." >> $OUTPUT
echo "Tools like $TOOL show how collaboration creates impact." >> $OUTPUT
echo "To me, freedom means $FREEDOM." >> $OUTPUT
echo "In the future, I want to build $BUILD and share it with the world." >> $OUTPUT
echo "Open source is not just code — it's a philosophy." >> $OUTPUT

echo ""
echo "Manifesto saved to $OUTPUT"
cat $OUTPUT