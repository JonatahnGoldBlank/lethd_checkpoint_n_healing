event_inherited();

controlsSetUp();

my_life = 400;
face = 1;
flash_alpha = 0;

level_bow = 0;//0: bow
level_jump = 1;//1: jump attack
level_floor = 2;//2: spoon floor attack
level_mini_spoons = 3;

attack_level = level_bow; //indicating the type of the last attack performed so the object will now what attack to do next

immune = false;

battle_snd = Snd_spoonleader_battle_theme;

//--------helper functions-------//
Scr_takedamage = function(){
	if place_meeting(x, y, Obj_player_att_parent) && !immune{
		my_life -= global.damage;
		immune = true;
	}
	if !(instance_exists(Obj_player_att_parent)){
		immune = false;
	}
}

Scr_opendoors = function() {
		//open the closed doors
	if (door_unlock_timer >= 0){
		door_unlock_timer --;
	}
	if (door_unlock_timer <= 0){
		door_unlock_timer = 0;
		if (instance_exists(Obj_closingdoor)){
			with (Obj_closingdoor){
				state_index = state_open;
			}
		}
	}
}

Scr_closedoors = function() {
	if (instance_exists(Obj_closingdoor)){
		with (Obj_closingdoor){
			state_index = state_closed;
		}
	}
}

Scr_dealdamage = function() {
	var d = 15;
	if place_meeting(x, y, Obj_mainch_2) && can_hurt {
		Scr_mainch_hp_deal(d);
	}
}

state_intro = function(){
	can_hurt = false;
	var trigger_d = 120;
	if instance_exists(Obj_mainch_2){
		if (Obj_mainch_2.x > x - trigger_d) && (Obj_mainch_2.x < x + trigger_d){
			Scr_closedoors();
			//play sound
			if !(audio_is_playing(battle_snd)) {audio_play_sound(battle_snd, 1, true)};
			state_index = state_idle;
		}
	}
	
}


rest_time = 60; //time between attacks to do nothing
rest_timer = rest_time;

state_idle = function(){
	can_hurt = true;
	sprite_index = Spr_spoon_leader_idle;
	Scr_takedamage();
	Scr_dealdamage();
	rest_timer --;
	//face the player half through because if think it'll look nice
	if (instance_exists(Obj_mainch_2)){
		if (rest_timer <= rest_time/2) {face = sign(Obj_mainch_2.x - x)};
	}
	
	if (rest_timer <= 0){
		rest_timer = rest_time;
		
		switch (attack_level){
			case level_bow:
			state_index = state_bow;
			break;
			case level_jump:
			state_index = state_jump;
			break;
			case level_floor:
			state_index = state_floorattack;
			break;
			case level_mini_spoons:
			state_index = state_mini_spoons;
			break;
		}
	}
}

jumping = false;
jump_buffer_time = 1.5*60;
jump_buffer_timer = jump_buffer_time;
jump_count = 0; //increases with every jump in one jump attack round
max_jumps = 1; //max number of jumps per turn

state_jump = function(){
	can_hurt = true;
	Scr_takedamage();
	Scr_dealdamage();
	//set face
	var l_bound = 90;
	var r_bound = room_width - 90;
	var jump_dist = 150;
	//turn around if about to jump into a wall
	if (x + jump_dist > r_bound) && face == 1 {face = -1};
	if (x - jump_dist < l_bound) && face == -1 {face = 1};
	
	
	if !jumping {
		sprite_index = Spr_spoon_leader_bent;
		if (jump_count < max_jumps){
			image_speed = 1;
		} else
		{
			image_speed = 1;
			if image_index > 3 {
				image_index = 0;
			}
		}
	}
	
	if (jump_count < max_jumps) && !jumping{
		if (image_index > image_number - 1){
			image_speed = 0;
		
			//perform jump
			jumping = true;
			gravity = 0.05;
			speed = 3;
			direction = 90;
			hspeed = 1*face;
		}
	}
	//land on the ground
	if jumping {
		sprite_index = Spr_spoon_leader_jump;
		var floor_y = room_height - 90;
		if (y > floor_y) {
			vspeed = 0;
			hspeed = 0;
			image_index = 1;
			gravity = 0;
			speed = 0;
			y = floor_y;
			//---end jump---//
			jumping = false;
			jump_count ++;
			//---screen shake---//
			Scr_screen_shake(60, 1, 2);
			//land sound
			audio_play_sound(Snd_impact_wood, 1, false, 0.6, 0, 0.8);
			//---floor blasts---//
			var r_blast = instance_create_depth(x + 15, y , depth, Obj_mid1_blast);
			var l_blast = instance_create_depth(x - 15, y , depth, Obj_mid1_blast);
			l_blast.dir = -1;
		}
	}
	
	//if the mxa number of jumps was done, get ready to change state
	if (jump_count >= max_jumps){
		//start the hump buffer time before going back to the idle state
		jump_buffer_timer --;
	}
	//get back to idle state
	if (jump_buffer_timer <= 0){
		jump_count = 0;
		jump_buffer_timer = jump_buffer_time;
		//insert next attack
		attack_level = level_floor;
		state_index = state_idle;
	}
}

