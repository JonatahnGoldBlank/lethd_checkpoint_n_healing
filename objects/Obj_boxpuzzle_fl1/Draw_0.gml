draw_self();
/*
//draw stand on
draw_rectangle(
	x + cell_xoffset,
	bbox_bottom - (cell_h + cell_yoffset)*(stand_on-1) - cell_yoffset,
	x + cell_xoffset + cell_w,
	bbox_bottom - (cell_h + cell_yoffset)*(stand_on-1) - cell_yoffset + cell_h,
	false
);

//draw sprite
for (var i = 0; i < cell_num; i ++){
	//draw_cells
	var cell = draw_sprite_ext(
		spr_cell, 
		image_index,
		x + cell_xoffset, 
		bbox_bottom - (cell_h + cell_yoffset)*(i+1) -cell_yoffset,
		1,
		1,
		0,
		colors[stand_on_col],
		1
	);
}

draw_text(x, y, "standon: " + string(stand_on));