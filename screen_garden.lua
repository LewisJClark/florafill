local garden = {
   coin_box = {
      x = 8, y = 8,
      w = 64, h = 16,
      text_color = COL_GOLD,
      icon = SPR_UI_COIN_ICON
   },
   cuttings_box = {
      x = 76, y = 8,
      w = 64, h = 16,
      text_color = COL_GREEN,
      icon = SPR_UI_CUTTING_ICON
   },
   cost_box = {
      x = 144, y = 8,
      w = 64, h = 16,
      text_color = COL_WHITE,
      icon = SPR_UI_PLUS_ICON
   },
}

---------------------------------------------------------------------------------------------
function garden_enter()

end

---------------------------------------------------------------------------------------------
function garden_leave()

end

---------------------------------------------------------------------------------------------
function garden_tick(dt)

   if Ui.update_element_hover_time(garden.coin_box, dt) > 0.5 then
      Ui.set_hover_text("Visitors to your garden will give you coins!\nThey can be spent on unlocking new plants.\n\nThe coins can, not the visitors...")
   end
   if Ui.update_element_hover_time(garden.cuttings_box, dt) > 0.5 then
      Ui.set_hover_text("Destroy weeds to get cuttings.\nPlacing new plants costs cuttings.")
   end
   if Ui.update_element_hover_time(garden.cost_box, dt) > 0.5 then
      Ui.set_hover_text("This is how much your next plant will cost.\nThe more you place, the more they cost!")
   end

   Imp.draw_begin()
   Imp.draw_clear_color(COL_BACKGROUND)
   Imp.draw_npatch(NPATCH_LEAF_BORDER, 0, 0, Game.canvas_w, Game.canvas_h, true)
   Ui.currency_box(garden.coin_box, Game.coins)
   Ui.currency_box(garden.cuttings_box, Game.cuttings)
   Ui.currency_box(garden.cost_box, Game.plant_cost)
   Imp.draw_end()
end

---------------------------------------------------------------------------------------------
return {
   name = "Garden",
   enter = garden_enter,
   leave = garden_leave,
   tick = garden_tick
}
