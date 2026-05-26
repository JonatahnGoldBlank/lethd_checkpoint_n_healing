// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Scr_head_collectible(fall_spd){
	//check place_meeting with the mainch 
	//first, to check if it false on the mainch's head
	//(using bbox_top to identify collision)
	met = false;
	if met == false {
	y += fall_spd;
	}
	if place_meeting(x, y, Obj_mainch) && ((y + fall_spd) >= Obj_mainch.bbox_top) {
		met = true;
		x = Obj_mainch.x;
		y = Obj_mainch.bbox_top;
	}

}