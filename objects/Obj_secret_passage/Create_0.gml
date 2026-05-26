//when there;s a secret wall, we want that when the player get closer to object, while not touching it perhaps
//it will become invisble.
//we need to choose from what direction of the player, the wall will reveal itself, since the player can
//be for an instance really close to the wall, but no on the side from which it is opened
image_alpha = 1;
depth = 99;
image_speed = 0;

from_right = false;
from_left = false;
from_up = false;
from_down = false;

distance_reveal = 30; //the distance from which the wall will dissapear akthough the player didn't touvh the wall

//for a nice fadeout

opacity = 1;
fade_duration = 20; //the whole time it will take to fade the wall out
fade_timer = 20; //the current level of tranparency

global.fake_tiles_alpha = 1;
global.u_fake_tiles_alpha = 1;

//make sure the object is transparent if the player is already on it
if (place_meeting(x, y, Obj_mainch_2)){
	fade_timer = 0;
}

layer_name = "Tiles_secret";
layer_id = layer_get_id(layer_name);
if (layer_exists(layer_get_id(layer_name))){
	global.u_fake_tiles_alpha = shader_get_uniform(Shd_transparent_layer, "alpha");
	layer_script_begin(layer_id, Scr_fake_tiles_alpha_set);
	layer_script_end(layer_id, Scr_fake_tiles_alpha_reset);
}