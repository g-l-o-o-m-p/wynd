image_angle = direction

x = host.x
y = host.y

if collision_circle(x, y, sprite_width / 2, oCursor, true, true)
{
    oCursor.image_index = 2
    if mouse_check_button_pressed(mb_right)
    {
        if menu = noone
        {
            menu = instance_create_layer(x, y, "ui", oTurretMenu, {host : id, upgrades : skills})
        }
    }
}

if global.pause = false
{
    if cd <= 0
    {
        atk()
    }
    else 
    {
    	cd -= t()
    }
    
    hover = false
    
    if held
    {
        direction = point_direction(x, y, mouse_x, mouse_y)
        
        if mouse_check_button_pressed(mb_right)
        {
            if active
            {
                active = false
            }
            else 
            {
            	active = true
            }
        }
        
        if mouse_check_button(mb_left) = false
        {
            held = false
        }
    }
    else 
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
                hover = true
            }
        }
    }
}

if global.pause = false
{
    if held = true
    {
        draw_sprite_ext(sDottedLine, 0, x, y, point_distance(x, y, oCursor.x, oCursor.y) / sprite_get_width(sDottedLine), 1, point_direction(x, y, oCursor.x, oCursor.y), c_white, 1)
    }
}

step = 0
repeat sprite_get_number(bOutline)
{
    draw_sprite_ext(bOutline, step, x, y - step * 0.5, 1, 1, direction * spin, c_white, 1)
    
    if hover
    {
        draw_sprite_ext(hOutline, step, x, y - step * 0.5, 1, 1, direction, c_white, 1)
    }
    else 
    {
    	draw_sprite_ext(aOutline, step, x, y - step * 0.5, 1, 1, direction, c_white, 1)
    }
    
    
    step += 1
}

step = 0
repeat sprite_get_number(body) + 1
{
    if step < sprite_get_number(body)
    {
        draw_sprite_ext(body, step, x, y - step * 0.5, 1, 1, direction * spin, c_white, 1)
        draw_sprite_ext(attacker, step, x, y - step * 0.5, 1, 1, direction, c_white, 1)
    }
    else 
    {
    	light = 1
        if active
        {
            light = 0
        }
        
        draw_sprite_ext(lighter, light, x, y - (step - 1) * 0.5, 1, 1, direction * spin, c_white, 1)
    }
    
    step += 1
    
}

draw_sprite_ext(sAmmoBar, 0, x - (sprite_get_width(sAmmoBar) / 2), y - (sprite_get_height(body) / 2) - (step * 0.5) - 2 - (sprite_get_height(sAmmoBar) / 2), 1, 1, 0, c_white, 1)
if host.energy > 0
{
    draw_sprite_ext(sAmmoBar, 1, x - (sprite_get_width(sAmmoBar) / 2), y - (sprite_get_height(body) / 2) - (step * 0.5) - 2 - (sprite_get_height(sAmmoBar) / 2), host.energy / maxEnergy, 1, 0, c_white, 1)
}