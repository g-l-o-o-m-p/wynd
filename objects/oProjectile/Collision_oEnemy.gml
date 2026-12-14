if global.pause = false
{
    if ds_list_find_index(hit, other.id) = -1
    {
        ds_list_add(hit, other.id)
        enemy_hit(other, dmg, force, direction)
        
        other.burn += burn
        
        pierce -= 1
        
        if pierce = -1
        {
            instance_destroy(id)
        }
        
        on_hit(other.id)
    }
}