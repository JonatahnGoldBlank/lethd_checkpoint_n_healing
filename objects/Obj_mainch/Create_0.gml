//custom functions for player
function setOnGround(_coyoteVal)
{
	if _coyoteVal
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
crushDeathTime = 10;


global.moving = false;
global.allow_moving = noone;

deathcheck = false;

can_be_damaged = true;
inv_time = 60;
inv_timer = 0;




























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

















