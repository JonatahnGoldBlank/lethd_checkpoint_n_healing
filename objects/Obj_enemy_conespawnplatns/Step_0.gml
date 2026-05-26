state_index();

var my_hurt_coll = Obj_player_att_parent;
if place_meeting(x, y, my_hurt_coll) && !immune{
	myhp -= global.damage;
	immune = true;
}
if !(instance_exists(my_hurt_coll)) {immune = false;}

if myhp <= 0 {
	state_index = state_defeat;
}