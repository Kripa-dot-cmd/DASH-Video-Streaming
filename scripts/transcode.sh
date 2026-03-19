#!/bin/bash
# Transcode videos to multiple bitrates
ffmpeg -i $1 -b:v 1.5M -bufsize 1.5M -preset ultrafast output_1500k.mp4
ffmpeg -i $1 -b:v 2.0M -bufsize 2.0M -preset ultrafast output_2000k.mp4
ffmpeg -i $1 -b:v 4.0M -bufsize 4.0M -preset ultrafast output_4000k.mp4
