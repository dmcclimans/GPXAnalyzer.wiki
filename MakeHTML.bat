pandoc --standalone -f gfm -M document-css=false^
 --include-in-header %AppData%\Pandoc\PandocSansSerif.css^
 --metadata title="Merge Tempo Disc sensor data into GPX files"^
 -o "Output\Merge Tempo Disc sensor data into GPX files.html"^
 "Merge Tempo Disc sensor data into GPX files.md"
pandoc --standalone -f gfm -M document-css=false^
 --include-in-header %AppData%\Pandoc\PandocSansSerif.css^
 --metadata title="GPS Elevation Data"^
 -o "Output\GPS Elevation Data.html"^
 "GPS Elevation Data.md"
pandoc --standalone -f gfm -M document-css=false^
 --include-in-header %AppData%\Pandoc\PandocSansSerif.css^
 --metadata title="Release Procedure"^
 -o "Output\ReleaseProcedure.html"^
 "ReleaseProcedure.md"
@pause
