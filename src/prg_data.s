; Graphics, tile maps and text. tools/assets.py builds both files from assets/;
; tools/layout.py lists what lies where (docs/rom_map.md explains it).
.segment "DATA0"                        ; banks $00-$2F
.incbin "data0.bin"
.segment "DATA1"                        ; banks $40-$7F
.incbin "data1.bin"
