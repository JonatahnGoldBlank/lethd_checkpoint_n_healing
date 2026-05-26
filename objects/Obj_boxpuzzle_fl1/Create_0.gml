event_inherited();
name = "";
blink_time = 30; //how much time each blink lasts. set in the step event
blink_interval = 8; 
fade_blink_time = 30; //for how much time should the object blink before deleting itself
solved = false;
/*
cell_num = 3;
cell_xoffset = 4;
cell_yoffset = 4;

spr_cell = Spr_boxpuzzlecell;
cell_h = sprite_get_height(spr_cell);
cell_w = sprite_get_width(spr_cell);

stand_on = 0;
stand_on_col = 0;

controlsSetUp();
getControls();

colors = [
	c_white,
	c_red,
	c_orange,
	c_yellow,
	c_green,
	c_purple,
	c_fuchsia
];

