draw_sprite(sPumpHole, 0, x, y)
draw_sprite_ext(sPumper, 0, x, y, abs(yy) / sprite_get_width(sPumper), 1, point_direction(0, 0, 0, yy), c_white, 1)
draw_sprite_ext(sprite_index, image_index, x, y + yy, 1, 1, 0, c_white, 1)