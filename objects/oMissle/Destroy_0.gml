instance_create_layer(x, y, "Instances", oAoe, {dmg : aoeDmg, force : blow, size : aoeSize, burn : burn})

if u3 = 2
{
    repeat 3
    {
        instance_create_layer(x, y, "instances", oBomblet, {direction : random(360)})
    }
}