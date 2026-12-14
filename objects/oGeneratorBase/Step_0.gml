if global.pause = false
{
    image_index = 0
    
    if output != noone
    {
        if point_distance(x, y, output.x, output.y) > cableDist
        {
            add_force(output, point_direction(output.x, output.y, x, y), 0.5 + (point_distance(x, y, output.x, output.y) - cableDist) / 200)
            add_force(id, point_direction(x, y, output.x, output.y), 0.5 + (point_distance(x, y, output.x, output.y) - cableDist) / 200)
        }
    }
    
    if held = true
    {
        add_force(id, point_direction(x, y, oCursor.x, oCursor.y), 0.1 * t())
        
        oCursor.image_index = 3
        
        if mouse_check_button(mb_left) = false
        {
            held = false
        }
    }
    else 
    {
    	if instance_place(x, y, oCursor)
        {
            if child.image_index = 0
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
    
    if holding = true
    {
        oCursor.image_index = 3
        
        if mouse_check_button(mb_right) = false
        {
            holding = false
            
            output = collision_circle(oCursor.x, oCursor.y, 2, oTurretBase, false, true)
        }
    }
    else 
    {
    	if instance_place(x, y, oCursor)
        {
            if mouse_check_button_pressed(mb_right)
            {
                holding = true
            }
            if mouse_check_button(mb_right) = false
            {
                oCursor.image_index = 2
            }
        }
    }
}