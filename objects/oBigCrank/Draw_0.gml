draw_self()

if global.pause = false
{
    image_index = 0
    
    if instance_place(x, y, oCursor)
    {
        image_index = 1
        if instance_number(oEnemy) = 0
        {
            if rot = wave
            {
                if mouse_check_button_pressed(mb_left)
                {
                    enemies = global.wave[wave]
                    wave += 1
                    global.money += 3 + floor(wave / 1.5)
                    
                    if wave = 12
                    {
                        instance_create_layer(camera_get_view_x(view_camera), camera_get_view_y(view_camera), "ui3", oWin)
                    }
                }
            }
        }
    }
    
    rot += (wave - rot) * 0.04 * t()
}

step = 0
repeat sprite_get_number(sBigCrankerOutline)
{
    draw_sprite_ext(sBigCrankerOutline, step, x, y - step * 0.5, 1, 1, 90 - (rot * (360 / 11)), c_white, 1)
    
    step += 1
}

step = 0
repeat sprite_get_number(sBigCranker)
{
    draw_sprite_ext(sBigCranker, step, x, y - step * 0.5, 1, 1, 90 - (rot * (360 / 11)), c_white, 1)
    
    step += 1
}