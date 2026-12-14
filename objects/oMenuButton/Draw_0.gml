if rD
{
    draw_line_width(x, y, x + 9, y + 20, 2)
}

if lD
{
    draw_line_width(x, y, x - 9, y + 20, 2)
}

col = 0

if hover = true
{
    col = 1
}
if array_get(turret.upgrades, branch) = uId
{
    col = 2
}

if size = 1.2
{
    
    instance_create_layer(oCursor.x, oCursor.y + 8, "ui3", oWord, {font : sMiniFont, word : name, col : array_get(turret.colours, 1)})
}

col = array_get(turret.colours, col)

draw_sprite_ext(sprite_index, image_index, x, y, bigness, bigness, image_angle, col, 1)