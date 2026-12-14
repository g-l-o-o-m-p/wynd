move = false

xx = 0
yy = 0

if keyboard_check(ord("W")) {yy += 1}
if keyboard_check(ord("A")) {xx -= 1}
if keyboard_check(ord("S")) {yy -= 1}
if keyboard_check(ord("D")) {xx += 1}

if xx != 0
{
    move = true
}
else 
{
	if yy != 0
    {
        move = true
    }
}

if move = true
{
    direction = point_direction(0, 0, xx, -yy)
    x += dcos(direction) * 2.5 * t()
    y -= dsin(direction) * 2.5 * t()
}

if x < 240
{
    x = 240
}

if x > 560
{
    x = 560
}

if y < 135
{
    y = 135
}

if y > 765
{
    y = 765
}