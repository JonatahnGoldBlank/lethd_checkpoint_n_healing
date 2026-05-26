if (instance_exists(Obj_switch)){
	for (var i = 0; i < instance_number(Obj_switch); i ++){
		var myswitch = instance_find(Obj_switch, i);
		if (myswitch.name == my_switch_name){
			if (myswitch.switched){
				//open the gate
				mask_index = Spr_no_collision;
				image_speed = 1;
			}
		}
	}
}

if (instance_exists(Obj_gridbox_puzzle_button)){
	for (var i = 0; i < instance_number(Obj_gridbox_puzzle_button); i ++){
		var myswitch = instance_find(Obj_gridbox_puzzle_button, i);
		if (myswitch.name == my_switch_name){
			if (myswitch.solved){
				//open the gate
				mask_index = Spr_no_collision;
				image_speed = 1;
			}
		}
	}
}

if (image_index >= image_number - 1){
	image_speed = 0;
}