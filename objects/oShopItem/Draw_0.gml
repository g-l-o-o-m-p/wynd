if instance_exists(host)
{
    x = host.x - host.sprite_width / 2 + 5
    y = host.y - host.sprite_height / 2 + 17 + (sprite_get_height(sMiniFont) + 3) * sId
    
    col = array_get(info, 1)
    
    if global.money >= price
    {
        if collision_rectangle(x, y, x + string_length(name) * sprite_get_width(sMiniFont), y + sprite_get_height(sMiniFont), oCursor, true, true)
        {
            col = array_get(info, 2)
            
            if mouse_check_button_pressed(mb_left)
            {
                if turret
                {
                    instance_create_layer(400, 400, "bases", oTurretBase, {spd : 4, direction : random(360), turret : array_get(info, 4)})
                }
                else
                {
                    instance_create_layer(400, 400, "bases", oGeneratorBase, {spd : 4, direction : random(360), input : array_get(info, 4)})
                }
                
                global.money -= price
            }
        }
    }
    
    draw_word_c(name, x, y, sMiniFont, col, 1, 0, 1)
    draw_word_c("$:" + string(price), host.x + (host.sprite_width / 2) - 26, y, sMiniFont, #ffcc33, 1, 0, 1)
}
else 
{
	instance_destroy(id)
}