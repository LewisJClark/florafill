COL_BLACK = { 0, 0, 0, 255 }
COL_BLACK_TRANSPARENT = { 0, 0, 0, 128 }
COL_WHITE = { 255, 255, 255, 255 }
COL_BACKGROUND = { 24, 20, 37, 255 }
COL_GOLD = { 254, 174, 52, 255 }
COL_BLUE = { 0, 149, 233, 255 }
COL_GREEN = { 99, 199, 77, 255 }
COL_DARK_GREEN = { 25, 60, 62, 255 }
COL_RED = { 228, 59, 68, 255 }

FNT_QUAVER = Imp.create_font("assets/quaver.ttf", 8);

TEX_SPRITES = Imp.create_texture("assets/sprites.png");

NPATCH_BUTTON_NORMAL = Imp.create_npatch(TEX_SPRITES, 48, 0, 16, 16, 2, 2, 2, 2)
NPATCH_BUTTON_HOVERED = Imp.create_npatch(TEX_SPRITES, 64, 0, 16, 16, 2, 2, 2, 2)
NPATCH_BUTTON_PRESSED = Imp.create_npatch(TEX_SPRITES, 80, 0, 16, 16, 2, 2, 2, 2)
NPATCH_TEXTBOX = Imp.create_npatch(TEX_SPRITES, 96, 0, 16, 16, 2, 2, 2, 2)
NPATCH_LEAF_BORDER = Imp.create_npatch(TEX_SPRITES, 112, 0, 48, 48, 16, 16, 16, 16)

SPR_CURSOR_NORMAL = Imp.create_sprite(TEX_SPRITES, 0, 0, 16, 16, 16, 16, 1, 6, 3)
SPR_CURSOR_CLICK = Imp.create_sprite(TEX_SPRITES, 16, 0, 16, 16, 16, 16, 1, 6, 3)
SPR_CURSOR_GRAB = Imp.create_sprite(TEX_SPRITES, 32, 0, 16, 16, 16, 16, 1, 6, 3)
SPR_UI_BORDER = Imp.create_sprite(TEX_SPRITES, 0, 664, 640, 360, 640, 360, 1, 0, 0)
SPR_UI_COIN_ICON = Imp.create_sprite(TEX_SPRITES, 0, 16, 16, 16, 16, 16, 1, 0, 0)
SPR_UI_CUTTING_ICON = Imp.create_sprite(TEX_SPRITES, 16, 16, 16, 16, 16, 16, 1, 0, 0)
SPR_UI_PLUS_ICON = Imp.create_sprite(TEX_SPRITES, 32, 16, 16, 16, 16, 16, 1, 0, 0)
SPR_UI_SHOP_ICON = Imp.create_sprite(TEX_SPRITES, 48, 16, 16, 16, 16, 16, 1, 0, 0)
SPR_UI_STATS_ICON = Imp.create_sprite(TEX_SPRITES, 64, 16, 16, 16, 16, 16, 1, 0, 0)
SPR_UI_SETTINGS_ICON = Imp.create_sprite(TEX_SPRITES, 80, 16, 16, 16, 16, 16, 1, 0, 0)
SPR_VISITOR_BIRD = Imp.create_sprite(TEX_SPRITES, 0, 48, 32, 16, 16, 16, 2, 8, 15)
SPR_VISITOR_CATERPILLAR = Imp.create_sprite(TEX_SPRITES, 32, 48, 32, 16, 16, 16, 2, 8, 15)
SPR_VISITOR_SNAIL = Imp.create_sprite(TEX_SPRITES, 64, 48, 32, 16, 16, 16, 2, 8, 15)
