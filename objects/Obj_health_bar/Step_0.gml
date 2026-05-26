//show_debug_message("hp precent:" + string(global.mainch_hp / global.mainch_max_hp));
//hp

if global.mainch_hp <= 0
{
	global.mainch_hp = 0;
	//instance_create_depth(x, y, 0, Obj_send_game_over);
}
//clamp health
//global.mainch_hp = clamp(global.mainch_hp, 0, global.mainch_hp);

if global.mainch_hp <= 30
{
	health_color = c_white;
} else health_color = c_yellow;

//alpha setup
healthbar_alpha = clamp(healthbar_alpha, idle_alpha, 1);
if instance_exists(Obj_mainch_2){
	with (Obj_mainch_2) {
		if place_meeting(x, y, [Obj_enemy_parent, Obj_obstacle_parent]) {
			Obj_health_bar.healthbar_alpha += 0.05;
		} else {
			if Obj_health_bar.healthbar_alpha > Obj_health_bar.idle_alpha {
				Obj_health_bar.healthbar_alpha -= 0.05;
			}
		};
	}
}
//lerp smoothly
//var target_length = bar_height*(global.mainch_hp/global.mainch_max_hp);
//if (target_length >= hp_bar_height){
//	hp_bar_height = lerp(hp_bar_height, target_length, 0.1);
//}

//clamp vanilla force
global.vanilla_force_current = clamp(global.vanilla_force_current, 0, global.vanilla_force_max);

