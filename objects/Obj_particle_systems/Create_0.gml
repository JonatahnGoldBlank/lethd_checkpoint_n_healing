#region player hit particle system

ps_player_attack_hit_basic = part_system_create();

pt_player_attack_hit_basic = part_type_create();

part_type_sprite(pt_player_attack_hit_basic, Spr_attack_hit_particle, true, false, false);
part_type_size(pt_player_attack_hit_basic, 0.7, 1.3, 0, 1);
part_type_life(pt_player_attack_hit_basic, 30, 35);
part_type_alpha3(pt_player_attack_hit_basic, 0.5, 0.7, 1);
part_type_color1(pt_player_attack_hit_basic, c_white);
part_type_orientation(pt_player_attack_hit_basic, 0, 359, 0.2, 0, 1);

part_type_speed(pt_player_attack_hit_basic, 1.3, 1.5, -0.05, 0);
part_type_direction(pt_player_attack_hit_basic, 0, 359, 0, 0);

#endregion

#region ski particle system
ps_ski_snow = part_system_create();

pt_ski_snow = part_type_create();

part_type_sprite(pt_ski_snow, Spr_ski_snow_particle, false, false, false);
part_type_size(pt_ski_snow, 1, 1.5, 0, 0);
part_type_life(pt_ski_snow, 5, 10);
part_type_alpha3(pt_ski_snow, 0.5, 0.7, 1);

part_type_speed(pt_ski_snow, 1.3, 1.5, 0, 0);
part_type_direction(pt_ski_snow, 80, 100, 0, 0);

#endregion

#region ski land paeticle system
ps_ski_land_snow = part_system_create();

pt_ski_land_snow = part_type_create();

part_type_sprite(pt_ski_land_snow, Spr_ski_snow_2, false, false, false);
part_type_size(pt_ski_land_snow, 0.7, 1.3, 0.05, 1);
part_type_life(pt_ski_land_snow, 5, 12);
part_type_alpha3(pt_ski_land_snow, 0.5, 0.7, 1);
part_type_scale(pt_ski_land_snow, 1, 0.8);

part_type_speed(pt_ski_land_snow, 0.7, 1, 1, 0);
part_type_direction(pt_ski_land_snow, 0, 359, false, false);
part_type_gravity(pt_ski_land_snow, 0.5, 270);

#endregion

#region dive land particle system
ps_dive_land_fl1 = part_system_create();
pt_dive_land_fl1 = part_type_create();

part_type_sprite(pt_dive_land_fl1, Spr_sprinkles_pt_fl1, false, false, true);
part_type_size(pt_dive_land_fl1, 0.7, 1.3, 0, 0);
part_type_life(pt_dive_land_fl1, 15, 20);
part_type_alpha3(pt_dive_land_fl1, 0.5, 0.7, 1);
part_type_scale(pt_dive_land_fl1, 1, 0.8);

part_type_speed(pt_dive_land_fl1, 4, 6, 0, 0);
part_type_direction(pt_dive_land_fl1, 0, 180, false, false);
part_type_gravity(pt_dive_land_fl1, 0.5, 270);

#endregion

#region

ps_vf_common_effect = part_system_create();
pt_vf_common_effect = part_type_create();

Scr_vf_common_setup = function(){
	part_type_size(pt_vf_common_effect, 1, 1, 0, 0);
	part_type_life(pt_vf_common_effect, 10, 20);
	part_type_alpha3(pt_vf_common_effect, 0.5, 0.7, 1);
	part_type_color1(pt_vf_common_effect, c_red);

	part_type_speed(pt_vf_common_effect, 0.5, 0.5, 0, 0);
	part_type_direction(pt_vf_common_effect, 0, 359, false, false);
}

#endregion