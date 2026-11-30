---------------------------------------------------------------------------------------------
function math.round(x)
   return math.floor(x + 0.5)
end

---------------------------------------------------------------------------------------------
function swap_screens(new_screen)
   Game.screen.leave()
   Game.screen = new_screen
   Game.screen.enter()
end
