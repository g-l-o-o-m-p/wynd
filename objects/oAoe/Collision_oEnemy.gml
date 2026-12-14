if global.pause = false
{
    if other != ignore
    {
        if ds_list_find_index(hit, other.id) = -1
        {
            ds_list_add(hit, other.id)
            enemy_hit(other, dmg, force, point_direction(x, y, other.x, other.y))
            
            other.burn += burn
            
            other.slow += slowing
        }
    }
}