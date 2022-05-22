#!/bin/sh


# Convert all md files to html and compile to chm


rm -rf temp
mkdir temp
cp Noise.hhc temp/Noise.hhc
cp Noise.hhp temp/Noise.hhp

FILES="./*.md"


echo Converting md to html...

for f in $FILES
do
  echo "$f"
  # TODO: Stop using pandoc with -s flag, include custom html body and css instead.
  pandoc -s "$f" -o "temp/${f%.*}.html" --metadata title="Noise Extension Help File."
  sed -i "s|.md|.html|g" "temp/${f%.*}.html"
  echo "${f%.*}.html" >> temp/Noise.hhp
done

cd temp

echo
echo Running compiler...

chmcmd Noise.hhp


cd ..