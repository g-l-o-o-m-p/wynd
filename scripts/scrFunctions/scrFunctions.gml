randomise()

function add_force(obj, dir, spd)
{
    if global.pause = false
    {
        obj.spd = point_distance(0, 0, (dcos(dir) * spd) + (dcos(obj.direction) * obj.spd), -1 * ((dsin(dir) * spd) + (dsin(obj.direction) * obj.spd)))
        
        obj.direction = point_direction(0, 0, (dcos(dir) * spd) + (dcos(obj.direction) * obj.spd), -1 * ((dsin(dir) * spd) + (dsin(obj.direction) * obj.spd)))
    }
}

function t(id = self.id)
{
    f = 1000000
    if fps > 0.2
    {
        f = fps
    }
    if instance_exists(id)
    {
        return global.time * id.oTime * (60 / f)
    }
    else 
    {
    	return global.time * (60 / f)
    }
}

function enemy_hit(id, dmg, force, dir)
{
    if instance_exists(id)
    {
        flp = -1
        if cos(dir) > 0 
        {
            flp = 1
        }
        id.hp -= dmg
        add_force(id, dir, force)
        id.hit += 6 + dmg * 1.5
        id.point = flp
        id.flip = flp
    }
}

function draw_char(x, y, char, font = sFont, col = c_white, size = 1, rot = 0, alp = 1)
{
    if char = "a" {lttr = 0}
    if char = "b" {lttr = 1}
    if char = "c" {lttr = 2}
    if char = "d" {lttr = 3}
    if char = "e" {lttr = 4}
    if char = "f" {lttr = 5}
    if char = "g" {lttr = 6}
    if char = "h" {lttr = 7}
    if char = "i" {lttr = 8}
    if char = "j" {lttr = 9}
    if char = "k" {lttr = 10}
    if char = "l" {lttr = 11}
    if char = "m" {lttr = 12}
    if char = "n" {lttr = 13}
    if char = "o" {lttr = 14}
    if char = "p" {lttr = 15}
    if char = "q" {lttr = 16}
    if char = "r" {lttr = 17}
    if char = "s" {lttr = 18}
    if char = "t" {lttr = 19}
    if char = "u" {lttr = 20}
    if char = "v" {lttr = 21}
    if char = "w" {lttr = 22}
    if char = "x" {lttr = 23}
    if char = "y" {lttr = 24}
    if char = "z" {lttr = 25}
    if char = "1" {lttr = 26}
    if char = "2" {lttr = 27}
    if char = "3" {lttr = 28}
    if char = "4" {lttr = 29}
    if char = "5" {lttr = 30}
    if char = "6" {lttr = 31}
    if char = "7" {lttr = 32}
    if char = "8" {lttr = 33}
    if char = "9" {lttr = 34}
    if char = "0" {lttr = 35}
    if char = "/" {lttr = 36}
    if char = "+" {lttr = 37}
    if char = "-" {lttr = 38}
    if char = "*" {lttr = 39}
    if char = ":" {lttr = 40}
    if char = "%" {lttr = 41}
    if char = "." {lttr = 42}
    if char = "$" {lttr = 43}
    if char = "#" {lttr = 44}
    if char = "=" {lttr = 45}
    
    if char != " "
    {
        draw_sprite_ext(font, lttr, x + floor(sprite_get_width(font) / 2) * size, y + floor(sprite_get_height(font) / 2) * size, size, size, rot, col, alp)
    }
}

function draw_word(strng, x, y, font = sFont, col = c_white, size = 1, rot = 0, alp = 1)
{
    czeck = 0
    xX = x - dcos(rot) * 0.5 * string_length(strng) * (sprite_get_width(font) + 1) * size
    yY = y + dsin(rot) * 0.5 * string_length(strng) * (sprite_get_width(font) + 1) * size
    
    repeat string_length(strng)
    {
    	draw_char
        (
            xX + dcos(rot) * czeck * ((sprite_get_width(font) * size) + 1), 
            yY - dsin(rot) * czeck * ((sprite_get_width(font) * size) + 1), 
            string_char_at(strng, czeck + 1),
            font,
            col,
            size,
            rot,
            alp
        )
        
        czeck += 1
    }
}

function draw_word_c(strng, x, y, font = sFont, col = c_white, size = 1, rot = 0, alp = 1)
{
    czeck = 0
    
    repeat string_length(strng)
    {
    	draw_char
        (
            x + dcos(rot) * czeck * ((sprite_get_width(font) * size) + 1), 
            y - dsin(rot) * czeck * ((sprite_get_width(font) * size) + 1), 
            string_char_at(strng, czeck + 1),
            font,
            col,
            size,
            rot,
            alp
        )
        
        czeck += 1
    }
}