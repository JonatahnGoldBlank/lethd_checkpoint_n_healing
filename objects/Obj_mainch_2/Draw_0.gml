if state_index == player_state.state_ski {
	draw_sprite(Spr_ski_shadow, 0, x, ski_shadow_y + ski_dodge_offset);
	//draw_text(x, y, current_ski_spd);
	//draw_text(x, y+15, jumpCount);
}

draw_sprite_ext(sprite_index, image_index, x, y, image_xscale*face, image_yscale, image_angle, image_blend, image_alpha);

//flash
if flashAlpha > 0 {
	shader_set(Shd_flash);
	//same paremeters as usual ones
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale*face, image_yscale, image_angle, 
	flashColor, flashAlpha);
	shader_reset();
}

//draw_set_font(Font_main);
//draw_text(camera_get_view_x(view_camera[0])+60, camera_get_view_y(view_camera[0])+60, taking_damage);

draw_text(camera_get_view_x(view_camera[0])+60, camera_get_view_y(view_camera[0])+90,  [1-(global.mainch_heal_timer/ global.mainch_heal_time), global.vanilla_force_current/global.vanilla_force_max]);

draw_text(camera_get_view_x(view_camera[0])+90, camera_get_view_y(view_camera[0])+40, state_index);
draw_text(camera_get_view_x(view_camera[0])+90, camera_get_view_y(view_camera[0])+70, global.mainch_heal_timer);

if (global.invisibility_time == global.invisibility_frames){
	
//	if (place_meeting(x, y, [Obj_enemy_parent, Obj_obstacle_parent])) {
//	draw_text(camera_get_view_x(view_camera[0])+0, camera_get_view_y(view_camera[0])+0, global.invisibility_time);
//	}
}
//var inst_speak = instance_place(x, y, Obj_speakblock);
//if inst_speak != noone {
//if instance_exists(Obj_textbox){
//	draw_text(230, 230, "text id" + string(Obj_textbox.option_link_id));
//}
//}

/*
draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), image_speed);
draw_set_color(c_white);
draw_text(0, 90, "n timer:" + string(n_attack_timer));
draw_text(0, 120, "pogo bounce timer:" + string(pogo_bounce_timer));
draw_text(0, 150, "attacking:" + string(attacking));
/*
draw_text(0, 90, "Bufertime:" + string(bufferTime));
draw_text(0, 110, "xspd" + string(xspd));
draw_text(0, 130, "face" + string(face));
draw_text(0, 150, "jumpcount " + string(jumpCount));
//draw_text(0, 180, "jum " + string(jumpCount));

/*
draw_text(0, 90, "dashing:" + string(dashing));
draw_text(0, 120, "dash_tiner:" + string(dash_timer));
draw_text(0, 150, "cooldown:" + string(dash_cooldown));
draw_text(0, 30, "xspd:" + string(xspd));
/*
if climbing_up {draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), string("1"));}
if climbing_down {draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), string("0"));}

draw_set_font(Font_main);
draw_text(camera_get_view_x(view_camera[0]) + 40, camera_get_view_y(view_camera[0]), on_ladder);

/*
if upkey && place_meeting(x, y - 1, Obj_lader) {
			if !place_meeting(x, y - moveSpd[0], Obj_wall)
			{
			draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), "climbing up");
			}
			}

/*

//alot of debugging:)

draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), Obj_mainch.x);
draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0])+20, Obj_mainch.y);
draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]) + 50, forgetSemiSolid);

if instance_exists(Obj_pause)
{
	draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]), string(moveSpd));	
}

if global.mainch_hp <= 0
{
	draw_text(camera_get_view_x(view_camera[0]) + 120, camera_get_view_y(view_camera[0]), string(global.mainch_hp));	

}

if global.ready_to_battle == true
{
	
	draw_text(camera_get_view_x(view_camera[0]) + 150, camera_get_view_y(view_camera[0]), "let's battle!");
}
*/
//var _death_postition_x =  Obj_mainch_2.x - camera_get_view_x(view_camera[0]);
//var _death_postition_y = Obj_mainch_2.y - camera_get_view_y(view_camera[0]);
//draw_text(camera_get_view_x(view_camera[0])+ 300, camera_get_view_y(view_camera[0])+ 300, [_death_postition_x, _death_postition_y]);