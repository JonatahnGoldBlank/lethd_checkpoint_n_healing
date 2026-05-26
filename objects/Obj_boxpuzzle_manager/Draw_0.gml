draw_self();
//draw_line(x, y, my_caller.x, my_caller.y);
//draw_text(x, y, "solved: " + string(solved));
//draw_text(x, y-100, "doing puzzle " + string(global.doing_puzzle));

if (instance_exists(my_caller)){
	if (global.doing_puzzle && !solved){
		draw_rectangle(
			my_caller.x + x_offset - 1,
			my_caller.y + 2*y_offset +  stand_on * (y_offset + unit_h) - 1,
			my_caller.x + x_offset + unit_w + 1,
			my_caller.y + 2*y_offset +  stand_on * (y_offset + unit_h) + unit_h + 1,
			false
		);
		draw_set_color(c_white);

		var _arrow_xoffset = 4;
		//right arrow
		draw_sprite_ext(Spr_small_arrow,
		0,
		my_caller.x + 30 + _arrow_xoffset,
		my_caller.y + unit_h*stand_on + 15 + 0.5*sprite_get_height(Spr_small_arrow),
		1, 1, 0, c_white, image_alpha
		);
		//left arrow
		draw_sprite_ext(Spr_small_arrow,
		0,
		my_caller.x - 0.5*sprite_get_width(Spr_small_arrow) - _arrow_xoffset,
		my_caller.y + unit_h*stand_on + 15 + 0.5*sprite_get_height(Spr_small_arrow),
		-1, 1, 0, c_white, image_alpha
		);
	}
}

