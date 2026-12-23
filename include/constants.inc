; =============================================================================
; Constants
; =============================================================================

; ---- screenId: entries of ScreenTable --------------------------------------
SCR_TITLE               = $00
SCR_TOP_TEN             = $01
SCR_POINTS_PEOPLE       = $02
SCR_POINTS_ITEMS        = $03
SCR_MENU                = $04
SCR_MATT_STORE          = $05
SCR_MATT_OXEN           = $06
SCR_MATT_FOOD           = $07
SCR_MATT_CLOTHING       = $08
SCR_MATT_AMMO           = $09
SCR_MATT_PARTS          = $0A
SCR_TRADE               = $0B
SCR_SUPPLIES            = $0C
SCR_MAP_LEFT            = $0D
SCR_MAP_RIGHT           = $0E
SCR_GRASSLAND           = $0F
SCR_MOUNTAINS           = $10
SCR_WAGON_PARTY         = $11
SCR_RIVER_CROSSING      = $12
SCR_TOMBSTONE           = $13
SCR_ARRIVAL             = $14
SCR_ARRIVAL2            = $15
SCR_HUNT_HELP           = $16
SCR_HUNT                = $17
SCR_HUNT_RESULT         = $18
SCR_COLUMBIA            = $19
SCR_COLUMBIA2           = $1A
SCR_RAFT                = $1B
SCR_BOOT                = $1C
SCR_TEST                = $1D
SCR_INDEPENDENCE        = $1E
SCR_KANSAS_RIVER        = $1F
SCR_BIG_BLUE_RIVER      = $20
SCR_FORT_KEARNEY        = $21
SCR_CHIMNEY_ROCK        = $22
SCR_FORT_LARAMIE        = $23
SCR_INDEPENDENCE_ROCK   = $24
SCR_SOUTH_PASS          = $25
SCR_GREEN_RIVER         = $26
SCR_FORT_BRIDGER        = $27
SCR_SODA_SPRINGS        = $28
SCR_FORT_HALL           = $29
SCR_SNAKE_RIVER         = $2A
SCR_FORT_BOISE          = $2B
SCR_BLUE_MOUNTAINS      = $2C
SCR_FORT_WALLA_WALLA    = $2D
SCR_THE_DALLES          = $2E
SCR_STORE_INDEPENDENCE  = $2F
SCR_STORE_FORT_KEARNEY  = $30
SCR_STORE_FORT_LARAMIE  = $31
SCR_STORE_FORT_BRIDGER  = $32
SCR_STORE_FORT_HALL     = $33
SCR_STORE_FORT_BOISE    = $34
SCR_STORE_FORT_WALLA_WALLA= $35

; ---- mode ------------------------------------------------------------------
MODE_SETUP              = $00
MODE_TRAIL              = $01
MODE_LANDMARK           = $02
MODE_SIZEUP             = $03
MODE_HUNT               = $04
MODE_COLUMBIA           = $05
MODE_TEST               = $06

; ---- msgGroup: entries of MsgDirectory -------------------------------------
MSG_TITLE               = $00
MSG_LEARN               = $01
MSG_TOP_TEN_LIST        = $02
MSG_POINTS              = $03
MSG_CONTINUE            = $04
MSG_OCCUPATION          = $05
MSG_OCCUPATION_HELP     = $06
MSG_START_MONTH         = $07
MSG_START_MONTH_HELP    = $08
MSG_BEFORE_LEAVING      = $09
MSG_MATT                = $0A
MSG_MATT_STORE          = $0B
MSG_ENTER_12            = $0C
MSG_ENTER_13            = $0D
MSG_SUPPLIES            = $0E
MSG_PACE                = $0F
MSG_RATIONS             = $10
MSG_FORT_STORE          = $11
MSG_TRADE               = $12
MSG_NAMES               = $13
MSG_RIVER               = $14
MSG_TOMBSTONE           = $15
MSG_ARRIVAL             = $16
MSG_FORK                = $17
MSG_QUIT                = $18
MSG_MUST_TRADE          = $19
MSG_HUNT                = $1A
MSG_LANDMARK            = $2C
MSG_TEST                = $2D

; ---- sprite sets -----------------------------------------------------------
SPR_CURSOR              = $00
SPR_DIGIT               = $01
SPR_MATT                = $02
SPR_TEN                 = $03
SPR_WAGON               = $04
SPR_SCENERY             = $05
SPR_RIVER               = $06
SPR_HUNTER              = $07
SPR_ANIMAL              = $08
SPR_MAP                 = $09
SPR_RAFT                = $0A
SPR_TEST                = $0B
SPR_POINTER             = $0C
SPR_KEYBOARD            = $0D
OBJ_OFF                 = $FF     ; object not shown

; ---- PlaySound: commands of the sound chip -------------------------------------
; Named after where the game uses them (docs/sound.md).
SND_STOP                = $00
SND_TUNE_CHIMNEY_ROCK   = $01
SND_TUNE_SOUTH_PASS     = $02
SND_TUNE_RIVER          = $03     ; river crossings and other landmarks
SND_TUNE_BLUE_MOUNTAINS = $04
SND_TUNE_SODA_SPRINGS   = $05
SND_TUNE_FORT           = $06
SND_ARRIVAL             = $07
SND_TUNE_IND_ROCK       = $08
SND_TUNE_INDEPENDENCE   = $09     ; also the factory test
SND_CURSOR              = $0A
SND_ENTER               = $0B
SND_SHOT                = $0C
SND_WAGON               = $0D     ; travelling in dry weather
SND_BREAK               = $0F     ; broken wagon part
SND_RIVER               = $11
SND_ACCIDENT            = $12
SND_RAIN                = $13
SND_THUNDER             = $14
SND_SNOW                = $15
SND_LOOP                = $20     ; added for tunes and background noise
SND_POWEROFF            = $80
