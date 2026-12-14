if u3 = 3
{
    spread += 14
}
if u1 = 1
{
    size -= 0.1
    spread += 3
}


event_inherited();

function on_hit(id)
{
    hits += 1
    
    if u3 = 2
    {
        range += 30
        spd += 1
        
        ds_list_destroy(bounces)
        bounces = ds_list_create()
        collision_circle_list(x + dcos(direction) * 20, y - dsin(direction) * 20, 15, oEnemy, false, true, bounces, true)
        
        check = 0
        repeat ds_list_size(bounces)
        {
        	bnc = ds_list_find_value(bounces, check)
            if bnc != id
            {
                if point_direction(x, y, bnc.x, bnc.y) - direction < 25
                {
                    if point_direction(x, y, bnc.x, bnc.y) - direction > -25
                    {
                        direction = point_direction(x, y, bnc.x, bnc.y)
                        break
                    }
                }
            }
            check += 1
        }
    }
}

if burst > 0
{
    if u2 = 2
    {
        instance_create_layer(x, y, layer, oBurst, {direction : direction, host : host, u1 : u1, u2 : u2, u3 : u3, cd : 3, burst : burst - 1})
    }
}

if u1 = 0
{
    dmg *= 1.5
    force += 0.4
    size += 0.1
}


if u2 = 0
{
    pierce += 1
    size += 1
    force += 1
}

if u2 = 1
{
    stretch += 0.05
    range += 90
    spd += 6
    slow -= 0.02
    pierce += 2
}

if u3 = 0 
{
    pierce += 1
}

if u2 = 2
{
    dmg *= 0.5
}

if u3 = 2
{
    bounces = ds_list_create()
    pierce += 1
}