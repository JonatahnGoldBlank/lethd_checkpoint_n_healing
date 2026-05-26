if !global.plot.fl1_gridbox_puzzle_solved {
var inst_proj = Obj_scoops_proj_fl1;
if (place_meeting(x, y-30, inst_proj)) && !solved{
	image_index = 1;
	solved = true;
	//global.plot.fl1_gridbox_puzzle_solved = true;
}
} 
	
