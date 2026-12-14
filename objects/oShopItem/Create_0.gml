if sId < array_length(global.turrets)
{
    info = global.turrets[sId]
} 
else 
{
	info = global.sources[sId - array_length(global.turrets)]
    
    turret = false
}

name = "*" + array_get(info, 0)
price = array_get(info, 3)