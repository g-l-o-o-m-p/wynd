x = mouse_x
y = mouse_y

if keyboard_check_pressed(ord("F"))
{
	if window_get_fullscreen()
	{
		window_set_fullscreen(false)
	}
	else
	{
		window_set_fullscreen(true)
	}
}

if image_index = 1
{
    if mouse_check_button(mb_left)
    {
        image_index = 4
    }
}

if keyboard_check_pressed(vk_escape)
{
    if global.pause
    {
        global.pause = false
    }
    else 
    {
    	global.pause = true
    }
}

draw_self()

image_index = 1