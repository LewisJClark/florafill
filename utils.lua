---------------------------------------------------------------------------------------------
function math.round(x)
   return math.floor(x + 0.5)
end

---------------------------------------------------------------------------------------------
function rect_contains(r, x, y)
   return x >= r[1] and x < (r[1] + r[3]) and y >= r[2] and y < (r[2] + r[4])
end

---------------------------------------------------------------------------------------------
function swap_screens(new_screen)
   Game.screens[Game.screen].leave()
   Game.screen = new_screen
   Game.screens[Game.screen].enter()
end

---------------------------------------------------------------------------------------------
function timer_create(duration, oneshot)
   return {
      running = true,
      duration = duration,
      remaining = duration,
      oneshot = oneshot
   }
end

---------------------------------------------------------------------------------------------
function timer_tick(timer, dt)
   local result = false

   if timer.running  and timer.remaining > 0 then
      timer.remaining = timer.remaining - dt
      if timer.remaining <= 0 then
         result = true
         if not timer.oneshot then
            timer.remaining = timer.duration
         end
      end
   end

   return result
end
