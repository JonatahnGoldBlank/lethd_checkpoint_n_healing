// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

//still need to check if it works i just don't have the mental powers
function Scr_destroy_when_out_of_room(){

	if sprite_index != noone {
		if ((x + sprite_get_width(sprite_index)) < 0) || ((x - sprite_get_width(sprite_index)) > room_width)
		|| ((y + sprite_get_height(sprite_index)) < 0) || ((y - sprite_get_height(sprite_index)) > room_height)
		{
			instance_destroy();
		}
	}
}

function Scr_detroy_when_out_of_view() {
	
	if sprite_index != noone {
		if ((x + sprite_get_width(sprite_index)) < camera_get_view_x(view_camera[0])) || ((x - sprite_get_width(sprite_index)) > (camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])))
		|| ((y + sprite_get_height(sprite_index)) < camera_get_view_y(view_camera[0])) || ((y - sprite_get_height(sprite_index)) > (camera_get_view_y(view_camera[0]) + camera_get_view_height(view_camera[0])))
		{
			instance_destroy();
		}
	}
}
	
