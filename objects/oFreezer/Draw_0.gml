if circle > 0
{
    zoneSize = 1
    if array_get(upgrades, 1) = 2
    {
        zoneSize = 1.8
    }
    
    draw_sprite_ext(sCoolZone, 0, x, y, zoneSize, zoneSize, 0, c_white, 1)
    
    circle -= t()
}

event_inherited();
