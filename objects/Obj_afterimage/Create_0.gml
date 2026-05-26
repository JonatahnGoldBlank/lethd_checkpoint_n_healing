
#region
particle_system = part_system_create();
particle_fade = part_type_create();
col = c_white;
spr = Spr_rosette_dash;

part_type_sprite(particle_fade, Spr_rosette_dash, 0, 0, true);
if (instance_exists(Obj_mainch_2)){
	part_type_scale(particle_fade, Obj_mainch_2.face, 1);
}
part_type_size(particle_fade, 1, 1, 0, 0);

part_type_life(particle_fade, 13, 20);
part_type_alpha3(particle_fade, 0.6, 0.4, 0.2);

part_type_color1(particle_fade, col);
#endregion

#region
dive_col = c_white;
ps_mainch_dive = part_system_create();
pt_mainch_dive = part_type_create();

part_type_sprite(pt_mainch_dive, Spr_rosette_dive, 0, 0, true);
if (instance_exists(Obj_mainch_2)){
	part_type_scale(pt_mainch_dive, Obj_mainch_2.face, 1);
}
part_type_size(pt_mainch_dive, 1, 1, 0, 0);

part_type_life(pt_mainch_dive, 13, 20);
part_type_alpha3(pt_mainch_dive, 0.6, 0.4, 0.2);

part_type_color1(pt_mainch_dive, dive_col);

#endregion