pandoc -f gfm --highlight-style=tango --pdf-engine=lualatex --dpi=150^
 --lua-filter=imagesize.lua --lua-filter=imagealign.lua^
 --include-in-header="%AppData%/Pandoc/inlinecode.tex"^
 --include-before-body="%AppData%/Pandoc/raggedright.tex"^
 --include-before-body="%AppData%/Pandoc/nohyphenation.tex"^
 --variable=papersize:letter --variable=geometry:margin=0.75in^
 --variable=colorlinks:true --metadata=mainfont:LatinModernSans^
 --metadata title="How to merge Tempo Disc sensor data into GPX files"^
 -o "Output\How to merge Tempo Disc sensor data into GPX files.pdf"^
 "How to merge Tempo Disc sensor data into GPX files.md"
pandoc -f gfm --highlight-style=tango --pdf-engine=lualatex --dpi=150^
 --lua-filter=imagesize.lua --lua-filter=imagealign.lua^
 --include-in-header="%AppData%/Pandoc/inlinecode.tex"^
 --include-before-body="%AppData%/Pandoc/raggedright.tex"^
 --include-before-body="%AppData%/Pandoc/nohyphenation.tex"^
 --variable=papersize:letter --variable=geometry:margin=0.75in^
 --variable=colorlinks:true --metadata=mainfont:LatinModernSans^
 --metadata title="GPS Elevation Data"^
 -o "Output\GPS Elevation Data.pdf"^
 "GPS Elevation Data.md"
pandoc -f gfm --highlight-style=tango --pdf-engine=lualatex --dpi=150^
 --lua-filter=imagesize.lua --lua-filter=imagealign.lua^
 --include-in-header="%AppData%/Pandoc/inlinecode.tex"^
 --include-before-body="%AppData%/Pandoc/raggedright.tex"^
 --include-before-body="%AppData%/Pandoc/nohyphenation.tex"^
 --variable=papersize:letter --variable=geometry:margin=0.75in^
 --variable=colorlinks:true --metadata=mainfont:LatinModernSans^
 --metadata title="Release Procedure"^
 -o "Output\Release Procedure.pdf"^
 "Release Procedure.md"
@Pause
