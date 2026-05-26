
if gate1 {
	if Obj_mainch.x > Obj_closing_gate.x + 200 {
		close = true;
	}
	if y >= (390 + close_spd)
	{close = false;
	global.boss1 = true};
		
	if close {y+= close_spd};
	
}

