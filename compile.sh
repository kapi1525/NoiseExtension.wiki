#!/bin/bash



# Default temp and out directories
OUTPUT_PATH="out"
TEMP_PATH="temp"
PROJECT_PATH=`pwd`

# Create/clear temp and out directories
rm -rf "$TEMP_PATH"
mkdir -p "$TEMP_PATH"

rm -rf "$OUTPUT_PATH"
mkdir -p "$OUTPUT_PATH"

# Copy html help project file to tmep folder
cp Noise.hhp "$TEMP_PATH"



# Create HHC file from _Sidebar.md
echo Converting _Sidebar.md to Noise.hhc
    pandoc "_Sidebar.md" --output "$TEMP_PATH/_Sidebar.hhc" --from=markdown --to=html

    # TODO: Switch to something else that isnt sed

    # Get rid of headers
    sed -i 's;<.*h2>;;g' -r "$TEMP_PATH/_Sidebar.hhc"

    # Convert %20 to spaces
    sed -i 's;%20; ;g' -r "$TEMP_PATH/_Sidebar.hhc"

    # Remove existing ul tags
    sed -i 's;<ul>;;g' -r "$TEMP_PATH/_Sidebar.hhc"
    sed -i 's;</ul>;;g' -r "$TEMP_PATH/_Sidebar.hhc"


    # Convert links to items in table of contents
    # TODO: Make this regex smarter and automaticaly detect links with "#something"
    sed -i 's;<a href="(.*)">(.*)</a>;<OBJECT type="text/sitemap"><param name="Name" value="\2"/><param name="Local" value="\1.html"/></OBJECT>;g' -r -r "$TEMP_PATH/_Sidebar.hhc"

    # Remove close li tags since they should not be closed in hhc or bad things hapen on windows
    sed -i 's;</li>;;g' -r "$TEMP_PATH/_Sidebar.hhc"

    # hhc format exprects capital letters in  LI and UL tags
    sed -i 's;<li>;<LI>;g' -r "$TEMP_PATH/_Sidebar.hhc"

    # Convert details and summary tags to UL
    sed -i 's;<details>;<UL>;g' -r "$TEMP_PATH/_Sidebar.hhc"
    sed -i 's;</details>;</UL>;g' -r "$TEMP_PATH/_Sidebar.hhc"

    sed -i 's;<summary.*>;<LI><OBJECT type="text/sitemap"><param name="Name" value=";g' -r "$TEMP_PATH/_Sidebar.hhc"
    sed -i 's;</summary>;"/></OBJECT>;g' -r "$TEMP_PATH/_Sidebar.hhc"


    # Remove new lines
    (tr --delete '\n' < "$TEMP_PATH/_Sidebar.hhc") > "$TEMP_PATH/__Sidebar.hhc"

    # Reaarange UL and LI                                               TODO: v this                                                                    v and this
    sed -i 's;<UL><LI><OBJECT type="text/sitemap"><param name="Name" value="ACEs"/></OBJECT>;<LI><OBJECT type="text/sitemap"><param name="Name" value="ACEs"/></OBJECT><UL>;g' -r "$TEMP_PATH/__Sidebar.hhc"

    # Create final hhc file
    echo -n '<!DOCTYPE HTML PUBLIC "-//IETF//DTD HTML//EN">' > "$TEMP_PATH/Noise.hhc"
    echo -n '<HTML><HEAD></HEAD><BODY><OBJECT type="text/site properties"><param name="Window Styles" value="0x800025"/></OBJECT>' >> "$TEMP_PATH/Noise.hhc"
    echo -n '<UL><LI><OBJECT type="text/sitemap"><param name="Name" value="Noise"/></OBJECT><UL>' >> "$TEMP_PATH/Noise.hhc"
    cat "$TEMP_PATH/__Sidebar.hhc" >> "$TEMP_PATH/Noise.hhc"
    echo -n '</UL></UL></BODY></HTML>' >> "$TEMP_PATH/Noise.hhc"



# prepare resoruces
    echo
    echo 'Prepareing resources...'
    git clone --single-branch --branch 'master' --depth 1 "https://github.com/kapigames/NoiseExtensionResources" "$TEMP_PATH/res"





# Convert all md files to html using pandoc and put them in output path
echo Converting Markdown files to HTML...

FILES="*.md"

for file_path in $FILES
do
    if [ "$file_path" == "_Sidebar.md" ]
    then
        break
    fi

    file_name="${file_path%.*}"


    echo "    $file_path"
    pandoc "$file_path" --from=markdown --to=html >> "$TEMP_PATH/$file_name.html" --standalone --metadata title-prefix="Noise" --metadata title="$file_name" --metadata date=`date +%d.%m.%Y` --template="template.html"

    # Find and add .html to every link
    sed -i 's;(<a href=".+)(#.*">);\1.html\2;g' -r "$TEMP_PATH/$file_name.html"
    sed -i 's;%20; ;g' -r "$TEMP_PATH/$file_name.html"
    sed -i 's;https://raw.githubusercontent.com/kapigames/NoiseExtensionResources/master/;res/;g' -r "$TEMP_PATH/$file_name.html"

    # Add files to html help project
    echo "$file_name.html" >> "$TEMP_PATH/Noise.hhp"
done



# Add stylesheet
cp "style.css" "$TEMP_PATH/style.css"
echo "style.css" >> "$TEMP_PATH/Noise.hhp"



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



# Add a new line at the end
echo