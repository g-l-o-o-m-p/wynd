if global.pause = false
{
    if cd > 0
    {
        cd -= t()
    }
    else 
    {
    	instance_destroy(id)
    }
}