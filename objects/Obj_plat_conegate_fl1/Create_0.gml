event_inherited();

my_switch_name = "";

image_speed = 0;
image_index = 0;

if global.plot.fl1_gridbox_puzzle_solved {
	image_index = image_number - 1;
	mask_index = Spr_no_collision;
}