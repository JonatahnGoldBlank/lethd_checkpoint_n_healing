//draw_text(200, 200, "page:" + string(page));
draw_set_font(global.font_main);

var textbox_x = camera_get_view_x(view_camera[0]);
var textbox_y = camera_get_view_y(view_camera[0]) + 15;
//var accept_key = keyboard_check_pressed(ord("X"));

//setup
if setup == false {
	
	setup = true;
	draw_set_font(global.font_main);
	draw_set_valign(fa_top);
	draw_set_halign(fa_left);
	
	//loop through the pages
	for (var p = 0; p < page_number; p ++){
		
		//find how many charecters are on each page and store that number in the "text_length" array
		text_length[p] = string_length(text[p]);
		
		//get the x position for the textbox
			//charecter on the left
			text_x_offset[p] = 215;
			portrait_x_offset[p] = 120;
			//charecter on the right
			if (speaker_side[p] == -1){
				portrait_x_offset = 600;
				text_x_offset = 30;
			}
			//no portrait (center the textbox)
			if (speaker_sprite[p] == noone){
			text_x_offset[p] = 120;
			}
			
			
		//setting individual charecters and finding where the lines of text should break
		for (var c = 0; c < text_length[p]; c ++){
			
			var _char_pos = c + 1;
			
			//store individual charecters into the "char" array
			char[c, p] = string_char_at(text[p], _char_pos);
			
			//get current width of the line that is typed
			var _txt_up_to_char = string_copy(text[p], 1, _char_pos);
			var _current_txt_w = string_width(_txt_up_to_char) - string_width(char[c, p]);
			
			//get the last ree space
			if char[c, p] == " " {last_free_space = _char_pos + 1};
			
			//get the line breaks
			if (_current_txt_w - line_break_offset[p] > line_width) || char[c, p] == "\n"
			{
				line_break_pos[line_break_num[p], p] = last_free_space;
				line_break_num[p] ++;
				var _txt_up_to_last_space = string_copy(text[p], 1, last_free_space);
				var _last_free_space_string = string_char_at(text[p], last_free_space);
				line_break_offset[p] = string_width(_txt_up_to_last_space) - string_width(_last_free_space_string);
			}
			
		}
		
		//getting each charecter's coordinates
		for (var c = 0; c< text_length[p]; c++){
			
			var _char_pos = c + 1;
			var _txt_x = textbox_x + text_x_offset[p] + border;
			var _txt_y = textbox_y + border;
			//get current width of the line that is typed
			var _txt_up_to_char = string_copy(text[p], 1, _char_pos);
			var _current_txt_w = string_width(_txt_up_to_char) - string_width(char[c, p]);
			var _txt_line = 0;
			
			//compenstae for string breaks
			for (var lb = 0; lb < line_break_num[p]; lb ++)
			{
				if (_char_pos >= line_break_pos[lb, p])
				{
					var _str_copy = string_copy(text[p], line_break_pos[lb, p], _char_pos - line_break_pos[lb, p]);
					_current_txt_w = string_width(_str_copy);
					
					//record the "line" this charecter would be on
					_txt_line = lb + 1; // + 1 since lb starts at 0
				}
			}
			
			//add to the x and y coordinates based on the new info
			char_x[c, p] = _txt_x + _current_txt_w;
			char_y[c, p] = _txt_y + _txt_line*line_sep;
			
		}
	}
}



//-------------------typing the text--------------------------//
if text_pause_timer <= 0
{
	if draw_char < text_length[page] {
	
		draw_char += text_spd;
		draw_char = clamp(draw_char, 0, text_length[page]);
	
		var _check_char = string_char_at(text[page], draw_char);
		if _check_char == "." || _check_char == "?" || _check_char == "!" || _check_char == "-" || _check_char == ","
		{
			text_pause_timer = text_pause_time;
		} else {
			//typing sound
			if sound_count < sound_delay {
				sound_count ++;
			} else {
				sound_count = 0;
				audio_play_sound(snd[page], 1, false);
				if (snd[page] == Snd_dialogue_icy){
				audio_sound_pitch(snd[page], random_range(0.2, 0.7));
				}
			}
		}
		
	}
} else {
	text_pause_timer --;
}

//------------------flip through the pages--------------------//
if accept_key && buffer_timer <= 0 {
	
	//if the typing is done and we can move to the next page
	if draw_char == text_length[page]{
		
		//next page
		if page < (page_number - 1){
			
			page ++;
			//reset the drawn charecter
			draw_char = 0;
		} 
		//destroy textbox
		else {
			//link text for options
			if (option_number > 0) {
				global.case_index = option_link_id[option_pos];
				create_textbox(option_link_id[option_pos]);
			}
			instance_destroy();
		}
	}
	//if not done typing
	else {
		draw_char = text_length[page];
	}
}
	
	
//------------------draw the textbox------------------------//
var _txtb_x =  textbox_x + text_x_offset[page];
var _txtb_y = textbox_y;
textbox_image += textbox_image_spd;
var textbox_spr_w = sprite_get_width(textbox_spr[page]);
var textbox_spr_h = sprite_get_height(textbox_spr[page]);
//draw the speaker
if (speaker_sprite[page] != noone)
{
	sprite_index = speaker_sprite[page];
	if draw_char == text_length[page] {image_index = 0};
	var _speaker_x = textbox_x + portrait_x_offset[page];
	if (speaker_side[page] == -1){
		_speaker_x += sprite_width;
		//draw the speaker
		draw_sprite_ext(textbox_spr[page], textbox_image, textbox_x + portrait_x_offset[page], textbox_y, sprite_width/txt_spr_h, sprite_height/txtb_spr_h, 0, c_white, 1);
		draw_sprite_ext(sprite_index, image_index, _speaker_x, textbox_y, speaker_side[page], 1, 0, c_white, 1);
	}
}

//back of the textbox
draw_sprite_ext(textbox_spr[page], textbox_image, _txtb_x, _txtb_y, textbox_width/textbox_spr_w, textbox_height/textbox_spr_h, 0, c_white, 1);


//------------------options---------------------------------//
if (draw_char == text_length[page]) && (page == (page_number - 1)){
	
	//option selection
	option_pos += keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
	option_pos = clamp(option_pos, 0, option_number - 1);
	
	//draw the options
	var _op_height = 30;
	var _op_space = 10 + _op_height;
	var _op_border = 30;
	var _arrow_offset = 30;
	for (var op = 0; op < option_number; op ++){
		
		//draw the option box
		var _op_width = string_width(option[op]) + _op_border*2;
		draw_sprite_ext(textbox_spr[page], textbox_image, _txtb_x + _arrow_offset, _txtb_y - _op_space*option_number + _op_space*op, _op_width/textbox_spr_w, _op_space/textbox_spr_h, 0, c_white, 1);
	
		if option_pos == op {
			draw_sprite(arrow_spr, 0, _txtb_x,  _txtb_y - _op_space*option_number + _op_space*op);
		}
	
	
	
		//draw option text
		draw_text_ext(_txtb_x + _arrow_offset, _txtb_y - _op_space*option_number + _op_space*op, option[op], line_sep, line_width);
	}
	
}

//draw the text
for (var c = 0; c < draw_char; c ++)
{
	//the text
	draw_text(char_x[c, page], char_y[c, page], char[c, page]);
	
}




var camx = camera_get_view_x(view_camera[0]);
var camy = camera_get_view_y(view_camera[0]);

//draw_text(camx + 30, camy + 30, buffer_timer);


