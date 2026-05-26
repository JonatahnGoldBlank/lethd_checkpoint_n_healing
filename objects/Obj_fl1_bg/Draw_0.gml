//draw_sprite_tiled(spr_bg, image_index, xx, yy);

var camx = camera_get_view_x(view_camera[0]);
var camy = camera_get_view_y(view_camera[0]);
var _p = 0.3;
draw_sprite_tiled(spr_bg, image_index, camx*_p, camy*_p);

draw_sprite_tiled(spr_pillars, 1, camx*(_p*0.5), 0);
draw_sprite_tiled(spr_pillars, 0, 0, 0);