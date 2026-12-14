check = 0
repeat 9
{
    instance_create_layer(x, y + sprite_height / 2 - 7 - sprite_get_height(upgrades) / 2, "ui2", oMenuButton, {host : id, turret : host, sprite_index : upgrades, uId : check})
    
    check += 1
}