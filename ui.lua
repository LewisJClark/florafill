Ui = {}

---------------------------------------------------------------------------------------------
local function element_contains(e, x, y)
   return x >= e.x and x < (e.x + e.w) and y >= e.y and y < (e.y + e.h)
end

---------------------------------------------------------------------------------------------
function Ui.button(e)
   local result = false
   local mx, my = Imp.input_get_mouse_pos()

   -- Logic.
   if element_contains(e, mx, my) then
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
