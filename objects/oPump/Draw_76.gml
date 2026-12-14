if global.pause = false
{
    x = host.x
    y = host.y
    image_index = 0
    
    if held = true
    {
        if mouse_check_button(mb_left) = false
        {
            held = false
        }
        else 
        {
            oCursor.image_index = 3
            
            yy = oCursor.y - y
            
            if yy > 12
            {
                yy = 12
                
                if last != 1
                {
                    if instance_exists(host.output) {host.output.energy += 0.4}
                }
                last = 1
            }
            if yy < -12
            {
                yy = -12
                if last != -1
                {
                    if instance_exists(host.output) {host.output.energy += 0.4}
                }
                last = -1
            }
        }
    }
    else 
    {
    	if instance_place(x, y + yy, oCursor)
        {
            if mouse_check_button_pressed(mb_left)
            {
                held = true
            }
            if mouse_check_button(mb_left) = false
            {
                oCursor.image_index = 2
                image_index = 1
            }
        }
    }
}