
#!/bin/bash

#Establish the location of the saved files for review
TARGET_DIR="$HOME/Downloads/save"

# Ensure we are in the right place
cd "$HOME/Downloads" || exit

# Create directories
mkdir -p "$TARGET_DIR"/{docs,pics,videos,music,archives}
echo "Cleaning up Downloads folder..."

#Move documents, photos, videos, music, and archives to their respective subdirectories
for file in *.pdf *.docx *.xlsx *.csv *.html *.ics; do
    [ ! -f "$file" ] || mv --interactive "$file" "$TARGET_DIR"/docs
done
for file in *.jpg *.jpeg *.png *.gif *.webp *.svg; do
    [ ! -f "$file" ] || mv --interactive "$file" "$TARGET_DIR"/pics
done
for file in *.mp4 *.mkv *.mov; do
    [ ! -f "$file" ] || mv --interactive "$file" "$TARGET_DIR"/videos
done
for file in *.mp3 *.flac; do
    [ ! -f "$file" ] || mv --interactive "$file" "$TARGET_DIR"/music
done
for file in *.zip *.tar.* *.7z; do
    [ ! -f "$file" ] || mv "$file" "$TARGET_DIR"/archives
done

#Delete unwanted image files, checksums, and applications

#for file in *.iso *.img *.img.gz *.ova; do
#    rm -f "$file"
#done
#for file in *.CHECKSUM *.md5 *.sha256 *.sha256sum; do
#    rm -f "$file"
#done
#for file in *.AppImage *.bin *.deb; do
#    rm -f "$file"
#done

echo "Downloads folder cleaned!"
