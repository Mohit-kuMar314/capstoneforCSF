
#!/bin/bash

SOURCE="$HOME/DeveloperPortfolio"
BACKUP="$HOME/DeveloperPortfolio_Backup"

echo "================================"
echo "       BACKUP AUTOMATION"
echo "================================"

if [ -d "$SOURCE" ]; then
    mkdir -p "$BACKUP"

    DATE=$(date +%Y%m%d_%H%M%S)

    cp -r "$SOURCE" "$BACKUP/Portfolio_$DATE"

    echo "Backup completed successfully!"
    echo "Backup location: $BACKUP/Portfolio_$DATE"
else
    echo "Source directory does not exist!"
fi
