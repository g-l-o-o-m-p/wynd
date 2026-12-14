image_index = uId
name = array_get(global.nameSet[turret.nameSet], uId)
leaf = uId - 0.5
branch = 0

if uId >= 5 
{
    branch = 2
    leaf = uId - 6.5
    
    if uId != 5
    {
        lD = true
    }
    if uId != 8
    {
        rD = true
    }
    
    uId = uId - 5
}
else 
{
    if uId >= 2 
    {
        branch = 1
        leaf = uId - 3
        
        if uId != 2
        {
            lD = true
        }
        if uId != 4
        {
            rD = true
        }
        
        uId = uId - 2
    } 
}


x = host.x + (leaf * 18)
y = host.y + (host.sprite_height / 2) - 4 - (sprite_height / 2) - (branch * 20)