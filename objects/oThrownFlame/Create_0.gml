if u1 = 0
{
    spread -= 25
    spd += 6
    slow -= 0.02
}

if u1 = 1
{
    spread += 45
    spd -= 2
    slow += 0.04
}

event_inherited()

function on_hit(id)
{
    if u3 = 1
    {
        if id.hp <= 0
        {
            instance_create_layer(x, y, "Instances", oAoe, {dmg : 3, force : 2, size : 45, burn : 2.5})
        }
    }
}

image_blend = col

if u2 = 0
{
    spd += 2
    slow += 0.01
    
    force += 0.15
    dmg += 0.05
}

if u3 = 2
{
    burn *= 2.5
}

if u3 = 3
{
    slowing += burn * 1.3
}