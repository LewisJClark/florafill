Ui = {}

---------------------------------------------------------------------------------------------
local function element_contains(e, x, y)
   return x >= e.x and x < (e.x + e.w) and y >= e.y and y < (e.y + e.h)
end

---------------------------------------------------------------------------------------------
function Ui.update_element_hover_time(e, dt)
   if element_contains(e, Game.mouse_x, Game.mouse_y) then
      if e.hover_time == nil then e.hover_time = 0 end
      e.hover_time = e.hover_time + dt
   else
      e.hover_time = 0
   end
   return e.hover_time
end

---------------------------------------------------------------------------------------------
function Ui.button(e)
   local result = false

   -- Logic.
   if element_contains(e, Game.mouse_x, Game.mouse_y) then
      e.hovered = true
      if Imp.input_down(INP_CONFIRM) then
         e.pressed = true
      else
         e.pressed = false
      end
      if Imp.input_released(INP_CONFIRM) then
         result = true
      end
   else
      e.hovered = false
      e.pressed = false
   end

   -- Drawing.
   if e.pressed then
      Imp.draw_npatch(NPATCH_BUTTON_PRESSED, e.x, e.y, e.w, e.h, false)
   elseif e.hovered then
      Imp.draw_npatch(NPATCH_BUTTON_HOVERED, e.x, e.y, e.w, e.h, false)
   else
      Imp.draw_npatch(NPATCH_BUTTON_NORMAL, e.x, e.y, e.w, e.h, false)
   end

   if e.center_text then
      local tx, ty = Imp.font_measure_text(FNT_QUAVER, e.text, 0)
      Imp.draw_text(
         e.text,
         math.round((e.x + (e.w / 2)) - (tx / 2)),
         math.round((e.y + (e.h / 2)) - (ty / 2)),
         0
      )
   else
      Imp.draw_text(e.text, e.x + 3, e.y + 4, 0)
   end

   return result
end

---------------------------------------------------------------------------------------------
function Ui.icon_button(e)
   local result = false

   -- Logic.
   if element_contains(e, Game.mouse_x, Game.mouse_y) then
      e.hovered = true
      if Imp.input_down(INP_CONFIRM) then
         e.pressed = true
      else
         e.pressed = false
      end
      if Imp.input_released(INP_CONFIRM) then
         result = true
      end
   else
      e.hovered = false
      e.pressed = false
   end

   -- Drawing.
   if e.pressed then
      Imp.draw_npatch(NPATCH_BUTTON_PRESSED, e.x, e.y, e.w, e.h, false)
   elseif e.hovered then
      Imp.draw_npatch(NPATCH_BUTTON_HOVERED, e.x, e.y, e.w, e.h, false)
   else
      Imp.draw_npatch(NPATCH_BUTTON_NORMAL, e.x, e.y, e.w, e.h, false)
   end

   Imp.draw_sprite(e.icon, 0, e.x, e.y, 1, 1, 0)
   if e.text then
      Imp.draw_text(e.text, e.x + 18, e.y + 4, 0)
   end

   return result
end

---------------------------------------------------------------------------------------------
function Ui.set_hover_text(text)
   if Game.hover_text.text ~= text then
      Game.hover_text.text = text
      Game.hover_text.width, Game.hover_text.height = Imp.font_measure_text(FNT_QUAVER, text, 0)
   end
end

---------------------------------------------------------------------------------------------
function Ui.clear_hover_text()
   Game.hover_text.text = nil
   Game.hover_text.width = nil
   Game.hover_text.height = nil
end

---------------------------------------------------------------------------------------------
function Ui.currency_box(e, value)
   Imp.draw_set_color(COL_BLACK_TRANSPARENT)
   Imp.draw_npatch(NPATCH_TEXTBOX, e.x + 4, e.y + 4, e.w, e.h, false)
   Imp.draw_set_color(COL_WHITE)
   Imp.draw_npatch(NPATCH_TEXTBOX, e.x, e.y, e.w, e.h, false)
   Imp.draw_sprite(e.icon, 0, e.x, e.y - 1, 1, 1, 0)
   Imp.draw_set_color(e.text_color)
   Imp.draw_text(""..value, e.x + 14, e.y + 4, 0)
   Imp.draw_set_color(COL_WHITE)
end

---------------------------------------------------------------------------------------------
function Ui.hover_text()
   local box_w = Game.hover_text.width + 12
   local box_h = Game.hover_text.height + 12

   local draw_x = Game.mouse_x - box_w
   if draw_x < 0 then draw_x = Game.mouse_x end

   local draw_y = Game.mouse_y - box_h
   if draw_y < 0 then draw_y = Game.mouse_y end

   Imp.draw_set_color(COL_BLACK_TRANSPARENT)
   Imp.draw_npatch(NPATCH_TEXTBOX, draw_x + 6, draw_y + 6, box_w, box_h, false)
   Imp.draw_set_color(COL_WHITE)
   Imp.draw_npatch(NPATCH_TEXTBOX, draw_x, draw_y, box_w, box_h, false)
   Imp.draw_text(Game.hover_text.text, draw_x + 6, draw_y + 6, 0)
end
