if global.pause = false 
{
    if burn >= 1
    {
        if burnCd <= 0
        {
            burn -= 1
            burnCd += 40
            
            enemy_hit(id, 1, 0, 0)
            
            repeat random_range(5, 10) 
            {
            	instance_create_layer(x, y, "Instances", oSpark, {direction : random(360), col : #ff8822, spd : random_range(6, 9), decel : 0.2})
            }
        }
        else 
        {
        	burnCd -= t()
        }
    }
    
    if slow >= 1
    {
        if slowCd <= 0
        {
            slow -= 1
            slowCd += 40
        }
        else 
        {
        	slowCd -= t()
        }
    }
    
    if spd > 0.2
    {
        sprite_index = moving
        image_speed = spd
    }
    else 
    {
    	sprite_index = idle
    }
    
    if hit > 0
    {
        hit -= t()
        sprite_index = hurt
    }
    else 
    {
    	if point_distance(x, y, goal.x, goal.y) > 110
        {
            if slow >= 1
            {
                add_force(id, point_direction(x, y, goal.x, goal.y), move * 2 * t())
            }
            else 
            {
            	add_force(id, point_direction(x, y, goal.x, goal.y), move * t())
            }
        }
        else 
        {
        	if cd > 0
            {
                cd -= t()
            }
            else 
            {
            	cd += 100
                
                instance_create_layer(x, y, "instances", oSpark_1, {direction : point_direction(x, y, 400, 400)})
            }
        }
        
        
        if goal.x - x < 0
        {
            point = -1
        }
        else 
        {
        	point = 1
        }
    }
    
    flip += (point - flip) * 0.1 * t()
}
else 
{
	image_speed = 0
}

if hp > 0
{
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale * flip, image_yscale, image_angle, c_white, 1)
    
    if hp != maxHp
    {
        draw_sprite_ext(sHealthBar, 1, x - (sprite_get_width(sHealthBar) / 2), y - 2 - (sprite_height / 2) - (sprite_get_height(sHealthBar) / 2), 1, 0.8, 0, c_white, 1)
        draw_sprite_ext(sHealthBar, 0, x - (sprite_get_width(sHealthBar) / 2), y - 2 - (sprite_height / 2) - (sprite_get_height(sHealthBar) / 2), hp / maxHp, 1, 0, c_white, 1)
    }
    
    if hit <= 0
    {
        draw_sprite_ext(sEnemyPath, 0, x, y, (point_distance(x, y, goal.x, goal.y) - 25) / sprite_get_width(sEnemyPath), 1, point_direction(x, y, goal.x, goal.y), c_white, 1)
    }
}
else 
{
	instance_destroy(id)
}