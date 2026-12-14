global.pause = true

x = camera_get_view_x(view_camera)
y = camera_get_view_y(view_camera)

draw_word("you Win!!!!!!!!", camera_get_view_x(view_camera) + 240, camera_get_view_y(view_camera) + 135, sFont, #ffffee, 2, 0, 1)
draw_word("restart", camera_get_view_x(view_camera) + 240, camera_get_view_y(view_camera) + 200, sFont, #cdcabc, 1, 0, 1)
draw_word("quit", camera_get_view_x(view_camera) + 240, camera_get_view_y(view_camera) + 230, sFont, #dd4343, 1, 0, 1)

if mouse_check_button_pressed(mb_left)
{
    if collision_rectangle(x + 120, y + 190, x + 360, y + 210, oCursor, true, true)
    {
        game_restart()
        
        global.pause = false
        global.time = 1
        global.money = 3
    }
    if collision_rectangle(x + 120, y + 220, x + 360, y + 240, oCursor, true, true)
    {
        game_end()
    }
}