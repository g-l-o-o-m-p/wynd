draw_sprite_ext(sCable, 0, x, y, (point_distance(x, y, xx, yy) - width) / sprite_get_width(sCable), 1, point_direction(x, y, xx, yy), c_white, 1)
instance_destroy(id)