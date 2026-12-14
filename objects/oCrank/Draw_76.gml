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
            
            if rdy = true
            { 
                if point_direction(x, y, oCursor.x, oCursor.y) - dir > 270
                {
                    rots += 1
                    rdy = false
                    if instance_exists(host.output) {host.output.energy += 1}
                }
                if point_direction(x, y, oCursor.x, oCursor.y) - dir < -270
                {
                    rots -= 1
                    rdy = false
                    if instance_exists(host.output) {host.output.energy += 1}
                }
            }
            else 
            {
            	if dir < 180
                {
                    if point_direction(x, y, oCursor.x, oCursor.y) > 180
                    {
                        if point_direction(x, y, oCursor.x, oCursor.y) < 250
                        {
                            rdy = true
                        }
                    }
                }
                
                if dir > 180
                {
                    if point_direction(x, y, oCursor.x, oCursor.y) < 180
                    {
                        if point_direction(x, y, oCursor.x, oCursor.y) > 110
                        {
                            rdy = true
                        }
                    }
                }
            }
            
            dir = point_direction(x, y, oCursor.x, oCursor.y)
        }
    }
    else 
    {
    	if instance_place(x + dcos(dir) * dist, y - dsin(dir) * dist, oCursor)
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