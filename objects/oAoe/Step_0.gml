if global.pause = false
{
    if dur > 0
    {
        dur -= t()
    }
    else 
    {
    	instance_destroy(id)
    }
}