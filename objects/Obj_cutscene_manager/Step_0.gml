

if instance_exists(Obj_textbox){
	mypage = Obj_textbox.page;
	mychar = Obj_textbox.draw_char;
	myoption = Obj_textbox.option_pos;
	with (Obj_textbox) {
		
		if draw_char == text_length[page] {
			Obj_cutscene_manager.charfull = true;
		} else {Obj_cutscene_manager.charfull= false};
	}
	
	if npc1test {
		if mypage == 1 {
			if !created_whyte {
				whyte_obj = instance_create_depth(750, 330, -999, Obj_whyte);
				created_whyte = true;
			}
			//show_debug_message([whyte_obj.x, whyte_obj.y]);
		}
		if mypage == 2 {
				whyte_obj.x = Scr_wave(300 + 5, 300 - 5, 1, 0);
			}
		if mypage == 3 {
				whyte_obj.image_xscale = lerp(0.5, 1.5, 1);
				whyte_obj.image_yscale = lerp(0.5, 1.5, 2);
			}
			if mypage == 4 {
				
			if charfull {
				x = 150;
			} else if whyte_obj.x > 150 {
					whyte_obj.x --;
				}
				
			}
			if instance_exists(whyte_obj){
				if myoption == 0 {whyte_obj.image_xscale = 2 }
				if myoption == 1 {whyte_obj.image_yscale = 2 }
			}
			if mypage == 5 {
			//	whyte_obj.x += 3;
			}
			
		}
	
	
}
//}
//*/