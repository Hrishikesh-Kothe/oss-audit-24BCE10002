#!/bin/bash
# Script 2: FOSS Package Inspector

PACKAGE=$1

if [ -z "$PACKAGE" ]; then
  echo "Usage: ./script2.sh <package-name>"
  exit 1
fi

# Check installation (works for Debian/Ubuntu)
if dpkg -l | grep -q "^ii  $PACKAGE"; then
  echo "$PACKAGE is installed."
  dpkg -l | grep $PACKAGE
else
  echo "$PACKAGE is NOT installed."
fi

# Case statement (philosophy note)
case $PACKAGE in
  apache2) echo "Apache: Built the open web." ;;
  mysql) echo "MySQL: Backbone of many web apps." ;;
  firefox) echo "Firefox: Open web, privacy first." ;;
  vlc) echo "VLC: Plays everything, open for all." ;;
  git) echo "Git: Version control by developers, for developers." ;;
  *) echo "Unknown package — still part of FOSS ecosystem." ;;
esac