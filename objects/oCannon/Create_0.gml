event_inherited()

function atk()
{
    if active
    {
        if host.energy > 0
        {
            burst = 0
            if array_get(upgrades, 1) = 2
            {
                burst = 2
            }
            
            instance_create_layer(x + dcos(direction) * dist, y - dsin(direction) * dist, "above", oCannonProj, {direction : direction, host : id, u1 : array_get(upgrades, 0), u2 : array_get(upgrades, 1), u3 : array_get(upgrades, 2), burst : burst})
            
            one = 1
            if array_get(upgrades, 0) = 1
            {
                one = 2 / 3
            }
            
            two = 1
            if array_get(upgrades, 0) = 1
            {
                two = 0.5
            }
            
            host.energy -= cost * one
            cd += atkSpd * one * two
        }
    }
}