found_safe_spaces = false;
random_space_1 = 0;
random_space_2 = 0;

space_valid = true;
floor_spoons_spawn_time = 0.25*60;
floor_spoons_spawn_timer = floor_spoons_spawn_time;
floor_spoons_created = false;
floor_att_over = false;

y_floor = 450;

back_alpha = 1;
state_floorattack = function(){
	can_hurt = false;
	if !floor_att_over {
		if (back_alpha > 0.5){
			back_alpha -= 0.05;
		}
	}
	
	//find one space on each side of the screen (10*30 and 10*30)
	if !(found_safe_spaces){
		random_space_1 = irandom_range(0, 4);
		random_space_2 = irandom_range(5, 9);
	}
	
	var att_x_offset = 90; //what x to start the attack from
	var total_w = 10; //*30
	var unit_w = 60; //width of each spoon
	if (!floor_spoons_created){
		for (var i = 0; i < total_w; i ++){
			if (i == random_space_1) || (i == random_space_2){
				space_valid = false;
			} else space_valid = true;
			if (space_valid){
				var pierce = instance_create_depth(att_x_offset + unit_w*i, y_floor, depth, Obj_spoon_floor_pierce_attack);
			}
		}
	floor_spoons_created = true;
	}
	
	if floor_spoons_created && !instance_exists(Obj_spoon_floor_pierce_attack){
		floor_att_over = true;
	}
	
	
	if floor_att_over {
		if !floor_att_over {
			if (back_alpha <= 1){
				back_alpha += 0.05;
			}
		}
		found_safe_spaces = false;
		floor_att_over = false;
		space_valid = true;
		floor_spoons_created = false;
		attack_level = level_mini_spoons;
		state_index = state_idle;
	}
}

my_bow_count = 0;
my_bow_max = 3; //starting from 0, maximum amount of bows for the boss to do in one turn
bow_flag = false;
player_bow_count = 0;
bow_buffer_time = 3*60; //time to let the player bow after my bow is over
bow_buffer_timer = bow_buffer_time;

bow_mercy_amount = 25; //out of 100, how much mercy to gain after one bow turn 
my_mercy_counter = 0; //how much mercy was gained (out of 100)

state_bow = function(){
	can_hurt = true;
	Scr_takedamage();
	Scr_dealdamage();
	//face the player
	if (instance_exists(Obj_mainch_2)){
		face = sign(Obj_mainch_2.x - x);
	}
	//--------------------animation------------------//
	if (my_bow_count < my_bow_max){
		sprite_index = Spr_spoon_leader_bow;
	}
	//bow 3 times
	var frame = floor(image_index);
	if (frame == image_number - 1){
		if !bow_flag {
			my_bow_count ++;
			bow_flag = true;
		}
	} 
	if (frame != image_number - 1) {bow_flag = false};
	
	//------------track player bow inputs-------------//
	if (keyboard_check_pressed((vk_down))){
		player_bow_count ++;
	}
	
	//if player bowed enough times, then:
	//----------increase the mercy meter and go to the blush state------------//
	if (player_bow_count >= my_bow_max){
		state_index = state_blush;
		bow_buffer_timer = bow_buffer_time;
		my_bow_count = 0;
		player_bow_count = 0;
		//increase meter
		my_mercy_counter += bow_mercy_amount;
		//create floating text indicating the meter increased
		instance_create_depth(
		x,
		y,
		depth - 1,
		Obj_floating_text,
		{font: Font_main, float_col: c_lime, float_text: (string(bow_mercy_amount) + "%")}
		);
		//insert next attack
		attack_level = level_jump;
		state_index = state_blush;
	}
	
	//change animation when stopping to bow and start the buffer time
	if (my_bow_count > my_bow_max) {
		bow_buffer_timer --;
		sprite_index = Spr_spoon_leader_idle;
	}
	
	if (bow_buffer_timer <= 0){
		bow_buffer_timer = bow_buffer_time;
		my_bow_count = 0; //reset bow count
		//insert next attack
		attack_level = level_jump;
		state_index = state_idle;
	}
}

