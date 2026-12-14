if global.pause = false
{
    if colide
    {
        if other.colide
        {
            add_force(id, point_direction(other.x, other.y, x, y), move * 5)
        }
    }
}