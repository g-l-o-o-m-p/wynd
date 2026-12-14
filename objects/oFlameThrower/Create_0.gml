event_inherited()

colours = [ #d65328, #ff8822, #ffcc33]

function atk()
{
    if active
    {
        while cd <= 0
        {
            if host.energy > 0
            {
                instance_create_layer(x + dcos(direction) * dist, y - dsin(direction) * dist, "above", projectile, {direction : direction, host : id, u1 : array_get(upgrades, 0), u2 : array_get(upgrades, 1), u3 : array_get(upgrades, 2)})
                
                check = 1
                if array_get(upgrades, 1) = 1
                {
                    check *= 0.6
                }
                if array_get(upgrades, 2) = 0
                {
                    check *= 2
                }
                
                host.energy -= cost * check
                
                check = 1
                if array_get(upgrades, 2) = 0
                {
                    check *= 0.5
                }
                cd += atkSpd * check
                
            }
            else 
            {
            	break
            }
        }
    }
}