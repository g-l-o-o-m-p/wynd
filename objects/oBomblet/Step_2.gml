event_inherited()

if global.pause = false
{
    image_angle += rot * spd * t()
    
    force = spd / 2
    
    if fuse > 0
    {
        if fuse < 60
        {
            if spark > 2
            {
                spark -= t()
            }
            else 
            {
            	spark += 2
                instance_create_layer(x - dcos(image_angle) * 7, y + dsin(image_angle) * 7, "Instances", oSpark, {direction : image_angle + 180, col : #ff8822, spd : 1 + ((30 - fuse) / 12)})
            }
        }
        
        fuse -= t()
    }
    else 
    {
        instance_create_layer(x, y, "Instances", oAoe, {dmg : aoeDmg, force : blow, size : aoeSize})
        instance_destroy(id)
    }
}