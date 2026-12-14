if global.pause = false
{
    x = host.x
    y = host.y
    
    if cd > 0
    {
        cd -= t()
    }
    else 
    {
    	cd += 100
        if instance_exists(host)
        {
            if instance_exists(host.output)
            {
                host.output.energy += 1 
            }
        }
    }
}