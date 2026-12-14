draw_sprite_ext(sprite_index, 2, x, y, 1, 1, 0, c_white, 1)
draw_sprite_ext(sprite_index, 3, x, y, 1, 1, dir, c_white, 1)

xx = x + dcos(dir) * dist
yy = y - dsin(dir) * dist
draw_sprite_ext(sprite_index, image_index, xx, yy, 1, 1, 0, c_white, 1)