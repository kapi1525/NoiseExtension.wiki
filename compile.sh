#!/bin/bash



# Default temp and out directories
OUTPUT_PATH="out"
TEMP_PATH="temp"
PROJECT_PATH=`pwd`

# Create/clear temp and out directories
rm -rf "$TEMP_PATH/*"
mkdir -p "$TEMP_PATH"

rm -rf "$OUTPUT_PATH/*"
mkdir -p "$OUTPUT_PATH"

# Copy html help project files to tmep folder
cp Noise.hhp "$TEMP_PATH"
cp Noise.hhc "$TEMP_PATH"



# Convert all md files to html using pandoc and put them in output path
echo Converting Markdown files to HTML...

FILES="*.md"

for file_path in $FILES
do
    file_name="${file_path%.*}"


    echo "    $file_path"
    pandoc "$file_path" --output "$TEMP_PATH/$file_name.html" --metadata title="Noise - $file_name" --standalone

    # Find and add .html to every link
    # Never again...
    # sed is pain...
    sed -i 's;(<a href=".+)(#.*">);\1.html\2;g' -r "$TEMP_PATH/$file_name.html"
    sed -i 's;%20; ;g' -r "$TEMP_PATH/$file_name.html"

    # Add files to html help project
    echo "$file_name.html" >> "$TEMP_PATH/Noise.hhp"
done


# Add other files to chm project
FILES="img/**/*.* img/*.*"

for file_path in $FILES
do
    echo "    $file_path"
    echo "$file_path" >> "$TEMP_PATH/Noise.hhp"
done



# Copy images to temp path
cp -r img "$TEMP_PATH"



echo
echo Running compiler...

cd "$TEMP_PATH"
chmcmd Noise.hhp --html-scan
cd "$PROJECT_PATH"

if [ -f "$TEMP_PATH/Noise.chm" ]
then
    echo "Compilation (probably) succeeded!"
    cp "$TEMP_PATH/Noise.chm" "$OUTPUT_PATH"
fi



# Convert all md files to html and compile to chm


# rm -rf temp
# mkdir temp
# cp Noise.hhc temp/Noise.hhc
# cp Noise.hhp temp/Noise.hhp

# FILES="*.md"
# IMG_FILES="img/*.*"


# echo Converting md to html...

# for f in $FILES
# do
#   echo "$f"
#   # TODO: Stop using pandoc with -s flag, include custom html body and css instead.

#   input="$f"
#   file_name="${input##*/}"
#   file="${file_name%.*}"

#   pandoc -s "$f" -o "temp/${f%.*}" --metadata title="Noise Extension - $file"
#   # sed -i "s|.md|.html|g" "temp/${f%.*}.html"
#   # cat "temp/${f%.*}.html" | awk '/<a href=".{1,}#/ {  }'
#   echo "${f%.*}" >> temp/Noise.hhp
# done

# # TODO FIX THIS
# for f in $IMG_FILES
# do
#   echo "$f"

#   ls
#   cp -T -r "$f" "temp/${f}" 

#   echo "$f" >> temp/Noise.hhp
# done


# cd temp

# echo
# echo Running compiler...

# chmcmd Noise.hhp


# cd ..


# Add a new line at the end
echo