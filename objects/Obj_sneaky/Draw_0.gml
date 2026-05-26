draw_self();

/*
if instance_exists(Obj_mainch)
{
	draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]) + 30, "there is instance");
}

if x < Obj_mainch.x + sprite_width/2 && x > Obj_mainch.x - sprite_width/2 && y < Obj_mainch.y
{
draw_text(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]) + 90, "in rnage");
}