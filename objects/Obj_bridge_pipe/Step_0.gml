
if move {y = jump_diff} else {y = height};
/*
if keyboard_check_pressed(ord("X"))
{
	move = !move;
}*/



if y == jump_diff {
	high = false;
	sprite_index = Spr_bridge_pipe_low;
	}
else {high = true;
	sprite_index = Spr_bridge_pipe_high};

//--------i think i messed up the highs and lows... but it works.

if (
	inst_pipe1.high = true &&
	inst_pipe2.high = true &&
	inst_pipe3.high = true &&
	inst_pipe4.high = true &&
	inst_pipe5.high = true
	) 
	{
		if instance_exists(Obj_bridge1_puzzle)
		{
			instance_destroy(Obj_bridge1_puzzle);
			global.puzzle_bridge1 = true;
		}
	}