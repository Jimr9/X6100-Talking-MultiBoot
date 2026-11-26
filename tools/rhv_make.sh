#!/bin/sh
# The talking menu's prompts in the radio's own voice (RHVoice), into /tmp/rhv
V=${1:-slt}
RATE=${2:-}
mkdir -p /tmp/rhv && rm -f /tmp/rhv/*
N1="X 6 1 hundred Access, with speech"
N2="Open X 6 X hundred, with speech"
N3="Open X 6 1 hundred, the original, no speech"
N4="Open X 6 X hundred, the original, no speech"
CLICK="The radio switches off. When you hear it click, press the power button to start it."
say() { echo "$2" > /tmp/rhv/in.txt; RHVoice-test -p "$V" $RATE -i /tmp/rhv/in.txt -o "/tmp/rhv/$1" 2>&1 | head -2; }
say MENU.WAV "Boot menu. Press F1 for $N1. Press F2 for $N2. Press F3 for $N3. Press F4 for $N4."
# a key pressed: "F2, <name>"; the default started by itself: "Booting F1, <name>" (BOOTn.WAV)
say START1.WAV "F1, $N1. $CLICK"
say START2.WAV "F2, $N2. $CLICK"
say START3.WAV "F3, $N3. $CLICK"
say START4.WAV "F4, $N4. $CLICK"
say BOOT1.WAV "Booting F1, $N1. $CLICK"
say BOOT2.WAV "Booting F2, $N2. $CLICK"
say BOOT3.WAV "Booting F3, $N3. $CLICK"
say BOOT4.WAV "Booting F4, $N4. $CLICK"
for k in 1 2 3 4; do say WAIT$k.WAV "If no key is pressed, F$k starts by itself."; done
say OFF.WAV "Power off."
rm -f /tmp/rhv/in.txt
ls -l /tmp/rhv
