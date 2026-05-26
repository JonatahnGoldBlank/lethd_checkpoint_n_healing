//-------------with-player behavior----------------//

if place_meeting(x, y - 1, Obj_mainch_2){
	sink_wait_timer --;
	if sink_wait_timer <= 0 {
		if y < (origin_y + sink_limit){
			y += sink_spd;
		}
	}
} else if !place_meeting(x, y, Obj_mainch_2){
	if y >= origin_y {
		y -= sink_spd;
	}
	if y == origin_y{
		sink_wait_timer = sink_wait_time;
	}
}

//-----------melt if too close to lava---------------//
if place_meeting(x, y + lava_dist, Obj_icecream_lava_coll){
	melt_timer --;
	//image_alpha = 1 - (melt_timer/melt_time);
	if melt_timer <= 0 {
		instance_destroy();
	}
} else if !place_meeting(x, y + lava_dist, Obj_icecream_lava_coll){
	melt_timer = melt_time;
}