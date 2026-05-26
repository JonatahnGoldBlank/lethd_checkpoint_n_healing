
y = Scr_wave(origin_y, origin_y + distance, duration, 0);

//----------change_depth------------//
if (y >= origin_y + distance-1) {
	if instance_exists(Obj_mainch_2) {
		my_depth = Obj_mainch_2.depth + my_depth*(-1);
		depth = my_depth;
	}
}


image_xscale = Scr_wave(grand_scale, petit_scale, duration*2, 0);
image_yscale = Scr_wave(grand_scale, petit_scale, duration*2, 0);
