if global.pause = false
{
    image_xscale = size * (1 + (spd * stretch))
    image_yscale = size
    
    spd -= spd * slow * t()
    size -= size * slow * t() * 0.15
    image_alpha -= image_alpha * slow * t() * 0.25
    range -= spd * t()
    
    if range <= 0 
    {
        instance_destroy(id)
    }
    
    ds_list_destroy(hitCheck)
    hitCheck = ds_list_create()
    instance_place_list(x, y, oEnemy, hitCheck, false)
    
    check = 0
    repeat ds_list_size(hit) 
    {
    	if ds_list_find_index(hitCheck, ds_list_find_value(hit, check)) = -1
        {
            ds_list_delete(hit, check)
        }
        else 
        {
            check += 1
        }
    }
}