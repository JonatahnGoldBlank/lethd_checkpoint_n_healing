//create a semi solid plat
image_alpha = 1;
myplat = instance_create_layer(x, y, "Inst_walls", Obj_semiSolidPlat);
myplat.image_xscale = 90/sprite_get_width(myplat.sprite_index);

met_player = false;
falling = false;