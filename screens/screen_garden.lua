local garden = {
   visitor_timer = timer_create(1, false),

   visitors = {},
   flowers = {},
   decorations = {},

   coin_box = {
      x = Game.canvas_w - 98, y = 2,
      w = 96, h = 16,
      text_color = COL_GOLD,
      icon = SPR_UI_COIN_ICON
   },
   shop_button = {
      x = Game.canvas_w - 98, y = Game.canvas_h - 24,
      w = 16, h = 16,
      center_text = true,
      icon = SPR_UI_SHOP_ICON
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

   if timer_tick(garden.visitor_timer, dt) then
      local v = visitor_create(GARDEN_CENTER.x, 376, { dir_y = -1 })
      garden.visitors[v] = v
   end

   for _,v in pairs(garden.visitors) do visitor_update(v, dt) end

   if Ui.update_element_hover_time(garden.coin_box, dt) > 0.5 then
      Ui.set_hover_text("Coins can be earned by destroying weeds and impressing visitors.\nSpend them in the shop to unlock new tools & upgrades.")
   end
   if Ui.update_element_hover_time(garden.shop_button, dt) > 0.5 then
      Ui.set_hover_text("[S] Shop")
   end

   Imp.draw_begin()
   Imp.draw_clear_color(COL_BACKGROUND)

   for _,v in pairs(garden.visitors) do visitor_draw(v) end

   Imp.draw_set_color(COL_DARK_GREEN)
   Imp.draw_rect(0, 0, 16, Game.canvas_h, true)
   Imp.draw_rect(Game.canvas_w - 96, 0, 96, Game.canvas_h, true)
   Imp.draw_set_color(COL_WHITE)
   Imp.draw_npatch(NPATCH_LEAF_BORDER, 16, 0, Game.canvas_w - 112, Game.canvas_h, true)

   Ui.currency_box(garden.coin_box, Game.coins)
   Imp.draw_npatch(NPATCH_TEXTBOX, Game.canvas_w - 98, 20, 96, Game.canvas_h - 46, false)
   if Ui.icon_button(garden.shop_button) then
      Game.coins = Game.coins + 1
   end

   Imp.draw_end()
end

---------------------------------------------------------------------------------------------
function garden_destroy_visitor(v)
   garden.visitors[v] = nil
end

---------------------------------------------------------------------------------------------
return {
   name = "Garden",
   enter = garden_enter,
   leave = garden_leave,
   tick = garden_tick
}
