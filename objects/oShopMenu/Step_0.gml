if mouse_check_button_pressed(mb_left)
{
    if instance_place(x, y, oCursor) {} else 
    {
    	instance_destroy(id)
    }
    
    xx = x + (sprite_width / 2) - 8
    yy = y - (sprite_height / 2) + 8
    
    if collision_rectangle(xx - 3, yy - 4, xx + 4, yy + 3, oCursor, false, false) != noone
    {
        instance_destroy(id)
    }
}