x = host.x + dcos(rot) * dist
y = host.y - dsin(rot) * dist

if global.pause = false
{
    image_angle = rot + 90
    
    if dur > 0
    {
        dist += (maxDist - dist) * 0.1 * t()
        rot += spin * t()
        
        dur -= t()
    }
    else 
    {
    	dist -= dist * 0.1 * t()
    	image_alpha -= image_alpha * 0.1 * t()
    	spin -= spin * 0.1 * t()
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