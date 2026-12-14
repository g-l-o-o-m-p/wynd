check = 0
repeat array_length(global.turrets) + array_length(global.sources)
{
    instance_create_layer(x, y, "ui2", oShopItem, {host : id, sId : check})
    
    check += 1
}