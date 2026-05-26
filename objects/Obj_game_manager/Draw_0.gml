var camx = camera_get_view_x(view_camera[0]);
var camy = camera_get_view_y(view_camera[0]);

var coin_spr = Spr_coin_icon;
var coin_w = sprite_get_width(coin_spr);
draw_set_alpha(coins_alpha);
draw_sprite(coin_spr, image_index, camx, camy);
draw_text(camx + coin_w + 10, camy + 15, string(displayed_coins));
draw_set_alpha(1);
//draw_text(camera_get_view_x(view_camera[0])+60, camera_get_view_y(view_camera[0])+100, global.camera_freeze)