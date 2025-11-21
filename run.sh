#!/bin/bash

if [ -z "$1" ]; then
    exit 1
fi

wget -O input.jpg "$1"

./darknet detect cfg/yolov3.cfg yolov3.weights input.jpg