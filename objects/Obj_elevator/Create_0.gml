// Inherit the parent event
event_inherited();

origin_y = y;
h = 0;
move_spd = 0;
moving = false;
function elevate(height, spd){

	if place_meeting(x, y-1, Obj_mainch_2){
		yspd = 1;
		if !moving{
			moving = true;
		}
	}

	if (y > origin_y - height){
		if moving{
			y -= yspd;
		}
	}
}