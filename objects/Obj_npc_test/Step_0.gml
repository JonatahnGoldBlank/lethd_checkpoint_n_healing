
Scr_npcs_face(120, 120, Spr_npc_test_idle, Spr_npc_test_right, Spr_npc_test_left);




/*
sprite_index = Spr_npc_test_idle;

if Obj_mainch.x > (x - bound_left) && Obj_mainch.x < x
{
	sprite_index = Spr_npc_test_left;
} 
if Obj_mainch.x < (x + bound_right) && Obj_mainch.x > x
{
	sprite_index = Spr_npc_test_right;
}

