#!/bin/bash

touch report.pdf
touch photo.jpg
touch image.png
touch pdf.txt
touch archive.rar
touch movie.mp4
touch song.mp3
touch "my file.txt" #space in name
touch myfile  #no extention

echo
ls -R
echo
echo "Linux File Organizer"

# ساخت پوشه ها
mkdir -p Documents
mkdir -p Images
mkdir -p Videos
mkdir -p Music
mkdir -p Archives

echo "Sorting Files..."

# مرتب سازی فایل ها
for file in *
do

    if [ -f "$file" ]
    then

        case "$file" in

            *.doc|*.docx|*.txt|*.pdf)
                mv "$file" Documents/
                ;;

            *.jpg|*.jpeg|*.png|*.gif)
                mv "$file" Images/
                ;;

            *.mp4|*.avi|*.mkv|*.mov)
                mv "$file" Videos/
                ;;

            *.mp3|*.wav|*.ogg|*.flac)
                mv "$file" Music/
                ;;

            *.zip|*.rar|*.tar.gz)
                mv "$file" Archives/
                ;;

        esac

    fi

done

echo 
echo "Organization Completed."
echo 

echo
ls -R
echo

# ------------------------------

echo "Enter filename to move into its own directory:"
read filename

location=$(find . -name "$filename")
#location=$(find . -name "$filename" | head -n 1)

if [ -n "$location" ]
then

    folder="${filename%.*}"

    mkdir "$folder"

    mv "$location" "$folder"

    echo "Moved Successfully."

else

    echo "File Not Found."

fi
echo
ls -R
echo
# ------------------------------

echo "Enter filename to delete:"
read deletefile

location=$(find . -name "$deletefile")

if [ -n "$location" ]
then

    rm "$location"

    echo "Deleted."

else

    echo "File Not Found."

fi
echo
ls -R
echo
# ------------------------------

echo "Enter filename to show details:"
read detail

location=$(find . -name "$detail")

if [ -n "$location" ]
then

    ls -lh "$location"

    file "$location"

else

    echo "File Not Found."

fi

echo 
echo "Finished."
