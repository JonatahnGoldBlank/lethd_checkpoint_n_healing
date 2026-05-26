



if place_meeting(x, y, Obj_red_scoop)
{
	block_id = true;
	block_id.image_blend = c_red;
		//instance_create_depth(x, y, 1, Obj_puzzle_stain);
}


if place_meeting(id.x, id.y, Obj_green_scoop)
{
	block_id = true;
	block_id.image_blend = c_green;
	//instance_create_depth(x, y, 1, Obj_puzzle_stain);
}
