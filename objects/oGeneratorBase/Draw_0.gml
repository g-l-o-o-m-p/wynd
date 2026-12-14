if global.pause = false
{
    if held = true
    {
        draw_sprite_ext(sDottedLine, 0, x, y, point_distance(x, y, oCursor.x, oCursor.y) / sprite_get_width(sDottedLine), 1, point_direction(x, y, oCursor.x, oCursor.y), c_white, 1)
    }
    
    if holding = true
    {
        instance_create_layer(x, y, "wires", oWire, {xx : oCursor.x, yy : oCursor.y, width : 0})
    }
}

if output != noone
{
    instance_create_layer(x, y, "wires", oWire, {xx : output.x, yy : output.y, width : (output.sprite_width / 2) - 5})
}

draw_self()