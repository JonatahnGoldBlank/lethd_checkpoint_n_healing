depth = -999999;

//text box parameters
textbox_height = 110;
textbox_width = 480;
line_sep = 26;
border = 15; //the length between the start of the textbox and the start of the text.
line_width = (textbox_width - border*2);
textbox_spr[0] = Spr_textbox_transparent;
txtb_spr_h = 30;
txtb_spr_w = 30;
textbox_image_spd = 0;
textbox_image = 0;

//the text
page = 0;
page_number = 0;
text[0] = "";
text_length[0] = string_length(text[0]);
char[0, 0] = "";
char_x[0, 0] = 0;
char_y[0, 0] = 0;
draw_char = 0; //will determine how many charecters are drawn currently
text_spd = 1;
//options
option[0] = "";
option_link_id[0] = -1;
option_pos = 0;
option_number = 0;
arrow_spr = Spr_bullet_spinning_cone;

setup = false; //used to check if setup has been done

//sound
sound_delay = 4;
sound_count = sound_delay;


buffer_time = 5;
buffer_timer = buffer_time;

accept_key = keyboard_check_pressed(ord("X"));

//effects
Scr_set_defaults_for_text();
last_free_space = 0;
text_pause_timer = 0;
text_pause_time = 8;

//draw_set_font(global.font_main);