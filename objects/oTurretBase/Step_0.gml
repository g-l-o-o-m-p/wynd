if global.pause = false
{
    image_index = 0
    
    if energy > child.maxEnergy
    {
        energy = child.maxEnergy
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
    	if child.hover = false
        {
            if child.held = false
            {
                if instance_place(x, y, oCursor)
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
    }
}