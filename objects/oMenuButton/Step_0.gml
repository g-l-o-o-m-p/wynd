if instance_exists(host)
{
    if instance_place(x, y, oCursor)
    {
        hover = true
    }
    else 
    {
    	hover = false
    }
    
    bigness += (size - bigness) * 0.5 * t()
    
    if hover = true
    {
        size = 1.2
        
        if mouse_check_button_pressed(mb_left)
        {
            if global.money >= branch + 1
            {
                if branch > 0
                {
                    if array_get(turret.upgrades, branch) = -1
                    {
                        if array_get(turret.upgrades, branch - 1) = uId
                        {
                            array_set(turret.upgrades, branch, uId)
                            global.money -= branch + 1
                        }
                        else
                        {
                            if uId > 0
                            {
                                if array_get(turret.upgrades, branch - 1) = uId - 1
                                {
                                    array_set(turret.upgrades, branch, uId)
                                    global.money -= branch + 1
                                }
                            }
                        }
                    }
                }
                else 
                {
                	if array_get(turret.upgrades, 0) = -1
                    {
                        array_set(turret.upgrades, 0, uId)
                        global.money -= branch + 1
                    }
                }
            }
        }
        
        if mouse_check_button_pressed(mb_right)
        {
            if branch < 2
            {
                if array_get(turret.upgrades, branch + 1) = -1
                {
                    array_set(turret.upgrades, branch, -1)
                    
                    global.money += branch + 1
                }
            }
            else 
            {
            	if array_get(turret.upgrades, branch) = uId
                {
                    array_set(turret.upgrades, branch, -1)
                    
                    global.money += branch + 1
                }
            }
        }
    }
    else 
    {
    	size = 1
    }
}
else 
{
	instance_destroy(id)
}
