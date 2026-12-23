; =============================================================================
; The Oregon Trail (VT369 handheld, Basic Fun, 2017) - disassembly
;
; Everything is assembled as one module, so labels are shared between banks.
; Bank $3B comes before the fixed banks because ca65 must know the scope that
; Bank3B::label names before the trampolines use it.
; =============================================================================

.setcpu "6502"
.include "macros.inc"
.include "vt369.inc"
.include "ram.inc"
.include "constants.inc"
.include "assets.inc"            ; Map_, Txt_, Tiles_, Sprites_: from the build of assets/

.include "header.s"
.include "prg_data.s"
.include "bank38.s"
.include "bank39.s"
.include "bank3b.s"
.include "bank30.s"
.include "bank31.s"
.include "bank32.s"
.include "bank33.s"
.include "bank34.s"
.include "bank35.s"
.include "bank36.s"
.include "bank37.s"
.include "fixed.s"
