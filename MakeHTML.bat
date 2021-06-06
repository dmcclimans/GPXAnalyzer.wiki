copy /Y Images\*.* Output\Images\
pandoc --standalone -f gfm -M document-css=false^
 --include-in-header %AppData%\Pandoc\PandocSansSerif.css^
 --metadata title="How to merge Tempo Disc sensor data into GPX files"^
 -o "Output\How to merge Tempo Disc sensor data into GPX files.html"^
 "How to merge Tempo Disc sensor data into GPX files.md"
pandoc --standalone -f gfm -M document-css=false^
 --include-in-header %AppData%\Pandoc\PandocSansSerif.css^
 --metadata title="GPS Elevation Data"^
 -o "Output\GPS Elevation Data.html"^
 "GPS Elevation Data.md"
pandoc --standalone -f gfm -M document-css=false^
 --include-in-header %AppData%\Pandoc\PandocSansSerif.css^
 --metadata title="Release Procedure"^
 -o "Output\Release Procedure.html"^
 "Release Procedure.md"
@pause
