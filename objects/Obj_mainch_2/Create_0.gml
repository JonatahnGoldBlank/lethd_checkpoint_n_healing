//custom functions for player
function setOnGround(_coyoteVal = true)
{
	if _coyoteVal = true
	{
	onGround = true;
	coyoteHangTimer = coyoteHangFrames;
	} else {
		onGround = false;
		myFloorPlat = noone;
		coyoteHangTimer = 0;
	}
}

function checkForSolidPlatform(_x, _y)
{
	//create a return variable
	var _rtrn = noone;
	//we must not be moving upwards, and then we check for normal collision
	if yspd >= 0 && place_meeting(_x, _y, Obj_semiSolidPlat)
	{
		//create a ds list to store all colliding instances of 	Obj_semiSolidPlat
		var _platList = ds_list_create();
		var _listSize = instance_place_list(_x, _y, Obj_semiSolidPlat, _platList, false);
		
		//loop through the colliding instances and only return if one of it's top is below the player
		for (var i = 0; i < _listSize; i ++)
		{
			var _listInst = _platList[| i];
			if _listInst != forgetSemiSolid && floor(bbox_bottom) <= ceil(_listInst.bbox_top - _listInst.yspd)
			{
				//return the id of a semisolid platform
				_rtrn = _listInst;
				//exit the loop early
				i = _listSize;
			}
		}
		
		//destroy ds list to free memory
		ds_list_destroy(_platList);
	}
	
	//return our variable
	return _rtrn;
}



depth = -30;


//controls setup
controlsSetUp();


//sprites
standspr = Spr_mainch_stand;
walkspr = Spr_mainch_walk;
runspr = Spr_mainch_run;
jumpspr = Spr_mainch_jump;
crouchspr = Spr_mainch_crouch;
climbupspr = Spr_mainch_climb;
climbdownspr = Spr_mainch_climb_down;



//moving
face = 1;
moveDir = 0;
runType = 0;
moveSpd[0] = 4;
moveSpd[1] = 6;
xspd = 0;
yspd = 0;

//state variables
crouching = false;
crouching_spd = 2;
icecream_sauce_spd = 1;

//jumping
grav = 0.5;
termVel = 7;
onGround = true;
jumpMax = 2;
jumpCount = 0;
jumpHoldTimer = 0;
//jump values for each successive jump
jumpHoldFrames[0] = 14; //controls the height of the jump
jumpspd[0] = -4.15;
jumpHoldFrames[1] = 7; //controls the height of the second jump
jumpspd[1] = -3.7;

//coyote time
	//hang time
	coyoteHangFrames = 5;
	coyoteHangTimer = 0;
	//jump buffer time
	coyoteJumpFrames = 5;
	coyoteJumpTimer = 0;


//moving platformes
myFloorPlat = noone;
earlyMovePlatXspd = false;
downSlopeSemiSolid = noone;
forgetSemiSolid = noone;
movePlatXspd = 0;
movePlatMaxYspd  = termVel; //how fast can the mainch a downwards moving platform
crushTimer = 0;
crushDeathTime = 60;

//ladder
on_ladder = false;
climbing_up = false;
climbing_down = false;

//dash setup
dashing = false;
dash_timer = 0; // for how much time you dash
dash_spd = 10;
dash_max_length = 100; //length of the dash in pixels
dash_min_length = 30;
can_dash = true;
dash_cooldown = 0; //so you won't be able to dash it through all the time while on ground
//*the 30 represents how many fps you stay unable to dash after dashing on the ground
dash_cool = false;

//attack setup
attacking = false;
n_attack_timer = 0.4 * 60; //how much time the normal attack lasts
attack_side = 1;
u_attack_timer = 0.3 * 60; //how much time the upper attack lasts
pogo_attack_time = 0.5 * 60; //how much time the pogo attack lasts
pogo_attack_timer = pogo_attack_time;

n_attack = false;
u_attack = false;
pogo_attack = false;

//parachute gravity
parachute_grav = 0.25;

wallgrab = false;
wallslide_spd = 0.05;

bounceDirx = 0;
bounceDiry = 0;
bouncexSpd = 5;
bounceySpd = 5;
bounceytimer = 60;
bounce_velocity = 0.95;
bounce_cooldown = 3 * 60;

dive_cooldown_val = 60 * 0.5;
dive_cooldown = 60 * 0.5;
dive_spd = 22;
dived = false;
crashed = false;

enum player_state {
	state_idle,
	state_dash,
	state_crouch,
	state_wallgrab,
	state_bounceback,
	state_dive, 
	state_ladder,
	state_hit,
	state_dead,
	state_pogo,
	state_ski,
	state_empty,
	state_heal
}

state_index = player_state.state_idle;


deathcheck = false;

can_be_damaged = true;
inv_time = 60;
inv_timer = 0;

hitjump_time = 22;
hitjump_timer = hitjump_time;
hitjumpspd = 4;
got_hit = false;

pogo_bounce_time = 26;
pogo_bounce_timer = pogo_bounce_time;

//ski setup
current_ski_spd = 0;

enum ski_state {
	ski_state_idle,
	ski_state_jump,
	ski_state_hurt,
	ski_state_ramp
}

ski_state_index = ski_state.ski_state_idle;
ski_ground_y = 0; //where to draw the shadow
ski_slide_spd = 6;
ski_grav = 0.5;

//jump setup
ski_jump_h = -3;
ski_jump_spd = ski_jump_h;
ski_shadow_y = y;
ski_jumping = false;

//dodging
ski_dodge_d = 20;
ski_dodge_offset = 0;

//ramp setup
ski_ramp_h = -5;
ski_ramp_spd = ski_ramp_h;
ski_ramping = false;
ski_hit = false;
ski_hit_time = 1.5 * 60;
ski_hit_timer = ski_hit_time;


invisibility_timer = global.invisibility_frames;
taking_damage = false;



//-----------sound control -----------//
time_snd_step = 0.3 * 60; //difference time between step to step
time_snd_runstep = 0.15 * 60;
timer_snd_step = time_snd_step;
timer_snd_runstep = time_snd_runstep;

//--------------visuals------------------//
//blink when damaged
flashAlpha = 0;
flash_happened = false;
flashColor = c_red;

//dash aftreimages
dash_afterimage_time = 3;
dash_afterimage_timer = dash_afterimage_time;

can_doublejump_scrnshake = true;

//blink animation for when hurt
blink_time = global.invisibility_frames;
blink_interval = 8;

//warping
is_warping = false;

//death
sent_to_die = false;

//stun checks for dialogue and cutscenes
textbox_stunned = false;
warp_stunned = false;

//Scr_game_load();
//show_debug_message("Twywy");












/*
if global.remain == true
{
	sprite_index = standspr;
	xspd = 0;
	yspd = 0;
	moveDir = 0;
	moveSpd[0] = 0;
	moveSpd[1] = 0;
	crouching = false;
	jumpspd[0] = 0;
	jumpspd[1] = 0;
	crouching_spd = 0;
}

















