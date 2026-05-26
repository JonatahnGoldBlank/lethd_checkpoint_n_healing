// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Scr_wave(from, to, duration, offset){
	/// @desc wave(from, to, duration, offset, time)
	/// @arg from
	/// @arg to
	/// @arg duration
	/// @arg offset
	/// @arg time

	var _wave = (to - from) * 0.5;

	return from + _wave + sin((((current_time * 0.001) + duration * offset) / duration) * (pi * 2)) * _wave;
}

function Scr_squiggly () {
	image_xscale = lerp(image_xscale, 1, 0.1);
	image_yscale = lerp(image_yscale, 1, 0.1);
}

function Scr_mainch_alpha_hit() { //make the player blink to indicate they have been hit
	if instance_exists(Obj_mainch_2) {
	/*	var _hit_timer = Obj_mainch_2.invisibility_timer
		if (global.invisibility_frames > _hit_timer){ //player has been hit
			var _dur = (_hit_timer/global.invisibility_frames);
			image_alpha = Scr_wave(1, 0.4, _dur/5, 0);
			//show_debug_message(_dur);
		}
		if ( _hit_timer = global.invisibility_frames ) {
			image_alpha = 1;
		}*/
		
	}
}

function Scr_lightburst () {
	ps = part_system_create();
	part_system_depth(ps, depth - 1);
	
	pt_ring = part_type_create();
	part_type_shape(pt_ring, pt_shape_circle);
	part_type_size(pt_ring, 0.3, 0.6, 0, 0);
	part_type_scale(pt_ring, 1, 1);
	part_type_color2(pt_ring, c_white, c_silver);
	part_type_alpha3(pt_ring, 1, 0.6, 0.2);
	part_type_speed(pt_ring, 2, 4, 0, 0);
	part_type_direction(pt_ring, 0, 360, 0, 0);
	part_type_gravity(pt_ring, 0, 270);
	part_type_life(pt_ring, 20, 40);
	part_type_blend(pt_ring, true);
	
}
	
function Scr_blink (_blink_time, _blink_interval){
	_blink_time = blink_time;
	_blink_interval = blink_interval;
	if (blink_time > 0){
		blink_time --;
		visible = (blink_time div blink_interval) mod 2 == 0;
		if (blink_time <= 0){
			visible = true;
		}
	}
}