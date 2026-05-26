if (global.mainch_hp <= 0){
	draw_set_alpha(0);
} else {
	draw_set_alpha(healthbar_alpha);
}
draw_set_alpha(1);

#region scrapped
/*
draw_rectangle_color(camera_get_view_x(view_camera[0]) + 20, camera_get_view_y(view_camera[0]) + 120, camera_get_view_x(view_camera[0]) + 40, camera_get_view_y(view_camera[0]) + 345, c_red, c_red, c_red, c_red, false);

var _bar_x = camera_get_view_x(view_camera[0]) + 20;
var _bar_y = camera_get_view_y(view_camera[0]) + 345;

draw_set_color(health_color);
draw_rectangle(_bar_x, +_bar_y, _bar_x + bar_width, +_bar_y - hp_bar_height*(global.mainch_hp/global.mainch_max_hp), false);
draw_set_color(c_white);
//draw_hp
//draw_set_font(healthbar_font);
draw_text_ext_transformed_color(_bar_x, _bar_y-20 + bar_width, string(round(global.mainch_hp)), 0, 40, 1, 1, 0, c_white, c_white, c_white, c_white, healthbar_alpha);
draw_set_alpha(1);
draw_set_font(Font_main);
//draw_text(0, 200, healthbar_alpha);


//draw_text(camx, camy, "i frames: " + string(global.invisibility_time));
*/
#endregion

//---------------draw hp cone------------------//

var camx = camera_get_view_x(view_camera[0]);
var camy = camera_get_view_y(view_camera[0]);
var spr = Spr_health_bar_cone;
var spr_w = sprite_get_width(spr);
var spr_h = sprite_get_height(spr);

var gap = 15;

if instance_exists(Obj_textbox){draw_set_alpha(0)};

draw_sprite(Spr_health_bar_cone, 0, camx, camy);
draw_set_font(healthbar_font);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_text_transformed(camx + spr_w + gap, camy + spr_h/2, string(global.mainch_hp) + "/" + string(global.mainch_max_hp), 1, 1, 0);
draw_set_font(Font_main);

draw_set_halign(fa_left);
draw_set_valign(fa_top);

//--------------draw vanilla force---------------//
var spr_vf = Spr_vanilla_force;
var vf_h = abs(sprite_get_bbox_bottom(spr_vf) - sprite_get_bbox_top(spr_vf));
if (global.vanilla_force_current / global.vanilla_force_max) < (global.mainch_vf_heal_price/global.vanilla_force_max) {
	draw_set_alpha(0.5);
}
draw_sprite(spr_vf, 0, camx + vf_xoffset, camy + vf_yoffset);
draw_set_color(c_white);
draw_rectangle(camx + vf_xoffset + sprite_get_bbox_left(spr_vf), camy + vf_yoffset + sprite_get_bbox_bottom(spr_vf), camx + vf_xoffset + sprite_get_bbox_right(spr_vf) , camy + vf_yoffset + sprite_get_bbox_bottom(spr_vf) - (global.vanilla_force_current / global.vanilla_force_max)*vf_h, false);
draw_set_color(c_white);

draw_set_alpha(1);