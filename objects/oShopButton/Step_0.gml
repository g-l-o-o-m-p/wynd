if instance_place(x, y, oCursor)
{
    if mouse_check_button_pressed(mb_left)
    {
        if child = noone
        {
            child = instance_create_layer(x - 67, y + 44, "ui", oShopMenu)
        }
    }
}