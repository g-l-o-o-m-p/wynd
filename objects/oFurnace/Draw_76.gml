if global.pause = false
{
    x = host.x
    y = host.y
    
    if instance_place(x, y, oCursor)
    {
        check = instance_place(x, y, oEnemyHead)
        if check != noone
        {
            if mouse_check_button_released(mb_left)
            {
                instance_destroy(check. id)
                stored += 3
            }
        }
    }
    
    if stored > 0
    {
        if cd > 0
        {
            cd -= t()
        }
        else 
        {
        	cd += 45
            if instance_exists(host)
            {
                if instance_exists(host.output)
                {
                    host.output.energy += 1 
                    stored -= 1
                }
            }
        }
    }
}