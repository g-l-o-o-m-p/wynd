if global.pause = false
{
    if held = true
    {
        draw_sprite_ext(sDottedLine, 0, x, y, point_distance(x, y, oCursor.x, oCursor.y) / sprite_get_width(sDottedLine), 1, point_direction(x, y, oCursor.x, oCursor.y), c_white, 1)
    }
}

draw_self()