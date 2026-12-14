if global.pause = false
{
    x += dcos(direction) * spd * t()
    y -= dsin(direction) * spd * t()
    
    if x < 0
    {
        x = 0
    }
    if x > 800
    {
        x = 800
    }
    if y < 0
    {
        y = 0
    }
    if y > 800
    {
        y = 800
    }
    
    spd -= spd * decel * t()
    
    if face
    {
        image_angle = direction
    }
}