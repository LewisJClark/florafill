local main_menu = {
   play_button = {
      x = (Game.BASE_WIDTH / 2) - 64,
      y = (Game.BASE_HEIGHT / 2) + 64,
      w = 128,
      h = 16,
      text = "Play",
      center_text = true
   },
   settings_button = {
      x = (Game.BASE_WIDTH / 2) - 64,
      y = (Game.BASE_HEIGHT / 2) + 88,
      w = 128,
      h = 16,
      text = "Settings",
      center_text = true
   },
   quit_button = {
      x = (Game.BASE_WIDTH / 2) - 64,
      y = (Game.BASE_HEIGHT / 2) + 112,
      w = 128,
      h = 16,
      text = "Quit",
      center_text = true
   },
}

---------------------------------------------------------------------------------------------
function main_menu_enter()

end

---------------------------------------------------------------------------------------------
function main_menu_leave()

end

---------------------------------------------------------------------------------------------
function main_menu_tick(dt)
   Imp.draw_begin()
   Imp.draw_clear_color(COL_BACKGROUND)

   if Ui.button(main_menu.play_button) then
      Imp.log(Imp.log_level.INFO, "Play pressed!")
   end
   if Ui.button(main_menu.settings_button) then
      Imp.log(Imp.log_level.INFO, "Settings pressed!")
   end
   if Ui.button(main_menu.quit_button) then
      Imp.quit()
   end

   Imp.draw_end()
end

---------------------------------------------------------------------------------------------
return {
   name = "Main Menu",
   enter = main_menu_enter,
   leave = main_menu_leave,
   tick = main_menu_tick
}
