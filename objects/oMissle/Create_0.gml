event_inherited();

if u2 = 0
{
    range += 100
    size -= 0.3
    inc += 0.1
    dmg *= 0.3
    aoeDmg *= 0.3
    aoeSize *= 0.8
    force *= 0.1
}

if u2 = 1
{
    aoeSize *= 1.4
}

if u3 = 1
{
    burn += 2.5
}

if u3 = 0
{
    pointer = ds_list_create()
}