
#!/bin/bash

SOURCE="$HOME/OrganizerTest"

echo "================================"
echo "       FILE ORGANIZER"
echo "================================"

if [ ! -d "$SOURCE" ]; then
    echo "Source directory does not exist!"
    exit 1
fi

for FILE in "$SOURCE"/*; do
    [ -f "$FILE" ] || continue

    EXT="${FILE##*.}"

    mkdir -p "$SOURCE/$EXT"

    mv "$FILE" "$SOURCE/$EXT/"
done

echo "Files organized successfully!"
echo "Organized directory:"
tree "$SOURCE"

