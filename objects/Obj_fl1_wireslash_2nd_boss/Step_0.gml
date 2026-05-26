if !global.plot.fl1_wire_slashed {
	if place_meeting(x, y, Obj_n_att_coll){
		image_index = 1;
		global.plot.fl1_wire_slashed = true;
		audio_play_sound(Snd_fl1_janitor_wire_slash, 1, false);
	}
}