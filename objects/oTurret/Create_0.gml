colours = [ #334455, #449944, #88cc44]
upgrades = [-1, -1, -1]

function atk()
{
    if active
    {
        if host.energy > 0
        {
            instance_create_layer(x + dcos(direction) * dist, y - dsin(direction) * dist, "above", projectile, {direction : direction, host : id, u1 : array_get(upgrades, 0), u2 : array_get(upgrades, 1), u3 : array_get(upgrades, 2)})
            host.energy -= cost 
            cd += atkSpd
        }
    }
}