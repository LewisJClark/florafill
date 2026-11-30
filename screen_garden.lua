local garden = {}

---------------------------------------------------------------------------------------------
function garden_enter()

end

---------------------------------------------------------------------------------------------
function garden_leave()

end

---------------------------------------------------------------------------------------------
function garden_tick(dt)
   Imp.draw_begin()
   Imp.draw_clear_color(COL_BACKGROUND)
   Imp.draw_text("Garden", 2, 2, 0)
   Imp.draw_end()
end

---------------------------------------------------------------------------------------------
return {
   name = "Garden",
   enter = garden_enter,
   leave = garden_leave,
   tick = garden_tick
}
