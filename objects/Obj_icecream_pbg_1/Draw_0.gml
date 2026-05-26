var cam_x = camera_get_view_x(view_camera[0]);
var cam_y = camera_get_view_x(view_camera[0]);

draw_sprite_tiled(Spr_pbg_tiled_1, 0, cam_x + bg_x, cam_y + bg_y);

var spr_width = sprite_get_width(Spr_pbg_icecream_1);
var spr_height = sprite_get_height(Spr_pbg_icecream_1);

draw_sprite_tiled(Spr_pbg_icecream_1, image_number, cam_x + spr_x, cam_y + spr_y);