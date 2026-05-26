move_spd = 0.6;
face = 1;
grav = 2;
hp = 30;
immune = false;
damage = 10;

blink_time = 0;
blink_interval = 4;

spr_idle = Spr_cherry_enemy_idle;
spr_exploding = Spr_cherry_enemy_exploding;
spr_exploded = Spr_cherry_enemy_exploded;

explode_countdown_time = 2*60;
explode_countdown_timer = explode_countdown_time;

exploding_time = 2*60;
exploding_timer = exploding_time;

rad = 120;

can_hurt = true;

function state_idle(){
	can_hurt = true;
	sprite_index = spr_idle;
	Scr_patron(move_spd, grav, face);
	if instance_exists(Obj_mainch_2)
	{
		var xx = Obj_mainch_2.x;
		var yy = Obj_mainch_2.y;
		if point_in_circle(xx, yy, x, y, rad){
			if (instance_exists(Obj_mainch_2)){
				if ((Obj_mainch_2.bbox_top < bbox_bottom) && (Obj_mainch_2.bbox_bottom > bbox_top))
				|| ((Obj_mainch_2.bbox_bottom < bbox_bottom) && (Obj_mainch_2.bbox_bottom > bbox_top)) {
					state_index = state_freeze;
				} 
			}
		}
	}
}

function state_freeze(){
	can_hurt = true;
	sprite_index = spr_exploding;
	explode_countdown_timer --;
	
	image_alpha = explode_countdown_timer/explode_countdown_time;
	
	if (explode_countdown_timer < 0){
		state_index = state_explode;
		explode_countdown_timer = explode_countdown_time;
	}
}

exploded = false;
function state_explode(){
	can_hurt = true;
	image_alpha = 1;
	if !exploded
	{
		instance_create_depth(x, y, depth, Obj_explosion_coll_enemy);
		Scr_screen_shake(2*60, 2, 2);
		exploded = true;
	}
	sprite_index = spr_exploded;
	
	exploding_timer --;
	if (exploding_timer < 0){
		state_index = state_idle;
		exploded = false;
		exploding_timer = exploding_time;
	}
};
	
fall_spd = 1;
vspd = 0;
fallgrav = 0.5;
dir = 30;
died = false;

function fall_off(){
	can_hurt = false;
	if !died {
		vspd = -3;
		died = true;
	}
	sprite_index = spr_exploding;
	image_angle = 30*face;
	image_alpha = 1;
	x -= fall_spd*face;
	vspd += fallgrav;
	y += vspd;
	//image_alpha -= 0.01;
	//if (image_alpha < 0.2){
	//	instance_destroy();
	//}
}

state_index = state_idle;