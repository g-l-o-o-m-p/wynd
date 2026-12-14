event_inherited();

if global.pause = false
{
    if prime > 0
    {
        prime -= t()
        
        if prime <= 0
        {
            ds_list_destroy(hit)
            hit = ds_list_create()
            image_index = 1
        }
    }
    else 
    {
        if u2 = 2
        {
            if collision_circle(x, y, aoeSize * 0.45, oEnemy, true, true)
            {
                boom()
            }
        }
        if dur > 0
        {
            dur -= t()
        }
        else 
        {
        	boom()
        }
    }
}