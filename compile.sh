#!/bin/sh


# Convert all md files to html and compile to chm


rm -rf temp
mkdir temp
cp Noise.hhc temp/Noise.hhc
cp Noise.hhp temp/Noise.hhp

FILES="./*.md"
IMG_FILES="./img/*"


echo Converting md to html...

for f in $FILES
do
  echo "$f"
  # TODO: Stop using pandoc with -s flag, include custom html body and css instead.

  input="$f"
  file_name="${input##*/}"
  file="${file_name%.*}"

  pandoc -s "$f" -o "temp/${f%.*}" --metadata title="Noise Extension - $file"
  # sed -i "s|.md|.html|g" "temp/${f%.*}.html"
  # cat "temp/${f%.*}.html" | awk '/<a href=".{1,}#/ {  }'
  echo "${f%.*}" >> temp/Noise.hhp
done

# TODO FIX THIS
for f in $IMG_FILES
do
  echo "$f"

  echo "$f" >> temp/Noise.hhp
done


cd temp

echo
echo Running compiler...

chmcmd Noise.hhp


cd ..