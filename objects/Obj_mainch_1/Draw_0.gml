draw_sprite_ext(sprite_index, image_index, x, y, image_xscale*face, image_yscale, image_angle, image_blend, image_alpha);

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
