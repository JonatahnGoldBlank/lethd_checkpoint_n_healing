if instance_exists(Obj_mainch_2){
	if place_meeting(x, y - 1, Obj_mainch_2) && (Obj_mainch_2.bbox_bottom == myplat.bbox_top) {
		sink_wait_timer --;
		if sink_wait_timer <= 0 {
			if y < (origin_y + sink_limit){
				y += sink_spd;
			}
		}
	} else {
		if y >= origin_y {
			y -= sink_spd;
		}
		if y == origin_y{
			sink_wait_timer = sink_wait_time;
		}
	}
}

myplat.y = y;
mylight.y = y + lamp_h;