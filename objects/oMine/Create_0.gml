event_inherited();

function boom()
{
    instance_create_layer(x, y, "Instances", oAoe, {dmg : aoeDmg, force : blow, size : aoeSize, burn : burn})
    
    ticks -= 1
    if ticks = 0
    {
        instance_destroy(id)
    }
    
    dur += 90
    prime = 30
    
    if u3 = 2
    {
        repeat 3
        {
            instance_create_layer(x, y, "instances", oBomblet, {direction : random(360)})
        }
    }
}

function on_hit(id)
{
    if prime <= 0
    {
        boom()
    }
}

if u2 = 1
{
    aoeSize *= 1.4
}

if u3 = 1
{
    burn += 2.5
}

if u3 = 3
{
    ticks += 2
}