state_blush = function(){
	can_hurt = true;
	Scr_takedamage();
	Scr_dealdamage();
	sprite_index = Spr_spoon_leader_blush;
	//wait a bit, it really doesn't matter exactly how long but let's use the bow buffer time cus it's already set
	bow_buffer_timer --;
	if (bow_buffer_timer <= 0){
		//first, check if the leader was spared enough times and the battle can be ended
		if (my_mercy_counter >= 100) {state_index = state_spared}
		else {
			bow_buffer_timer = bow_buffer_time;
			state_index = state_idle;
		}
	}
}

state_mini_spoons = function(){
	var spoons_amt = 3;
	var mini_spoon_y = 3*30;
	var mini_spoon_xoffset = 3*30;
	for (var i = 0; i < spoons_amt; i ++){
		instance_create_depth(irandom_range(mini_spoon_xoffset, room_width - mini_spoon_xoffset) ,mini_spoon_y, depth - 1, Obj_mini_spoon_follow);
	}
	state_index = state_idle;
	attack_level = level_bow;
}

defeat_half_r_x = 0;
defeat_half_r_y = 0;

defeat_half_l_x = 0;
defeat_half_l_y = 0;

defeat_half_angle = 0;
defeat_half_vspd = 1.7;
defeat_half_grav = 0.5;
defeat_half_hspd = -15;

crown_vspd = 1.5;
crown_x = 0;
crown_y = 0;
crown_x_bound = 550; //the point beyond wich the crown can't be thrown so it would land where the spoons gather
crown_on_ground = false;
crown_spawn_y = -190; //where the crown should spawn relative to the body
crown_img_spd = 1;
crown_angle = 0;
crown_stopped = false;

state_defeat = function(){
	
	//stop music
	if audio_is_playing(battle_snd){
		audio_sound_gain(battle_snd, 0, 60);
	}
	
	//move the right half apart
	defeat_half_r_x += defeat_half_vspd;
	defeat_half_hspd += defeat_half_grav;
	defeat_half_r_y += defeat_half_hspd;
	
	//move the left half apart
	defeat_half_l_x += defeat_half_vspd*(-1); //flying to the other side
	defeat_half_l_y += defeat_half_hspd;
	
	//throw crown
	if ((x + crown_x) < crown_x_bound){
		crown_x += crown_vspd;
	} else {
		crown_stopped = true;
	}
	
	if ((y + crown_spawn_y + crown_y) < (y_floor)){ //make the crown stop falling once it reaches the floor
		if !crown_on_ground {
			crown_y += defeat_half_hspd*(0.7); //just a majic number so it won't be stiff
		}
	} else {
		crown_on_ground = true;
	}
	if (crown_on_ground){
		crown_y = y_floor - y - crown_spawn_y;
		crown_img_spd = 0;
		if !(crown_stopped){
			crown_angle = - 30;
		} else {crown_angle = 0};
	}
	
	
	
	
	
	can_hurt = false;
	sprite_index = Spr_spoon_leader_defeat_r;
	global.plot.spoon_leader = BOSS_DEFEATED;
	Scr_opendoors();
}

state_defeat_spoons_gathering = function(){
	can_hurt = false;
	sprite_index = Spr_spoons_gathering;
}
	
door_unlock_time = 2.5*60;
door_unlock_timer = door_unlock_time;

state_spared = function(){
	//stop music
	if audio_is_playing(battle_snd){
		audio_sound_gain(battle_snd, 0, 60);
	}
	can_hurt = false;
	if global.plot.spoon_leader == BOSS_SPARED {
		sprite_index = Spr_spoon_leader_bow;
		image_speed = 0;
		image_xscale = face;
		image_index = 2;
	}
	sprite_index = Spr_spoon_leader_bow;
	
	if (image_index >= 2){
		image_speed = 0;
		image_index = 2;
		global.plot.spoon_leader = BOSS_SPARED;
	}
	Scr_opendoors();
	
}

if global.plot.spoon_leader == BOSS_EMPTY {
	state_index = state_intro;
}


if global.plot.spoon_leader == BOSS_SPARED {
	state_index = state_spared;
}
if (global.plot.spoon_leader == BOSS_DEFEATED){
	state_index = state_defeat_spoons_gathering;
}