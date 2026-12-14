draw_sprite(sBigHealthBar, 1, camera_get_view_x(view_camera[0]) + 1, camera_get_view_y(view_camera[0]) + 1)
draw_sprite_ext(sBigHealthBar, 0, camera_get_view_x(view_camera[0]) + 1, camera_get_view_y(view_camera[0]) + 1, oBigCrank.hp / 50, 1, 0, c_white, 1)

draw_word_c("$:" + string(global.money), camera_get_view_x(view_camera[0]) + 1,  camera_get_view_y(view_camera[0]) + 11, sMiniFont, #ffba2e, 1, 0, 1)
draw_sprite(sMoney, 1, camera_get_view_x(view_camera[0]) + 4, camera_get_view_y(view_camera[0]) + 14)