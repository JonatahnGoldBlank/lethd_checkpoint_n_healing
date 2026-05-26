depth = -999999;
event_inherited();

met = false;
away = false;
falling = false;

plat_width = 0; //adjust by the length of each platform
function getWidth (){
block_width = sprite_get_width(Spr_conecapsule);
cone_width = (plat_width/block_width);

//block_array = [];
//create the blocks of the platform



for (var i = 0; i < cone_width; i ++){
	var inst = instance_create_depth(x + i * block_width, y, 0, Obj_plat_conecapsule);
	inst.my_plat = id;
	//block_array[i] = inst;
}
}

getWidth();

