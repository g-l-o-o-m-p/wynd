if global.pause = false
{
    spd -= spd * 0.1 * t()
    
    x += dcos(direction) * spd
    y -= dsin(direction) * spd
    
    image_angle += rot * spd
    image_index = 0
    
    if held
    {
        spd = 0
        image_angle = 0
        image_alpha = 1
        
        x = oCursor.x
        y = oCursor.y
        dur = 300
        
        if mouse_check_button(mb_left) = false
        {
            held = false
        }
    }
    else 
    {
    	if instance_place(x, y, oCursor)
        {
            if oCursor.image_index = 1
            {
                if mouse_check_button_pressed(mb_left)
                {
                    held = true
                }
            }
            
            image_index = 1
            oCursor.image_index = 2
        }
        
        image_alpha = dur / 60
        
        dur -= t()
        
        if dur <= 0
        {
            instance_destroy(id)
        }
    }
}