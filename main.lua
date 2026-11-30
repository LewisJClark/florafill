require("utils")

Game = {
   BASE_WIDTH = 640,
   BASE_HEIGHT = 320,

   debug = false,

   screens = {},
   screen = nil
}

---------------------------------------------------------------------------------------------
function _load()
   Imp.window_set_title("Florafill");
   Imp.window_set_target_fps(60);
   Imp.window_set_size(Game.BASE_WIDTH, Game.BASE_HEIGHT);
   Imp.window_canvas_set_size(Game.BASE_WIDTH, Game.BASE_HEIGHT);
   Imp.input_hide_mouse()

   require("assets")
   require("inputs")
   require("ui")

   Game.screens.main_menu = require("screen_main_menu")
   Game.screens.garden = require("screen_garden")
   Game.screen = Game.screens.main_menu

   Imp.draw_set_font(FNT_QUAVER)

   Game.screen.enter()
end

---------------------------------------------------------------------------------------------
function _tick(dt)
   local mx, my = Imp.input_get_mouse_pos()

   Game.screen.tick(dt)

   Imp.draw_begin()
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
      Imp.draw_rect(0, 0, Game.BASE_WIDTH, 16, true)
      Imp.draw_set_color(COL_WHITE)
      Imp.draw_text(""..(math.floor((1 / dt) * 10 + 0.5) / 10), 2, 2, 0)
      Imp.draw_end()
   end
end

---------------------------------------------------------------------------------------------
function _quit()
end
