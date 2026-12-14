event_inherited();

if global.pause = false
{
    spd += inc
    inc += inc * (t() * 0.1)
    
    if u3 = 0
    {
        ds_list_destroy(pointer)
        pointer = ds_list_create()
        collision_circle_list(x + dcos(direction) * 20, y - dsin(direction) * 20, 55, oEnemy, false, true, pointer, true)
        
        check = 0
        repeat ds_list_size(pointer)
        {
        	bnc = ds_list_find_value(pointer, check)
            if point_direction(x, y, bnc.x, bnc.y) - direction < 40
            {
                if point_direction(x, y, bnc.x, bnc.y) - direction > -40
                {
                    direction = point_direction(x, y, bnc.x, bnc.y)
                    break
                }
            }
            check += 1
        }
    }
}