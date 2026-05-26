//draw_self();

if (initiated && broke_in){
	//cutscene stuff
	if (instance_exists(Obj_textbox)){
		var _p = Obj_textbox.page;
	//	draw_text(930, 240, _p);
		var me_arrow_origin_x = icy_spawn_x + 50;
		var me_arrow_origin_y = icy_spawn_y + 60;
		
		var also_me_arrow_origin_x = icy_spawn_x - 230;
		var also_me_arrow_origin_y = icy_spawn_y - 80;
		
		var arrow_wave_val = 10;
		var me_arrow_y = Scr_wave(me_arrow_origin_y, me_arrow_origin_y + arrow_wave_val, 2, 0);
		var also_me_arrow_y = Scr_wave(also_me_arrow_origin_y, also_me_arrow_origin_y + arrow_wave_val, 2, 0);
		
		
		if (instance_exists(icy_object)){
		if (_p==0){
			icy_object.expression = Spr_icy_face_surprised_happy;
		}
		if (_p==1){
			icy_object.expression = Spr_icy_face_friendly_smile;
		}
		if (_p==2){
			icy_object.expression = Spr_icy_face_mildly_serious;
		}
		if (_p==3){
			icy_object.expression = Spr_icy_face_friendly_side_eye;
		}
		if (_p==4){
			icy_object.expression = Spr_icy_face_friendly_smile;
		}
		if (_p==5){
			icy_object.expression = Spr_icy_face_friendly_smile;
		}
		if (_p==6){
		//	icy_object.expression = Spr_icy_face_surprised_happy;
		}
		if (_p==7){
			icy_object.expression = Spr_icy_face_surprised_happy;
		}
		if (_p==9){
			icy_object.expression = Spr_icy_face_friendly_smile;
		}
		if (_p==10){
			icy_object.expression = Spr_icy_face_friendly_smile;
		}
		if (_p==11){
			icy_object.expression = Spr_icy_face_friendly_side_eye;
		}
		if (_p==12){
			icy_object.expression = Spr_icy_face_surprised_happy;
		}
		if (_p==13){
			icy_object.expression = Spr_icy_face_mildly_serious;
		}
		if (_p==14){
			icy_object.expression = Spr_icy_face_eyeroll;
		}
		if (_p==15){
			icy_object.expression = Spr_icy_face_eyeroll;
		}
		if (_p==16){
			icy_object.expression = Spr_icy_face_eyeroll;
		}
		if (_p==17){
			icy_object.expression = Spr_icy_face_sheding_tear;
		}
		if (_p==18){
			icy_object.expression = Spr_icy_face_vile;
		}
		if (_p==19){
			icy_object.expression = Spr_icy_face_surprised_whistle;
		}
		if (_p==20){
			icy_object.expression = Spr_icy_face_friendly_smile;
		}
		
		}
		
		//draw arrows
		if (_p == 6 || _p == 7){
			draw_sprite(Spr_also_me_arrows, 1, me_arrow_origin_x, me_arrow_y);
		}
		if (_p == 7){
			draw_sprite(Spr_also_me_arrows, 0, also_me_arrow_origin_x, also_me_arrow_y);
		}

	}
}