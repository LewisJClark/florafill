require("constants")
require("utils")
require("inventory")

Game = {


   debug = false,

   canvas_w = BASE_WIDTH,
   canvas_h = BASE_HEIGHT,

   mouse_x = 0,
   mouse_y = 0,
   hover_text = {
      text = nil,
      width = nil,
      height = nil
   },

   screens = {},
   screen = nil,

   -- Gameplay stuff.
   -- This is all the stuff that needs serializing.
   coins = 0,
   inventory = require("inventory")
}

---------------------------------------------------------------------------------------------
function _load()
   Imp.window_set_title("Florafill")
   Imp.window_set_target_fps(144)
   Imp.window_set_size(BASE_WIDTH, BASE_HEIGHT)
   Imp.window_canvas_set_size(BASE_WIDTH, BASE_HEIGHT)
   Imp.input_hide_mouse()
   Imp.fs_enable_hot_reload()

   require("assets")
   require("inputs")
   require("ui")
   require("entities.ent_visitor")

   Game.screens.main_menu = Imp.fs_hot_require("screens.screen_main_menu")
   Game.screens.garden = Imp.fs_hot_require("screens.screen_garden")
   Game.screen = "main_menu"

   Imp.draw_set_font(FNT_QUAVER)

   Game.screens[Game.screen].enter()
end

---------------------------------------------------------------------------------------------
function _tick(dt)
   Game.screens.garden = Imp.fs_hot_require("screens.screen_garden")

   local mx, my = Imp.input_get_mouse_pos()
   Game.mouse_x, Game.mouse_y = mx, my

   Ui.clear_hover_text()

   Game.screens[Game.screen].tick(dt)

   Imp.draw_begin()

   if Game.hover_text.text then
      Ui.hover_text()
   end

   if Imp.input_down(INP_CONFIRM) then
      Imp.draw_set_color(COL_BLACK_TRANSPARENT)
      Imp.draw_sprite(SPR_CURSOR_CLICK, 0, mx + 2, my + 2, 1, 1, 0)
      Imp.draw_set_color(COL_WHITE)
      Imp.draw_sprite(SPR_CURSOR_CLICK, 0, mx, my, 1, 1, 0)
   else
      Imp.draw_set_color(COL_BLACK_TRANSPARENT)
      Imp.draw_sprite(SPR_CURSOR_NORMAL, 0, mx + 2, my + 2, 1, 1, 0)
      Imp.draw_set_color(COL_WHITE)
      Imp.draw_sprite(SPR_CURSOR_NORMAL, 0, mx, my, 1, 1, 0)
   end
   Imp.draw_end()

   if Imp.input_pressed(INP_TOGGLE_DEBUG) then
      Game.debug = not Game.debug
   end

   if Game.debug then
      Imp.draw_begin()
      Imp.draw_set_color(COL_BLACK_TRANSPARENT)
      Imp.draw_rect(0, 0, BASE_WIDTH, 16, true)
      Imp.draw_set_color(COL_WHITE)
      Imp.draw_text(""..(math.floor((1 / dt) * 10 + 0.5) / 10), 2, 2, 0)
      Imp.draw_end()
   end
end

---------------------------------------------------------------------------------------------
function _quit()
end
