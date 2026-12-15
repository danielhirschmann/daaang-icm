#!/bin/bash
# usage: snip.sh specfile name   (spec lines: path|start|dur|cx|speed)
set -e
cd "$HOME/mnt/DAAANG"
W="Marketing/Video Content/working/snippets"; FC="${3:-Marketing/Video Content/finalcut/2026-12-15-snippets}"
mkdir -p "$W/$2" "$FC"
i=0; : > "$W/$2/list.txt"
while IFS='|' read -r p s d cx sp; do
  [ -z "$p" ] && continue; sp=${sp:-1}; cx=${cx:-0.5}
  src=$(python3 -c "print($d*$sp)")
  o="$W/$2/seg$(printf %02d $i).mp4"
  if [ -f "$o" ] && python3 -c "import sys;sys.exit(0 if float('$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$o" 2>/dev/null || echo 0)' or 0)>=$d-0.1 else 1)"; then echo "file '$(basename "$o")'" >> "$W/$2/list.txt"; i=$((i+1)); continue; fi
  ffmpeg -nostdin -loglevel error -y -ss "$s" -t "$src" -i "PROJECTS/$p" -an \
    -vf "setpts=(PTS-STARTPTS)/$sp,crop=w='min(iw,ih*9/16)':h='min(ih,iw*16/9)':x='(iw-ow)*$cx':y='(ih-oh)/2',scale=1080:1920,setsar=1,fps=30,format=yuv420p" \
    -t "$d" -c:v libx264 -preset fast -crf 18 "$o"
  echo "file '$(basename "$o")'" >> "$W/$2/list.txt"; i=$((i+1))
done < "$1"
ffmpeg -nostdin -loglevel error -y -f concat -safe 0 -i "$W/$2/list.txt" -c copy "$W/$2/joined.mp4"
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$W/$2/joined.mp4")
FS=$(python3 -c "print(round($D-0.4,2))")
ffmpeg -nostdin -loglevel error -y -i "$W/$2/joined.mp4" -an -vf "fade=t=out:st=$FS:d=0.4" -c:v libx264 -preset veryfast -crf 18 -movflags +faststart "$FC/$2-1080x1920-silent.mp4"
ffmpeg -nostdin -loglevel error -y -i "$FC/$2-1080x1920-silent.mp4" -an -vf "crop=1080:1350:0:285" -c:v libx264 -preset veryfast -crf 18 -movflags +faststart "$FC/$2-linkedin-4x5-silent.mp4"
echo "$2 $D"
