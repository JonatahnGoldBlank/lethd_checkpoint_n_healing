function Scr_set_defaults_for_text(){
	line_break_pos[0, page_number] = 999;
	line_break_num[page_number] = 0;
	line_break_offset[page_number] = 0;
	
	textbox_spr[page_number] = Spr_textbox_transparent;
	speaker_sprite[page_number] = noone;
	speaker_side[page_number] = 1;
	snd[page_number] = Snd_dialogue_regular;
}

/// @param _text
/// @param [charecter]
/// @param [side]
function Scr_text(_text){
	
	Scr_set_defaults_for_text();
	
	text[page_number] = _text;
	
	//get charecter info
	if (argument_count > 1){
		switch (argument[1]){
			
			case "icy":
			speaker_sprite[page_number] = noone;
			textbox_spr[page_number] = Spr_textbox_transparent;
			snd[page_number] = Snd_dialogue_regular;
			
			break;
			
		}
	}
	
	//side the charecter is on
	if (argument_count > 2) {
		speaker_side[page_number] = argument[2];
	}
	
	
	page_number ++;
}


/// @param _option
/// @param _link_id
function Scr_option(_option, _link_id){
	
	option[option_number] = _option;
	option_link_id[option_number] = _link_id;
	
	
	option_number ++;
}




/// @param text_id
function create_textbox(text_id) {

	with (instance_create_depth(0, 0, -99999, Obj_textbox)){
		Scr_game_text(text_id);
	}
}