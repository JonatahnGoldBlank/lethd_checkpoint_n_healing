// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Scr_screen_shake(_time, _magnitude, _fade)
{
	with (Obj_screen_shake)
   {
      global.shake = true;
      shake_time = _time;
      shake_magnitude = _magnitude;
      shake_fade = _fade;
   } 
}

function Scr_screen_shake_elevator1(_time, _magnitude, _fade) {
with (Obj_screen_shake_elevator1)
   {
      global.shake = true;
      shake_time = _time;
      shake_magnitude = _magnitude;
      shake_fade = _fade;
   } 
}

function Scr_enemy_shook () {
	shook = false;
	if !shook && place_meeting(x, y, Obj_icy_cups_enemy){
		Scr_screen_shake(8, 2, 1);
		shook = true;
	}
	
	if shook && !place_meeting(x, y, Obj_icy_cups_enemy){
		shook = false;
	}
}
