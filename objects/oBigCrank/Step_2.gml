if global.pause = false
{
    if cd > 0
    {
        cd -= t()
    }
    else 
    {
    	repeat 10
        {
            check = floor(random(3) % 3)
            if array_get(enemies, check) > 0
            {
                array_set(enemies, check, array_get(enemies, check) - 1)
                
                dir = random(360)
                instance_create_layer(400 + dcos(dir) * 540, 400 - dsin(dir) * 540, "instances", enms[check])
            }
        }
        
        cd += 45
    }
    
    if hp <= 0
    {
        instance_create_layer(camera_get_view_x(view_camera), camera_get_view_y(view_camera), "ui3", oDeath)
    }
}