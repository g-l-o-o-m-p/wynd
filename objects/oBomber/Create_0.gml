
event_inherited();

colours = [ #334455, #999488, #cdcabc]

function atk()
{
    if active
    {
        if host.energy > 0
        {
            if array_get(upgrades, 0) = -1
            {
                instance_create_layer(x + dcos(direction) * dist, y - dsin(direction) * dist, "above", projectile, {direction : direction, host : id, u1 : array_get(upgrades, 0), u2 : array_get(upgrades, 1), u3 : array_get(upgrades, 2)})
            }
            if array_get(upgrades, 0) = 0
            {
                instance_create_layer(x + dcos(direction) * dist, y - dsin(direction) * dist, "above", oMissle, {direction : direction, host : id, u1 : array_get(upgrades, 0), u2 : array_get(upgrades, 1), u3 : array_get(upgrades, 2)})
            }
            if array_get(upgrades, 0) = 1
            {
                instance_create_layer(x + dcos(direction) * dist, y - dsin(direction) * dist, "above", oMine, {direction : direction, host : id, u1 : array_get(upgrades, 0), u2 : array_get(upgrades, 1), u3 : array_get(upgrades, 2)})
            }
            host.energy -= cost 
            if array_get(upgrades, 1) = 0
            {
                cd += atkSpd * 0.12
            }
            else 
            {
            	cd += atkSpd
            }
        }
    }
}