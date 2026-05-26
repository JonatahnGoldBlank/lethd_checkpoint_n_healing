draw_self();

if buttons_appeared {
	if instance_exists(demon_room16_0) {
		
		if instance_exists(d_unit_room16_0)
		&&  instance_exists(d_unit_room16_1)
		&&  instance_exists(d_unit_room16_2) {
			var demon_ears_height = 7;
			var _select_origin_y = demon_room16_0.y + demon_ears_height;
			var _select_origin_x = demon_room16_0.x;
			var _col = c_white;
			//switch between the units
			if select == 0 {
			draw_rectangle_color(_select_origin_x, _select_origin_y, _select_origin_x + cell_width, _select_origin_y + cell_height, _col, _col, _col, _col, true);
			} else if select == 1 {
			draw_rectangle_color(_select_origin_x, _select_origin_y + cell_height, _select_origin_x + cell_width, _select_origin_y + cell_height*2, _col, _col, _col, _col, true);
			} else if select == 2 {
			draw_rectangle_color(_select_origin_x, _select_origin_y + cell_height*2, _select_origin_x + cell_width, _select_origin_y + cell_height*3, _col, _col, _col, _col, true);
			} 
			//draw left arrow
			if select != 0 {
			draw_sprite(Spr_small_arrow, 0, _select_origin_x + cell_width + 2, _select_origin_y + cell_height*select + 15);
			} else if select == 0 {
			draw_sprite(Spr_small_arrow, 0, _select_origin_x + cell_width + 2, _select_origin_y + 15);
			}
			//draw the right arrow
			if select != 0 {
			draw_sprite_ext(Spr_small_arrow, 0, _select_origin_x - 1, _select_origin_y + cell_height*select + 15, -1, 1, image_angle, image_blend, image_alpha);
			} else if select == 0 {
			draw_sprite_ext(Spr_small_arrow, 0, _select_origin_x - 1, _select_origin_y + 15, -1, 1, image_angle, image_blend, image_alpha);
			
			
			if select == 0 {
				shader_set(Shd_flash);
				draw_sprite_ext(Spr_demon_puzzle_unit, image_index, _select_origin_x, _select_origin_y, image_xscale, image_yscale, image_angle, 
				unit_flashcolor, unit_flashalpha);
				shader_reset();
			} else if select != 0 {
				shader_set(Shd_flash);
				draw_sprite_ext(Spr_demon_puzzle_unit, image_index, _select_origin_x, _select_origin_y + cell_height * select, image_xscale, image_yscale, image_angle, 
				unit_flashcolor, unit_flashalpha);
				shader_reset();
			} 
			
			
			}
		}
	}
}