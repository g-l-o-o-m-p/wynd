event_inherited();

function atk()
{
    if active
    {
        if host.energy > 0
        {
            proj = instance_create_layer(x + dcos(direction) * dist, y - dsin(direction) * dist, "above", projectile, {direction : direction, host : id, u1 : array_get(upgrades, 0), u2 : array_get(upgrades, 1), u3 : array_get(upgrades, 2)})
            host.energy -= cost 
            
            check = 1
            if array_get(upgrades, 0) = 0
            {
                check = 0.7
            }
            cd += atkSpd * check
            
            if array_get(upgrades, 0) = 1
            {
                circle = 40
                
                if array_get(upgrades, 2) = 1
                { 
                    circle += 60
                }
                check = 0
                if array_get(upgrades, 2) = 1
                {
                    check = 0.5
                }
                
                check1 = 0
                if array_get(upgrades, 2) = 3
                {
                    check1 = 1.5
                }
                
                instance_create_layer(x, y, "instances", oAoe, {image_alpha : 0, size : 60 * zoneSize, dmg : check, force : proj.force * check1, slow : proj.slow * 1.5, ignore : host.id})
                add_force(host, 180, proj.force * check1)
            }
        }
    }
}

colours = [ #334455, #2683d6, #ffffee]