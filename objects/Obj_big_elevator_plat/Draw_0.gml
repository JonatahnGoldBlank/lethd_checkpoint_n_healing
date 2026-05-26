draw_self();

if first_attack == true || second_attack == true {
draw_rectangle_color(Obj_big_elevator_plat.x, y, Obj_safe_zone.x, y+3, c_red, c_red, c_red, c_red, 0);
draw_rectangle_color(Obj_safe_zone.x + Obj_safe_zone.sprite_width, y, x + Obj_big_elevator_plat.sprite_width, y+3, c_red, c_red, c_red, c_red, 0);
//draw_text(700, 700,  Obj_safe_zone.x - Obj_big_elevator_plat.x);
};


if third_attack
{
	draw_rectangle_color(Obj_big_elevator_plat.x + third_att_spear_x_position, y, Obj_big_elevator_plat.x + third_att_spear_x_position + 10, y + 3, c_red, c_red, c_red, c_red, 0);
}

if brick_attack
{
	draw_rectangle_color(brick_position, y, brick_position + brick_width, y + 3, c_red, c_red, c_red, c_red, 0);
}

//draw_text(500, camera_get_view_y(view_camera[0]) + 100, global.collision_number_spamton);

/*
if alarm[2] >= 0 && alarm[2] <= 120
{
	draw_text(700, 700,  "counting");
}

if instance_exists(Obj_spear)
{
	draw_text(500, camera_get_view_y(view_camera[0]) + 100, Obj_spear.image_index);
}

//draw_text(500, camera_get_view_y(view_camera[0]) + 100, global.shake_time);

//if global.shake 
//{draw_text(500, camera_get_view_y(view_camera[0]) + 130, global.shake);}

draw_text(camera_get_view_x(view_camera[0]) + 90 , camera_get_view_y(view_camera[0]) + 90, shook);
draw_text(camera_get_view_x(view_camera[0]) + 120 , camera_get_view_y(view_camera[0]) + 90, alarm[3]);