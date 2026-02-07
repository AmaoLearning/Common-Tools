TARGET_DIR="$1"

echo "Entering directory: $TARGET_DIR"
cd "$TARGET_DIR" || exit

for file in *; do
    if [ -f "$file" ]; then
        case "$file" in
            *.tar.gz|*.tgz)
                echo "Extracting from tar.gz: $file"
                tar xzf "$file"
                ;;
            *.tar)
                echo "Extracting from tar: $file"
                tar xf "$file"
                ;;
            *.zip)
                echo "Extracting from zip: $file"
                unzip -o "$file"
                ;;
            *.7z)
                echo "Extracting from 7z: $file"
                7z x "$file"
                ;;
            *)
                ;;
        esac
    fi
done

echo "Done"
