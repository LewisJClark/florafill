---------------------------------------------------------------------------------------------
function visitor_update(v, dt)
   v.sprite_frame = Imp.sprite_animate(v.sprite, v.sprite_frame, v.sprite_speed * dt)
   v.x = v.x + (v.walk_speed * v.dir_x * dt)
   v.y = v.y + (v.walk_speed * v.dir_y * dt)

   if not rect_contains(GARDEN_AREA, v.x, v.y) then

   end
end

---------------------------------------------------------------------------------------------
function visitor_draw(v)
   Imp.draw_sprite(v.sprite, v.sprite_frame, math.round(v.x), math.round(v.y), 1, 1, 0)
end

---------------------------------------------------------------------------------------------
function visitor_create(x, y, params)
   return {
      x = x, y = y,
      sprite = SPR_VISITOR_BIRD,
      sprite_frame = 0,
      sprite_speed = 5,
      sprite_hflip = false,

      money = 5,
      dir_x = params.dir_x or 0,
      dir_y = params.dir_y or 0,
      walk_speed = 32,
   }
end
