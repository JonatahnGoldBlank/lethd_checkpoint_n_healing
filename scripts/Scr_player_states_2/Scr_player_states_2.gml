function Scr_player_states_2(){
	switch (Obj_mainch_2.state_index) {
		
		case player_state.state_idle:
		getControls();

//get out of solid moving platforms that have positioned into the player in the begin step event
var _rightWall = noone;
var _leftWall = noone;
var _bottomWall = noone;
var _topWall = noone;
var _platList = ds_list_create();
var _listSize = instance_place_list(x, y, Obj_movePlat, _platList, false);

//loop through all colliding move plats

for (var i = 0; i < _listSize; i ++)
{
	var _listInst = _platList[| i];	

	//find closest walls in each direction
		//right walls
		if _listInst.bbox_left - _listInst.xspd >= bbox_right-1
		{
			if !instance_exists(_rightWall) || _listInst.bbox_left < _rightWall.bbox_left
			{
				_rightWall = _listInst;	
			}
		}
		//left walls
		if _listInst.bbox_right - _listInst.xspd <= bbox_left+1
		{
			if !instance_exists(_leftWall)	|| _listInst.bbox_right > _leftWall.bbox_right
			{
				_leftWall = _listInst;	
			}
		}
		//bottom walls
		if _listInst.bbox_top - _listInst.yspd >= bbox_bottom-1
		{
			if !instance_exists(_bottomWall) || _listInst.bbox_top < _bottomWall.bbox_top
			{
				_bottomWall = _listInst;	
			}
		}
		//top walls
		if _listInst.bbox_bottom - _listInst.yspd <= bbox_top+1
		{
			if !instance_exists(_topWall) || _listInst.bbox_bottom > _topWall.bbox_bottom
			{
				_topWall = _listInst;	
			}
		}
}
//destroy the list to  free memory
ds_list_destroy(_platList);




//get out og the walls
	//right wall
	if instance_exists(_rightWall)
	{
		var _rightDistance = bbox_right -x;
		x = _rightWall.bbox_left - _rightDistance;
		//show_debug_message("yright");
	}
	//leftwall
	if instance_exists(_leftWall)
	{
		var _leftDistance = x - bbox_left; 
		x = _leftWall.bbox_right  + _leftDistance;
		//show_debug_message("yupleft");
	}
	//bottom walls
	if instance_exists(_bottomWall)
	{
		var _bottomDistance = bbox_bottom - y;
		y = _bottomWall.bbox_top - _bottomDistance;
	}
	//top walls (includes collision for polish and crouching features)
	if instance_exists(_topWall)
	{
		var _upDistance = y - bbox_top;
		var _targetY = _topWall.bbox_bottom + _upDistance;
		//check if ther is not a wall inthe way
		if !place_meeting(x, _targetY, Obj_wall)
		{
			y = _targetY;	
		}
	}

//don't get left behind by my moving platforms
earlyMovePlatXspd = false;
if instance_exists(myFloorPlat) && myFloorPlat.xspd !=0 && !place_meeting(x, y + movePlatMaxYspd+1, myFloorPlat)
{
	var _xCheck = myFloorPlat.xspd;
	//go ahead and move ourselves back onto that platform if there is no wall in the way
	if !place_meeting(x + _xCheck, y, Obj_wall)
	{
		x += _xCheck
		earlyMovePlatXspd = true;
	}
}


//crouching
	//transition to crouch
	//manual = downkey | automatic =  wall collision
		if onGround && (downkey || place_meeting(x, y, Obj_wall)) && !place_meeting(x, y, Obj_elevator)
		{
			crouching = true;
		}
		
		//change collision  mask
		if crouching {mask_index = crouchspr};
		//transition out of crouching
			//manual = !downkey | automatic = !onGround
			if crouching && (!downkey || !onGround)
			{
				//check if i CAN uncrouch
				mask_index = standspr;
				//uncrouch if there is no solid wall in the way
				if !place_meeting(x, y, Obj_wall)
				{
					crouching = false;	
				}
				//go back to crouching mask_index if we can't uncrouch
				else
				{
					mask_index = crouchspr;
				}
			}
			//automatic uncrouch when in the air
			/*if !onGround
			{
			//check if i CAN uncrouch
				mask_index = standspr;
				//uncrouch if there is no solid wall in the way
				if !place_meeting(x, y, Obj_wall)
				{
					crouching = false;	
				}
				//go back to crouching mask_index if we can't uncrouch
				else
				{
					mask_index = crouchspr;
				}
			}/*/


//X movement
	//direction
	moveDir = rightkey - leftkey;
	
	//get my face
	if moveDir != 0 {face = moveDir};

	//----------------get x speed
	runType = runKey;
	// if (certain level) {runtype = 1} //that will make the mainch run always through s certain phase
	xspd = moveDir * moveSpd[runType];
	
	if crouching { xspd = moveDir * crouching_spd}; //--------code to slow movement if crouching---------------//
	
	//treadmill code + speed
	if place_meeting(x, y + 1, Obj_treadmill)
	{
		if instance_exists(Obj_treadmill){
			xspd = moveDir * moveSpd[runType] + Obj_treadmill.tread_spd;
		}
	}
	
	//ice_creamsauce collision + speed
	if place_meeting(x, y + 1, Obj_icecream_sauce) {
		xspd = moveDir * icecream_sauce_spd;
	}
	
	

	

	//x collision
	var _subPixel = 1;
	
	if place_meeting(x + xspd, y, Obj_wall)
	{
		//first check if there's a slope to go up on
		if !place_meeting(x + xspd, y - abs(xspd)-1, Obj_wall)
		{
			while place_meeting(x + xspd, y, Obj_wall)	{y-= _subPixel};
		}
		//if there is no slope, regular collision
		else {
			//next, check for ceiling slopes, otherwise, do a regular collision
			//ceiling slopes
			if !place_meeting (x + xspd, y + abs (xspd) + 1, Obj_wall)
			{
				while place_meeting(x + xspd, y, Obj_wall) {y += _subPixel};
			}
		//normal collision
		else {
			//scoot up to wall precisely
			var _pixelCheck = _subPixel * sign(xspd);
			while !place_meeting( x + _pixelCheck, y, Obj_wall)
			{
				x += _pixelCheck;	
			}
			//wall grab
			//var horiwall = instance_place(x + xspd, y, Obj_wall);
			//if (!position_meeting((sign(xspd) == 1) ? 
			//horiwall.bbox_left : horiwall.bbox_right, horiwall.bbox_top - 1, Obj_wall)){
			//if jumpKeyPressed {
			//	show_debug_message("dvfdf");
			//	state_index = player_state.state_wallgrab;
			//	}
			//}
			if !onGround {
			if place_meeting(x + face, y - 1, Obj_wallGrab) && !place_meeting(x, y, Obj_movePlat) && dashKeyPressed{
					wallgrab = true;
				}
			} else {
				wallgrab = false;
			}
		
			if wallgrab {//state_index = player_state.state_wallgrab
				state_index = player_state.state_wallgrab;
			//	y += wallslide_spd;
			//	xspd = 0;
			//	grav = 0;
			//	yspd = 0;
			//	jumpCount = 0;
			//	if jumpKey {
			//		wallgrab = false;
			//		jumpCount = 0
			//		if !place_meeting(x + xspd, y, Obj_wall){
			//			jumpCount = 0;
			//		}
					
			//		};
				};
			
			//if wallgrab && (jumpKey){wallgrab = false};
			
			//if wallgrab {
			//	grav = 0;
			//}
			//set xspd to 0 in order to collide
			xspd = 0;	
		}
	}
}
	
	//go down the slope
	downSlopeSemiSolid = noone;
	if yspd >= 0 && !place_meeting(x + xspd, y+1, Obj_wall) && place_meeting(x + xspd, y + abs (xspd) + 1, Obj_wall)
	{
		//check for a semisolid in the way
		downSlopeSemiSolid = checkForSolidPlatform(x + xspd, y + abs(xspd)+1);
		//precisely move down slope if there isn't a semisolid in the way
		if !instance_exists(downSlopeSemiSolid)
		{
			while ! place_meeting(x + xspd, y + _subPixel, Obj_wall) { y += _subPixel};
		}
	}


	//move
	x += xspd;
	
			//dash movement
		//if !onGround {
		//enable dashing if crouching
		if can_dash &&!crouching {
			if dashKey {
				//screenshake
			//	Scr_screen_shake(0.05*60, 0.2, 1);
				randomize() {
					audio_play_sound(Snd_mainchDash, 1, false, 0.5, 0, random_range(0.7, 1.3));
				}
				can_dash = false;
				dash_timer = 8;
				dashing = true;
			}
		}
		
			
			if dashing {
				//collision
				sprite_index = Spr_mainch_dash;
				//show_message("1");
			dash_timer --;
			grav = 0;
			yspd = 0;
			xspd = 0;
			
			if dash_timer > 0 {
				if !place_meeting(x + (dash_spd * sign(face)), y, Obj_wall)
				{
				x += dash_spd * sign(face);
				}
				//fix to make the player able to dash if stand close to wall
				if place_meeting(x + (dash_spd * sign(face)), y, Obj_wall)
				{
					while(!place_meeting(x+sign(face), y, Obj_wall))
				x += 1*sign(face);
				}
				
			} else if dash_timer <= 0 {dashing = false};
			
			if place_meeting(x + dash_spd*sign(face), y, Obj_movePlat) {
				dash_timer = 0;
				dashing = false;
				can_dash = false;
			}
			//stop dash soundeffect if not dashing anymore
			
			
		//	while place_meeting(x + dash_spd*sign(face), y, Obj_movePlat){
		//		x += sign(face);
		//		y += sign(face);
		//	}
			//------create afterframes-----------//
			//manage timer
			dash_afterimage_timer--;
			if (dash_afterimage_timer <= 0){
				dash_afterimage_timer = dash_afterimage_time;
				//create particle
				if (instance_exists(Obj_afterimage)){
					part_particles_create(Obj_afterimage.particle_system, x, y, Obj_afterimage.particle_fade, 1);
					//show_debug_message("im here");
				}
			}
		} 
	//} else 
	if onGround && dashing {
		dash_cool = true; 
		//dash_cooldown = dash_timer + 25;
		}
		
		if dash_cool {
		//dash_cooldown = dash_timer + 25;
		dash_cooldown --;
			
			if dash_cooldown > 0
			{
				can_dash = false;
			} else {can_dash = true;
				dash_cool = false;
				//return the cooldown to the original value
				dash_cooldown = dash_timer + 20};
		} else
	if onGround && !dashing {can_dash = true;} //you can dash again after touching the ground
	
//-------------	

	if place_meeting(x, y - 1, Obj_lader) && !place_meeting(x, y + moveSpd[0], Obj_wall)
	{
		on_ladder = true;
		state_index = player_state.state_ladder;
	} //else if !place_meeting(x, y + moveSpd[0], Obj_lader) || (place_meeting(x, y + 1, Obj_semiSolidPlat) && place_meeting(x, y, Obj_lader)) {on_ladder = false};

	
	//if !on_ladder {
// Y movement 
	//gravity
	if coyoteHangTimer > 0
	{
		//count the timer down
		coyoteHangTimer --;	
	} else {
		//apply gravity to the player
		yspd += grav;
		//we're no longer on the ground
		setOnGround(false);
	}
	
	//reset/perpare jumping variables
	if onGround
	{
		jumpCount = 0;
		coyoteJumpTimer =  coyoteJumpFrames;
		jumpHoldTimer = 0;
	} else {
	//if the mainch is in the air, make sure they can't do an extra jump
		coyoteJumpTimer --;
		if jumpCount == 0 && coyoteJumpTimer <= 0 {jumpCount = 1};
		//----------------------------trying to stay in the air ---------------------//
		//if upkey
		//{
		//	yspd += parachute_grav;
		//}
	
	}
	
	//initiate the jump
	var _floorIsSolid = false;
	if instance_exists(myFloorPlat)
	&& (myFloorPlat.object_index == Obj_wall || object_is_ancestor(myFloorPlat.object_index, Obj_wall))
	{
		_floorIsSolid = true;	
	}
	
	//check for jump objects
	//if instance_exists(myFloorPlat)
	//&& (myFloorPlat.object_index == Obj_jumpy || object_is_ancestor(myFloorPlat.object_index, Obj_wall))
	//{
	//	if place_meeting(x, y + 1, Obj_jumpy)&& (!place_meeting(x, y, Obj_wall)){
	//		_floorIsSolid = true;	
	//	}
	//}
	
	//noraml jumps
	if (jumpKeyBuffered && jumpCount < jumpMax && (!downkey || _floorIsSolid)) //||
	//(jumpKeyBuffered && jumpCount < jumpMax && (!downkey || _floorIsSolid) && wallgrab)
	{
		//reset the buffer
		jumpKeyBuffered = false;
		jumpKeyBufferTimer = 0;
		
		//increase the number of performed jumps
		jumpCount ++;
		
		//set the jump hold timer
		jumpHoldTimer = jumpHoldFrames[jumpCount-1];
		
		//tell ourselves we're no longer on the ground
		setOnGround(false);
		coyoteJumpTimer = 0;
		
		//playsound
		audio_play_sound(Snd_mainchJump, 1, false, 1);
	}
	
	//jumpobjects jumps 
	
	if place_meeting(x, y + 1, Obj_jumpy){
	//if (_floorIsSolid)
	{
		//reset the buffer
		jumpKeyBuffered = false;
		jumpKeyBufferTimer = 0;
		
		// do not increase the number of performed jumps
		jumpCount = 1;
		
		//set the jump hold timer
		jumpHoldTimer =
		jumpHoldFrames[0];
		
		//tell ourselves we're no longer on the ground
		setOnGround(false);
		coyoteJumpTimer = 0;
	}
	}
	
	//cut off the jump by releasing the jump button
	if !jumpKey
	{
		jumpHoldTimer = 0;	
	}
	//jump based on the timer/holding the button
	if jumpHoldTimer > 0
	{
		//constantly set the yspd to be jumping speed
		yspd = jumpspd[jumpCount-1];
		//count down the timer
		jumpHoldTimer--;
	
	}
	
	//Y collision and movement
	//cap falling speed
	if yspd > termVel {yspd = termVel};
	
	
	//collision
	var _subPixel = 1;
	
	//upwards Y collision (with ceiling slopes)
	if yspd < 0 && place_meeting(x, y + yspd, Obj_wall)
	{
		//jump into the sloped ceiling
		var _slopeSlide = false;
		
		//slide up and left slope
		if moveDir == 0 && !place_meeting(x - abs (yspd)-1, y + yspd, Obj_wall)
		{
			while place_meeting(x, y + yspd, Obj_wall) {x -= 1};
			_slopeSlide = true;
		}
		
		//slide up and right slope
		if moveDir == 0 && !place_meeting(x + abs(yspd)+1, y + yspd, Obj_wall)
		{
			while place_meeting(x, y + yspd, Obj_wall)	{x += 1};
			_slopeSlide = true;
		}
		
		//normal Y collision
			if !_slopeSlide
			{
				//scoot up to the wall precisely	
			var _pixelCheck  = _subPixel * sign(yspd);
			while !place_meeting(x, y + _pixelCheck, Obj_wall)
			{
				y += _pixelCheck;	
			}
				// bonk code
				// if yspd < 0{jumpHoldTimer = 0;	};
				
			//set yspd = 0 to collide
			yspd = 0;	
			}
	}
	
	//set up not climbing so the computer would know that if we're not on a ladder, we should'nt climb
	climbing_up = false;	
	climbing_down = false;
	
//	}
/*
	else if on_ladder {
		
		//if !climbing_down image_speed = 0;
		if !(downkey && upkey) || (downkey && upkey) {image_speed = 0};
		
		jumpHoldTimer = 0;
		
		grav = 0;
		yspd =0;
		//we can't crouch since we're pn a ladder
		crouching = false;
		//set the number of jumps performed to 0 so mainch will be able to jump between ladders
		jumpCount = 0;
		//jump on a semisolid wall when there's a ladder directly underneath the ladder
		if place_meeting(x, y, Obj_lader) && place_meeting(x, y, Obj_semiSolidPlat) && (!downkey)//maybe obj_is_ancestor(o_wall)
		{
			on_ladder = false;
		}
		
		
		
		if upkey && place_meeting(x, y - 1, Obj_lader) {
			if !place_meeting(x, y - moveSpd[0], Obj_wall)
			{
				y -= moveSpd[0];
				climbing_up = true;	
				climbing_down = false;
				//if climbing_up show_debug_message("climbing up");
				//sprite_index = climbspr;
				image_speed = 1;
			}
			}
		  if downkey && place_meeting(x, y + self.sprite_height, Obj_lader) {
			if !place_meeting(x, y + moveSpd[0], Obj_wall)
			{y += moveSpd[0];
			climbing_up = false;	
			climbing_down = true;
			//sprite_index = climbspr;
			image_speed = 1;
			} else {sprite_index = standspr;
				climbing_up = false;	
				climbing_down = false;
			};
		}
		
		if (downkey && upkey) {image_speed = 0}
		
		//if jumpkey {on_ladder = false};
	} 
	*/
	
	//floor Y collision
	
	//check for solid and smei-solid platforms under the mainch
	var _clampYspd = max(0, yspd);
	var _platList = ds_list_create(); //crerate a data structure to store all of the objects we run into
	var _array = array_create(0);
	array_push(_array, Obj_wall, Obj_semiSolidPlat)//
	
	//do the actual check and add objects to the list
	var _listSize =  instance_place_list(x,y + 1 + _clampYspd + movePlatMaxYspd, _array, _platList, false);
	
	//(FIX FOR HIGH RESOLUTION/ HIGH SPEED PROJECTS - same principal as how i fixed that downwards slope issue) - check for a semisolidplat below me
	var _yCheck = y + 1 + _clampYspd;
	if instance_exists(myFloorPlat) {_yCheck += max(0, myFloorPlat.yspd);};
	var _semisolid = checkForSolidPlatform(x, _yCheck);
	
	//loop through the colliding instances and only return if it's top is below the mainch
	for ( var i = 0; i < _listSize; i ++)
		{
		
			//get instance of obj_wall or semi solid plat from the list
			var _listInst = _platList[| i];
			
			
			//avoid the magnetisim
			if (_listInst != forgetSemiSolid
			&& (_listInst.yspd <= yspd || instance_exists(myFloorPlat))
			&& (_listInst.yspd > 0 || place_meeting(x, y + 1 + _clampYspd, _listInst)))
			|| (_listInst == _semisolid) ///////////////(HIGH SPEED FIX)
			{
				//return a solid wall or any semisolid walls that are below the player
				if _listInst.object_index == Obj_wall 
				|| object_is_ancestor(_listInst.object_index, Obj_wall) 
				|| floor(bbox_bottom) <= ceil(_listInst.bbox_top - _listInst.yspd)
				{
					//return the "highest" wall object
					if !instance_exists(myFloorPlat) 
					|| _listInst.bbox_top + _listInst.yspd <= myFloorPlat.bbox_top + myFloorPlat.yspd
					|| _listInst.bbox_top + _listInst.yspd <= myFloorPlat.bbox_bottom
					{
						myFloorPlat = _listInst;	
					}
				}
			}
		}
		//destroy the data structure list to avoid memory leak
		ds_list_destroy(_platList);
		
		//downslope semisolid for making sure we don't miss semisolids while going down slopes
		if instance_exists(downSlopeSemiSolid) { myFloorPlat = downSlopeSemiSolid};
		
		//make one last check to make surethe floor platform is actualy below us
		if instance_exists(myFloorPlat) && !place_meeting(x, y + movePlatMaxYspd, myFloorPlat)
		{
			myFloorPlat = noone;	
		}
		
		//land on the ground platform if there is one
		if instance_exists(myFloorPlat)
		{
			//scoot up to the wall precisely
			var _subPixel = 0.5;
			while !place_meeting (x, y + _subPixel, myFloorPlat) && !place_meeting(x, y, Obj_wall) {y += _subPixel;}
			//make sure we don't end up below the top of a semisolid
			if myFloorPlat.object_index == Obj_semiSolidPlat || object_is_ancestor(myFloorPlat.object_index, Obj_semiSolidPlat)
			{
				while place_meeting(x, y, myFloorPlat)	{y -= _subPixel};
			}
			//floor the y variable
			y = floor(y);
			
			//collide with the ground
			yspd = 0;
			setOnGround(true);
		}
		
		//manually fall through a semi solid platform
		if downkey && jumpKeyPressed
		{
			//make sure we have a floor platform thatsc a semi solid
			if instance_exists(myFloorPlat)
			&& (myFloorPlat.object_index == Obj_semiSolidPlat || object_is_ancestor(myFloorPlat.object_index, Obj_semiSolidPlat))
			{
				//check if we CAN go below the semi solid
				var _yCheck = y + max(1, myFloorPlat.yspd + 1);
				if ! place_meeting(x, _yCheck, Obj_wall)
				{
					//move below the platform
					y += 1;
					
					//forget this platform for a brief time so we don't get caught again
					forgetSemiSolid = myFloorPlat;
					
					//no more floor platform
					setOnGround(false);
				}
			}
		}
	
	
	//move
	if !place_meeting(x, y+yspd, Obj_wall)
	{y += yspd};
	
	//reset forgeting semisolid variable
	if instance_exists(forgetSemiSolid) && !place_meeting(x, y, forgetSemiSolid)
	{
	forgetSemiSolid = noone;	
	}
	
	
	
//final moving  platforms collisions and movement

	//X - movePlatXspd and collision
	//get the movePlatXspd
	movePlatXspd = 0;
	if instance_exists(myFloorPlat) {movePlatXspd = myFloorPlat.xspd};
	
	//move with movePlatXspd
	if !earlyMovePlatXspd
	{
		if place_meeting(x +movePlatXspd, y, Obj_wall)
		{
			//scoot up to the wall precisely
			var _subPixel = 0.5;
			var _pixelCheck = _subPixel * sign(movePlatXspd);
			while !place_meeting(x + _pixelCheck, y, Obj_wall)
			{
				x += _pixelCheck;	
			}
			//set movePlatXspd tp finish the collision
			movePlatXspd = 0;
		}
		//move
		x+= movePlatXspd;
	}

	//Y - snap myself to myFloorPlat if it's moving vertically
	if instance_exists(myFloorPlat) 
	&& (myFloorPlat.yspd != 0
	||myFloorPlat.object_index == Obj_movePlat
	||object_is_ancestor(myFloorPlat.object_index, Obj_movePlat)
	||myFloorPlat.object_index == Obj_semiSolidPlatMove
	||object_is_ancestor(myFloorPlat.object_index, Obj_semiSolidPlatMove))
	
	{
		//snap to the top of the floor platform (un-floor our y variable so it's not choppy)
		if !place_meeting(x, myFloorPlat.bbox_top, Obj_wall)
		&& myFloorPlat.bbox_top >= bbox_bottom-movePlatMaxYspd
		{
			y = myFloorPlat.bbox_top;
		}
		
		//made redundant by the code block below
							/*//going up into a solid wall while on  a semi solid platform
							if myFloorPlat.yspd < 0 && place_meeting(x, y + myFloorPlat.yspd, Obj_wall)
							{
								//get pushed down through the semisolid floor platform
								if myFloorPlat.object_index == Obj_semiSolidPlat || object_is_ancestor(myFloorPlat.object_index, Obj_semiSolidPlat)
								{
									//get pushed down through the semisolid
									var _subPixel = 0.5
									while place_meeting(x, y + myFloorPlat.yspd, Obj_wall) {y += _subPixel};
									//if we got pushed into a wall while going downwards, push ourselves back out
									while place_meeting(x, y, Obj_wall) {y -= _subPixel};
									y = round(y);
								}
			
								//cancel the myFloorPlat variable
								setOnGround(false);
							}//*/
	}
	
	//get pushed down through a semi solid by a moving solid platform
	if instance_exists(myFloorPlat)
	&& (myFloorPlat.object_index == Obj_semiSolidPlat || object_is_ancestor(myFloorPlat.object_index, Obj_semiSolidPlat))
	&& place_meeting(x, y, Obj_wall)
	{
		//if I'm already stuck in a wall at this point, try and move me down to get below a semisolid
		//if I'm still stuck afterwards, that just means I've been properly "crushed"
		
		//also, dom't check too far. we don't want to warp below walls
		var _maxPushDistance = 10; //basically the fastest a moveplat should be able to move downwards
		var _pushedDistance = 0;
		var _startY = y;
		while place_meeting(x, y, Obj_wall) && _pushedDistance <= _maxPushDistance
		{
			y ++;
			_pushedDistance++;
		}
		//forget myfloorplat 
		setOnGround(false);
		
		//if I'm still in a wall at this point' I've been crushed regardless
		//take me back to my start y to avoid the funk
		if _pushedDistance > _maxPushDistance {y = _startY};
	}
			
	if bounce_cooldown <= 0 {
			bounce_cooldown = 3 * 60;
		}
			//draw_text(90, 90, jumpCount);
	//dash
	/*
if !place_meeting(x + dash_spd + 1,y, Obj_wall) {

} else {dashing = false;
	x -= dash_spd};
	*/
	
	//----------------check if I'm crushed------------------//
	image_blend = c_white;
	//if place_meeting(x, y, Obj_wall)
	//{
	//image_blend = c_blue;	
	//}
	
	//crushed death code
	//
	if place_meeting(x, y, Obj_wall) && ! place_meeting(x, y, Obj_mainch_prison)
	{
		crushTimer ++;
		if crushTimer > crushDeathTime 
		{
			state_index = player_state.state_dead;	
		}
	} else {
	crushTimer = 0;
	}
	
	if attacking { //------------------ attacks timers control --------------------//
		if n_attack {
			//show_debug_message("dhdh");
			n_attack_timer --;
		}
		if u_attack {
			u_attack_timer --;
		}
		if pogo_attack {
			pogo_attack_timer --;
		}
	}
	
	//attack
	if attackKey && !attacking && !dashing && !jumpKeyPressed && !upkeyPressed && !upkey &&!downkey {
		//attack_side = 1;
		//if face == 0 {attack_side = -1} else {attack_side = 1};
		
		//normal attack
		n_attack = true;
		attacking = true;
	//	if face == 1 {
			instance_create_depth(x + face*20, y - sprite_height/2, depth - 1, Obj_n_att_coll);
			audio_play_sound(Snd_idle_sword_slash, 1, false);
	//	} else if face == -1 {
	//		instance_create_depth(x + face*20, y - sprite_height/2, depth - 1, Obj_n_att_coll);
	//	}
		
		if instance_exists(Obj_n_att_coll) {
			if face == - 1 {
				Obj_n_att_coll.image_xscale = -1;
				
			};
		}
	}
	
	if n_attack_timer <= 0 {
		if instance_exists(Obj_n_att_coll){
			instance_destroy(Obj_n_att_coll);
		}
		attacking = false;
		n_attack = false;
		n_attack_timer = 0.5*60
		};
	
	//upper attack
	if attackKey && !attacking && !dashing && !jumpKeyPressed && !climbing_up && !climbing_down{
		if upkey {
			attacking = true;
			u_attack = true;
			instance_create_depth(x, y -sprite_height, depth - 1, Obj_u_att_coll);
			audio_play_sound(Snd_idle_sword_slash, 1, false);
		}
	}
	
	if !instance_exists(Obj_pogo_att_coll){
	//	attacking = false;
	pogo_attack = false;
	}
	
	
	if u_attack_timer <= 0 {
		if instance_exists(Obj_u_att_coll){
			instance_destroy(Obj_u_att_coll);
		}
		
		u_attack = false;
		u_attack_timer = 0.3*60
		};
		
		//show_debug_message(instance_number(Obj_u_att_coll));
		
		//pogo attack
		if attackKey && !attacking && !dashing && !climbing_up &&!climbing_down {// && !climbing_down{
			if place_meeting(x, y + (sprite_get_height(Spr_down_attack_coll)/2), Obj_bounceback){
				if downkey {
					attacking = true;
					pogo_attack = true;
					var pogo_inst = instance_create_depth(x, y, -1, Obj_pogo_att_coll);
				}
			}
		}
	
		if pogo_attack_timer <= 0 {
			if instance_exists(Obj_pogo_att_coll){
				instance_destroy(Obj_pogo_att_coll);
			}
			attacking = false;
			pogo_attack = false;
			pogo_attack_timer = pogo_attack_time;
		}
		
	if !instance_exists(Obj_player_att_parent) {attacking = false};
		
		
if !can_be_damaged {
	inv_timer -= 1;
	
	if inv_timer <= 0 {
		can_be_damaged = true;
		inv_timer = 0;
	}
}
		
//		if place_meeting(x, y, Obj_bounceback) && bounce_cooldown > 0{
//			bounceDirx = moveDir;
//			if jumpHoldTimer > 0 {
//				bounceDiry = -1;
//			} else bounceDiry = 1;
//			state_index = player_state.state_bounceback;
//		}
		
		//dive
		if (!onGround || jumpHoldTimer > 0)&&!place_meeting(x, y + dive_spd, Obj_wall){
			if downkeyPressed {
				//show_debug_message("dive");
				//--------------make sure you're not diving from above a bouncy object-------------//
				//-------------important to pogo attack -------------------------------------//
				if !place_meeting(x, y + sprite_get_height(Spr_down_attack_coll), Obj_bounceback){
					dived = true;
					state_index = player_state.state_dive;
				}
			}
		}
		
		//switch to pogo attack
		if instance_exists(Obj_pogo_att_coll){ //we pogo'ed
			if place_meeting(x, y + (sprite_get_height(Spr_down_attack_coll)/2), Obj_bounceback){
				state_index = player_state.state_pogo;
			}
		}
		
		
		//make screen shake when hitting enemies - need refinements
	Scr_enemy_shook();
	
	//-----------------deactivate player when needed-----------------//
	var _my_deactivator = Obj_deactivate_player;
	if (place_meeting(x, y, _my_deactivator)){
		state_index = player_state.state_empty;
	}
	
	//------------------activate ski state ----------------------//
	if (place_meeting(x, bbox_bottom, Obj_ski_track)) 
	&& (place_meeting(bbox_right + 60, bbox_bottom+1, Obj_ski_track)|| place_meeting(bbox_left - 60, bbox_bottom+1, Obj_ski_track))
	&& !(place_meeting(x, bbox_top, Obj_ski_track)) 
		&& !(place_meeting(x, y + 1, Obj_wall)){ //if you meet the ski track for ABOVE only AND dont touch any wall from below
		state_index = player_state.state_ski;
	}
	
	//-------------------go to the heal state------------------------------//
	if onGround && acceptKey && !instance_exists(Obj_textbox) && ((global.vanilla_force_current) >= (global.mainch_vf_heal_price)) {
		state_index = player_state.state_heal;
		global.mainch_heal_timer = global.mainch_heal_time;
	}
	
	
//---------------------sprite control----------------------//
//walking
if abs (xspd) > 0 {sprite_index = Spr_rosette_walk};
//running
if abs (xspd) >= moveSpd[1] {
	sprite_index = Spr_rosette_walk;
	image_speed = 1.5;
} else {image_speed = 1};
//not moving
if xspd == 0 {sprite_index = Spr_rosette_idle};
//in the air
if !onGround {
	if (jumpCount == 1) {sprite_index = Spr_rosette_jump_fall};
	if (jumpCount == 2) {sprite_index = Spr_rosette_doublejump};
}
if crouching {sprite_index = Spr_rosette_crouch_stand};
if crouching && abs (xspd) > 0 {
	sprite_index = Spr_rosette_crouch_walk;
}

//if on_ladder {sprite_index = climbspr};

if (climbing_up || (place_meeting(x, y, Obj_lader))) {
	sprite_index = climbupspr
};

if climbing_down {//sprite_index = climbspr;
	sprite_index = Spr_mainch_climb_down;
} 
if dashing {sprite_index = Spr_rosette_dash};

if wallgrab {sprite_index = Spr_rosette_wall_climb};

if attacking {
	//if standing
	if (xspd == 0){
		sprite_index = Spr_player_att_stand;
	} else {
		sprite_index = Spr_player_att_walk;
	}
}

//--------------------enter \ exit doors sprite control -------------------//
if (instance_exists(Obj_warp)) && place_meeting(x, y, Obj_room_switch_up){
//	if (image_index == image_number - 1) {image_speed = 0} else {image_speed = 1};
	if (onGround){
		if (Obj_warp.image_speed > 0){ //exiting a room
			//show_debug_message("exit");
			//image_speed = 1;
			sprite_index = Spr_rosette_exit_room;
			if (image_index >= image_number - 1){image_speed = 0} else {image_speed = 1};
		} 
		if (Obj_warp.image_speed < 0){ //entering a room
			//image_speed = 1;
			//show_debug_message("enter");
			sprite_index = Spr_rosette_enter_room;
			if (image_index >= image_number - 1){image_speed = 0} else {image_speed = 1};
		} 
	}
}

//if (invisibility_timer > 0) && (invisibility_timer < global.invisibility_frames){
//	sprite_index = Spr_mainch_scared;
//}

	
//if global.ready_to_battle == true
//{sprite_index = Spr_mainch_scared;
//instance_create_depth(x, y, 0, Obj_mainch_prison);}


//set the collision mask
mask_index = Spr_mainch_stand;

if crouching {mask_index = crouchspr};

//------------------sound control -------------------//

//step sound
if onGround && (xspd != 0) { //player is on ground and is moving
	if runType == 0 {
		timer_snd_step --;
		if timer_snd_step <= 0 {
			timer_snd_step = time_snd_step;
			randomize(){
				audio_play_sound(Snd_mainchStep, 0.3, false, 0.2, 0, random_range(0.5, 1.5));
			}
		}
	}
	if runType == 1 {
		timer_snd_runstep --;
		if timer_snd_runstep <= 0 {
			timer_snd_runstep = time_snd_runstep;
			randomize(){
				audio_play_sound(Snd_mainchStep, 0.3, false, 0.2, 0, random_range(0.5, 1.5));
			}
		}
	}
}


		break;
		
		case player_state.state_crouch:
		//x += moveDir * crouching_spd;
		//change collision  mask
		if crouching {mask_index = crouchspr
			
			//if crouching {xspd = moveDir * crouching_spd}
			//runType = runKey;
		// if (certain level) {runtype = 1} //that will make the mainch run always through s certain phase
		//xspd = moveDir * moveSpd[runType];
			//runType = 1;
			} //else runType = 0;
		//transition out of crouching
			//manual = !downkey | automatic = !onGround
			if crouching && (!downkey || !onGround)
			{
				//check if i CAN uncrouch
				mask_index = standspr;
				//uncrouch if there is no solid wall in the way
				if !place_meeting(x, y, Obj_wall)
				{
					crouching = false;	
				}
				//go back to crouching mask_index if we can't uncrouch
				else
				{
					mask_index = crouchspr;
				}
			}
			
			//	if crouching { xspd = moveDir * crouching_spd}; //-----------------------------code to stop moving if crouching---------------------------------------//
			if !crouching {state_index = player_state.state_idle};
		break;
		
		case player_state.state_dash:
		//show_debug_message("heya");
				//dash movement
		//if !onGround {
		if can_dash {
			if dashKey {
				//randomize() {
					audio_play_sound(Snd_mainchDash, 1, false, 1, 0);
					
				//}
				can_dash = false;
				dash_timer = 8;
				dashing = true;
			}
		}
			if dashing {
				//collision
				sprite_index = Spr_mainch_dash;
				//show_message("1");
			dash_timer --;
			grav = 0;
			yspd = 0;
			xspd = 0;
			
			if dash_timer > 0 {
				if !place_meeting(x + (dash_spd * sign(face)), y,[Obj_wall, Obj_lader])
				{
				x += dash_spd * sign(face);
				}
			} else if dash_timer <= 0 {dashing = false};
		} else state_index = player_state.state_idle;
	//} else 
	if onGround && dashing {
		dash_cool = true; 
		//dash_cooldown = dash_timer + 25;
		}
		
		if dash_cool {
		//dash_cooldown = dash_timer + 25;
		dash_cooldown --;
			
			if dash_cooldown > 0
			{
				can_dash = false;
			} else if onGround {can_dash = true;
				dash_cool = false;
				//return the cooldown to the original value
				dash_cooldown = dash_timer + 20};
		} else
	if onGround && !dashing {can_dash = true;} //you can dash again after touching the ground
		
		//------create afterframes-----------//
		//manage timer
		dash_afterimage_timer--;
		if (dash_afterimage_timer <= 0){
			dash_afterimage_timer = dash_afterimage_time;
			//create particle
			if (instance_exists(Obj_afterimage)){
				//show_debug_message("im here");
				part_particles_create(Obj_afterimage.particle_system, x, y, Obj_afterimage.particle_fade, 1);
			}
		}
		
		break;
		
		case player_state.state_wallgrab:
		if place_meeting(x + dash_spd * sign(face), y, Obj_movePlat){
			state_index = player_state.state_idle;
		}
		
		var mywall = Obj_movePlat;
		if place_meeting(x + dash_spd * sign(face), y, mywall){
		var wallxspd = mywall.x - mywall.xprevious;
		var wallyspd = mywall.y - mywall.yprevious;
		x += wallxspd;
		y += wallyspd;
		}
//		var _inst_wall = Obj_semiSolidPlat;
		jumpCount = 0;
		coyoteJumpTimer =  coyoteJumpFrames;
		jumpHoldTimer = 0;
		getControls();
		y += wallslide_spd;
		var my_semisolid = Obj_semiSolidPlat;
		if (
		(!place_meeting(x + face, y, Obj_wallGrab)) || 
		place_meeting(x, y + 1, Obj_wallGrab) ||
		((place_meeting(x, y + 1, [Obj_wall, Obj_semiSolidPlat, Obj_wallGrab]))&&!(place_meeting(x, y, Obj_semiSolidPlat))) || 
		jumpKeyPressed ||
		!dashKeyPressed
		) {wallgrab = false;
			jumpCount = 0;
			state_index = player_state.state_idle;
			jumpCount = 0;
			can_dash = true;
			};
			
		if audio_is_playing(Snd_mainchDash){
			audio_stop_sound(Snd_mainchDash);
		}
		
		break;
		
		case player_state.state_bounceback:
		
		if place_meeting(x + bouncexSpd, y, Obj_wall) {
			state_index = player_state.state_idle;
			bounceytimer = 60;
			bounceDirx = 0;
			bounceDiry = 0;
			bounceySpd = 5;
		}
		
		if place_meeting(x - bouncexSpd, y, Obj_wall) {
			state_index = player_state.state_idle;
			bounceytimer = 60;
			bounceDirx = 0;
			bounceDiry = 0;
			bounceySpd = 5;
		}
		
		if place_meeting(x, y - bounceySpd, Obj_wall) {
			state_index = player_state.state_idle;
			bounceytimer = 60;
			bounceDirx = 0;
			bounceDiry = 0;
			bounceySpd = 5;
		}
		
		if place_meeting(x, y + bounceySpd, Obj_wall) {
			state_index = player_state.state_idle;
			bounceytimer = 60;
			bounceDirx = 0;
			bounceDiry = 0;
			bounceySpd = 5;
		}
		
		bounceySpd = bounceySpd * bounce_velocity;
		//make the player protected from bouncing if not too much time passed from the last bounce
		bounce_cooldown --;
		
		
		
		
			x += -1 * (bounceDirx * bouncexSpd);
			if !place_meeting(x, y + 1, Obj_wall){
			y += -1 * (bounceDiry * bounceySpd);
			sprite_index = Spr_mainch_jump;
			}
			bounceytimer --;
			if (bounceytimer <= 0) || (bounceySpd <= 0.6) {
				state_index = player_state.state_idle;
			
				bounceytimer = 60;
				bounceDirx = 0;
				bounceDiry = 0;
				bounceySpd = 5;
			}
		
		
		break;
		
		case player_state.state_dive:
		if dived {
			audio_play_sound(Snd_mainchDive, 1, false, 0.3);
			dived = false;
		}
		//after image
		dash_afterimage_timer--;
		if (dash_afterimage_timer <= 0){
			dash_afterimage_timer = dash_afterimage_time;
			if (instance_exists(Obj_afterimage)){
					part_particles_create(Obj_afterimage.ps_mainch_dive, x, y, Obj_afterimage.pt_mainch_dive, 1);
					//show_debug_message("im here");
			}
		}
		sprite_index = Spr_rosette_dive;
		var my_landsemi = instance_place(x, y + dive_spd + 1, Obj_semiSolidPlat);
		if place_meeting(x, y + dive_spd, Obj_wall) || place_meeting(x, y, Obj_wall) ||
		(my_landsemi != noone && bbox_bottom <= my_landsemi.bbox_top)
		// ||if place_meeting(x, y + dive_spd, Obj_semiSolidPlat) || place_meeting(x, y, Obj_semiSolidPlat)
		|| place_meeting(x, y + dive_spd, Obj_movePlat) || place_meeting(x, y, Obj_movePlat)
		{
			if dive_cooldown == dive_cooldown_val {
				audio_play_sound(Snd_mainchdiveCrash, 1, false, 0.7);
				part_particles_create(Obj_particle_systems.ps_dive_land_fl1, x, y, Obj_particle_systems.pt_dive_land_fl1, irandom_range(7, 14));
			}
		
		if place_meeting(x, y + dive_spd + 1, my_landsemi){
			y = my_landsemi.bbox_top;
		}
			//dive_spd = 0;
			//last collision check
			/*
				while(!(place_meeting(x , y, Obj_wall) || place_meeting(x, y, Obj_semiSolidPlat) || place_meeting(x, y, Obj_movePlat))){// && !place_meeting(x, y, Obj_wall)){
					show_debug_message("im here");
					y += 0.5;
				} 
			*/
			//last collision check
			for (var i = 0; i <= dive_spd; i ++){
				if (!(place_meeting(x , y+1, Obj_wall) || place_meeting(x, y+1, my_landsemi) || place_meeting(x, y+1, Obj_movePlat))){// && !place_meeting(x, y, Obj_wall)){
					y += 1;
				}
				else {
					break;
				}
			}
			
//			var my_landwallstat = Obj_wall;
//			if place_meeting(x, y + 22, my_landwallstat){
//				y = my_landwallstat.bbox_top+1;
//			}
			dive_cooldown --;
			Scr_screen_shake(10, 1.5, 0.75);
			sprite_index = Spr_rosette_crouch_stand; //sprite for after the crash happened
			
			//create hurtbox
			if !instance_exists(Obj_dived_att_coll){
				instance_create_depth(x, bbox_bottom, depth, Obj_dived_att_coll);
			}
			
			//create blasts
			if !crashed {
				var _left_blast = instance_create_depth(x- 30, y, 0, Obj_blast_s1_left);
				var _right_blast = instance_create_depth(x + 30, y, 0, Obj_blast_s1_right);
				crashed = true;
			}
			
			//if there's not meeting with the wall (moveplat), then finish the crash immidiately
			
		} else {//y += grav;
			y += dive_spd;};
		
		var my_landwall = instance_place(x, y,Obj_movePlat);
		if (my_landwall != noone) {
			dive_cooldown --;
			//if (place_meeting(x, y + dive_spd, my_landwall)) {y -= 0.5};
			
			if (place_meeting(x, y + dive_spd, my_landwall)) || (place_meeting(x, y + 0.5, my_landwall)){
	//			dive_cooldown --;
				y = (my_landwall.bbox_top - 0.5);
				//if we're still diving and the platform goes up, stop the dive and crash
			}
		}
		if (place_meeting(x, y + dive_spd, Obj_semiSolidPlatMove) || place_meeting(x, y, Obj_semiSolidPlatMove)) {
				dived = false;
				state_index = player_state.state_idle;
				crashed = false;
				dive_spd = 22;
				dive_cooldown = dive_cooldown_val;
			}
		
		
		
		//after the crashed is finished, return back to normal
		if dive_cooldown <= 0 {
			dived = false;
			state_index = player_state.state_idle;
			crashed = false;
			//while place_meeting(x, y, Obj_wall) {y -= 0.5};
			dive_spd = 22;
			if instance_exists(Obj_dived_att_coll){
				instance_destroy(Obj_dived_att_coll);
			}
			dive_cooldown = dive_cooldown_val;
		}
		
		//destroy weak platforms
		var weakplat = instance_place(x, y + dive_spd, Obj_speed_wall);
			if weakplat != noone {
				if place_meeting(x, y + dive_spd, weakplat){
					if (bbox_left >= weakplat.bbox_left) && (bbox_right <= weakplat.bbox_right) {
						with weakplat {
							instance_destroy();
						}
					}
				}
		}
		
			//destroy vanilla platforms if there's enough vanilla
		var vf_plat = instance_place(x, y + dive_spd, Obj_vf_destroyable_parent);
			if vf_plat != noone {
				show_debug_message(vf_plat.my_vf_amt);
				if (vf_plat.my_vf_amt <= global.vanilla_force_current){
				if place_meeting(x, y + dive_spd, vf_plat){
					if (bbox_left >= vf_plat.bbox_left) && (bbox_right <= vf_plat.bbox_right) {
						with vf_plat {
							global.vanilla_force_current -= my_vf_amt;
							instance_destroy();
						}
					}
				}
			}
		}
		
		//create hurtbox
		break;
		
		case player_state.state_ladder:
		
		if !place_meeting(x, y, Obj_lader){//&&!place_meeting(x, y, Obj_semiSolidPlat){
			state_index = player_state.state_idle;
		}
		
		getControls();
		//if !climbing_down image_speed = 0;
		if !(downkey && upkey) || (downkey && upkey) {
	//		image_speed = 0
			};
			
			sprite_index = climbupspr; //if you're not moving, get your sprite of climbing up
		
		//jumpHoldTimer = 0;
		
		//grav = 0;
	//	yspd =0;
		//we can't crouch since we're pn a ladder
	//	crouching = false;
		//set the number of jumps performed to 0 so mainch will be able to jump between ladders
		jumpCount = 0;
		//jump on a semisolid wall when there's a ladder directly underneath the ladder
		//if place_meeting(x, y, Obj_lader) && place_meeting(x, y, Obj_semiSolidPlat) && (!downkey)//maybe obj_is_ancestor(o_wall)
		//{
			//on_ladder = false;
		//	state_index = player_state.state_idle;
		//}
		
		if upkey && place_meeting(x, y, Obj_lader) {
			if !place_meeting(x, y - moveSpd[0], Obj_wall)
			{
				y -= moveSpd[0];
				climbing_up = true;	
				climbing_down = false;
				//if climbing_up show_debug_message("climbing up");
				sprite_index = climbupspr;
				//image_speed = 1;
				} 
			}
		  if downkey && place_meeting(x, y + self.sprite_height, Obj_lader) {
			if !place_meeting(x, y + moveSpd[0], Obj_wall)
			{y += moveSpd[0];
			climbing_up = false;	
			climbing_down = true;
			sprite_index = climbdownspr;
			//image_speed = 1;
			} else {
				//sprite_index = standspr;
				climbing_up = false;	
				climbing_down = false;
			};
		}
		
		if (downkey && upkey) {image_speed = 0}
		
		var ladderXspd = rightkey - leftkey;
		var ladderMovespd = 4;
		var XspdInput = ladderMovespd * ladderXspd;
		if !place_meeting(x + XspdInput, y, Obj_wall) {
			x += XspdInput;
		}
		
		//get rid of the ladder by jumping, if you're in the ends of it
		var _myLadder = instance_place(x, y, Obj_lader);
		var _myRoof = instance_place(x, y, Obj_semiSolidPlat);
		
		if (_myLadder != noone){// && (_myRoof != noone) {
			
			if (bbox_bottom <= (_myLadder.bbox_top + 3)) && climbing_up {
				//show_debug_message("sgrsg");
				state_index = player_state.state_pogo;
			}
			
			/*
			if (place_meeting(x, y, _myLadder)){
				if (bbox_bottom < (_myLadder.bbox_top +1)){
					while ((bbox_top <= (_myLadder.bbox_top +1)) && (bbox_top > (_myLadder.bbox_top +2))){
						y ++;
					}
				}
			}
			
			if (bbox_top <= (_myLadder.bbox_top +1)) && (bbox_top > (_myLadder.bbox_top +2)) { //we're at the top of the ladder
				//if (bbox_bottom > _myRoof.bbox_bottom) {
					state_index = player_state.state_pogo;
				//}
			} */
		}
		
		
		
//		if (bbox_top == _myLadder.bbox_top) {
//				while (bbox_top <= _myLadder.bbox_top) { //we're at the top of the ladder
//				y ++;
//			}
//		}
		
		
//		if !place_meeting(x, y, Obj_lader) && (place_meeting(x, y+1, Obj_semiSolidPlat)){
//			while (place_meeting(x, y, Obj_semiSolidPlat)){
//				y -= 2;
//			}
//		}
//		var _semi = Obj_semiSolidPlat;
//		while(place_meeting(x, y, Obj_lader) && bbox_bottom <= _semi.bbox_bottom){
//			y -= 2;
//		}
//		while (x <= Obj_lader.bbox_top && place_meeting(x, y, Obj_semiSolidPlat)){
//			y -= 2;
//		}
		
	//	if jumpKey && !place_meeting(x, bbox_bottom + 1, Obj_lader) { //check if we're on the bottom of the ladder
	//		on_ladder = false;
	//		state_index = player_state.state_idle;
	//	};
	
	//if place_meeting(x, y + 60 + 1, Obj_semiSolidPlat){
	//	state_index = player_state.state_idle;
	//}
	
		break;
		
		case player_state.state_dead:
		
		sprite_index = Spr_rosette_defeat;
		show_debug_message("reading this!");
		global.invisibility_time = global.invisibility_frames;
		
		break;
		
		case player_state.state_hit:
		//show sprite flash
		Scr_mainch_alpha_hit();
		
		//blink_time = global.invisibility_frames;
	//	show_debug_message("im hit");
		if got_hit {
			
			//freeze frame
			//if place_meeting(x, y, Obj_player_att_parent) {
				if !instance_exists(Obj_freeze_frame){
					//show_debug_message("hardrharhr");
					//instance_create_depth(x, y, depth, Obj_freeze_frame);
				}
			//}
			
			//-------flash------//
			if !flash_happened {
				flashAlpha = 1;
				flash_happened = true;
			}

			Scr_screen_shake(40, 0.5, 0.5);
			randomize() {
				audio_play_sound(Snd_mainchHit, 1, false, 0.5, 0, random_range(0.5, 1.5));
			}
			got_hit = false;
			
		}
		if flashAlpha >= 0 {
				flashAlpha -= 0.05;
		}
		sprite_index = Spr_rosette_jump_fall;
		
	//	global.invisibility_time --;
		
		hitjump_timer --;
		if hitjump_timer >= (hitjump_time/2) {
			y -= hitjumpspd;
		}
		if hitjump_timer < (hitjump_time/2) {
			y += hitjumpspd;
		}
		
		/*
		if place_meeting(x + hitjumpspd, y, Obj_wall) {
			while(place_meeting(x + hitjumpspd, y, Obj_wall)){
				if hitjump_timer >= (hitjump_time/2) { //player going up, and needs to be pushed down!
					y += 0.5;
				}
			}
		}
		
		if place_meeting(x - hitjumpspd, y, Obj_wall) {
			while(place_meeting(x - hitjumpspd, y, Obj_wall)){
				if hitjump_timer < (hitjump_time/2) { //player going up, and needs to be pushed down!
					y -= 0.5;
				}
			}
		}
		*/
		
		while(place_meeting(x, y, Obj_wall)) {
			if hitjump_timer >= (hitjump_time/2){
				y ++;
			}
			if hitjump_timer < (hitjump_time/2){
				y --;
			}
		}
		
		
		if hitjump_timer <= 0 {
			state_index = player_state.state_idle;
			hitjump_timer = hitjump_time;
			flash_happened = false;
			flashAlpha = 0;
		}
		
		
		break;
		
		case player_state.state_pogo:
		sprite_index = Spr_mainch_jump;
		
		pogo_bounce_timer --;
		
		getControls();
		
		var _bounceYspd = 3;
		
		//make you still go left and right
		var _pogoXspd = rightkey - leftkey;
		var _pogoMovespd = 4;
		var _pogoXspdInput = _pogoMovespd * _pogoXspd;
		if !place_meeting(x + _pogoXspdInput, y, Obj_wall) {
			x += _pogoXspdInput;
		}
		
	//	if (pogo_attack_timer >= 0){ 	//player going up, and needs to be pushed down!
			if place_meeting(x, y - _bounceYspd, Obj_wall) {
				while(place_meeting(x , y - _bounceYspd-0.5, Obj_wall)){ //mayyyybe go for y  - _bounceYspd
				
						y += 0.5;
				}
			}
	//	}
//		if (pogo_attack_timer > 0){
//			if place_meeting(x, y+ _bounceYspd, Obj_wall) {
//				while(place_meeting(x , y+ _bounceYspd, Obj_wall)){
//					//player going down, and needs to be pushed up!
//						y -= 0.5;
//				}
//			}
//		}
		
		if (pogo_attack_timer < pogo_bounce_time){ //we have started pogoing already, and need to finish the attack
			pogo_attack_timer --;
			attacking = false;
			pogo_attack = false;
		}
		
	
	
		
		//make the playe jump up
		if pogo_bounce_timer > 0 {
			y -= _bounceYspd;
		}
		
		if pogo_bounce_timer <= 0 {
			state_index = player_state.state_idle;
			if instance_exists(Obj_pogo_att_coll) {
				instance_destroy(Obj_pogo_att_coll);
			}
			pogo_bounce_timer = pogo_bounce_time;
			pogo_attack_timer = pogo_attack_time;
			jumpCount = 0;
			can_dash = true;
		}
		
		break;
		
		case player_state.state_empty:
		
		//stun for puzzles
			var _my_deactivator = instance_place(x, y, Obj_deactivate_player);
			if !instance_exists(_my_deactivator){// || !global.doing_puzzle{
				state_index = player_state.state_idle;
			}
	
		//stun check for when textbox exists 
		if (textbox_stunned) && !(instance_exists(Obj_textbox)){ //no longer talking and we can continue with our day
			textbox_stunned = false;
			state_index = player_state.state_idle;
		}
		
		//stun check for warping between rooms
		if (warp_stunned) && !(instance_exists(Obj_warp)){
			warp_stunned = false;
			state_index = player_state.state_idle;
		}
		
		
		//---------sprite control (sprite changes according to the type of stun)
		if (textbox_stunned) {sprite_index = Spr_rosette_idle};
		
		
		break;
		
		case player_state.state_ski:
		
		getControls();
		
		var ski_d_spd = 2;

		//calculate the gorund_y
		var current_ski_track = Obj_ski_track;
		if (place_meeting(x, y, current_ski_track)){
			
		}
		
		switch (ski_state_index) {
		
			case ski_state.ski_state_idle:
			//play sound
			if !(audio_is_playing(Snd_ski_slide)){
				audio_play_sound(Snd_ski_slide, 1, true, 0.5, 0, 0.7);
			}
			//jump
			if (jumpKeyPressed) {
				ski_state_index = ski_state.ski_state_jump;
				ski_jump_spd = ski_jump_h;
				current_ski_spd = 0;
			}
			//ramp
			if (place_meeting(x, y, Obj_ski_ramp)){
				ski_state_index = ski_state.ski_state_ramp;
				ski_ramp_spd = ski_ramp_h;
				current_ski_spd = 0;
			}
			
			current_ski_spd = ski_slide_spd;
			
	//		if (downkey) {
			//	ski_dodge_offset = ski_dodge_d;
			//	y = current_ski_track.ground_y + ski_dodge_offset; 
	//		} else
	//		if (upkey){
			//	ski_dodge_offset = -ski_dodge_d;
			//	y = current_ski_track.ground_y + ski_dodge_offset; 
	//		} else {
				ski_dodge_offset = 0;
				y = current_ski_track.ground_y;
	//		}
			
			
		
			//keep player in bounds of the ski track
			if (place_meeting(bbox_left + 60, y, Obj_ski_track)){ 
				if (rightkey) {
					x += ski_slide_spd
					face = 1;
				}
			}
			if (place_meeting(bbox_right - 60, y, Obj_ski_track)){ 
				if (leftkey) {
					x -= ski_slide_spd;
					face = -1;
				}
			}
		
			//particles
			var ski_slide_particle_system = part_particles_create(Obj_particle_systems.ps_ski_snow, (bbox_right + bbox_left)/2, (bbox_bottom + bbox_top)/2, Obj_particle_systems.pt_ski_snow, 5);
			break;
			
			case ski_state.ski_state_jump:
			
			//stop sliding sound
			if (audio_is_playing(Snd_ski_slide)) {audio_stop_sound(Snd_ski_slide)};
			
			ski_jumping = true;
				ski_jump_spd += ski_grav;
				current_ski_spd = ski_jump_spd;
				y += current_ski_spd;
				//y += current_ski_spd;
				if (y >= current_ski_track.ground_y){
					//snap player back to the original intended y position
					y = current_ski_track.ground_y;
					ski_state_index = ski_state.ski_state_idle;
					ski_jump_spd = 0;
					ski_jumping = false;
					ski_jump_spd = ski_jump_h;
					//play land sound
					audio_play_sound(Snd_snow_crash, 1, false);
					//create particle system
				var ski_land_jump_ps = part_particles_create(Obj_particle_systems.ps_ski_land_snow, x, bbox_bottom, Obj_particle_systems.pt_ski_land_snow, 30);
				}
				
			break;
			
			case ski_state.ski_state_ramp:
			
			//stop sliding sound
			if (audio_is_playing(Snd_ski_slide)) {audio_stop_sound(Snd_ski_slide)};
			
			ski_ramping = true;
			ski_ramp_spd += ski_grav;
			current_ski_spd = ski_ramp_spd;
			y += current_ski_spd;
			if (y >= current_ski_track.ground_y) || (y > (current_ski_track.bbox_bottom - 30)){
					y = current_ski_track.ground_y;
					ski_state_index = ski_state.ski_state_idle;
					ski_ramp_spd = 0;
					ski_ramp_spd = ski_ramp_h;
					ski_ramping = false;
					//play land sound
					audio_play_sound(Snd_snow_crash, 1, false);
					//particle system
					var ski_land_ramp_ps = part_particles_create(Obj_particle_systems.ps_ski_land_snow, x, bbox_bottom, Obj_particle_systems.pt_ski_land_snow, 50);
				}
			
			
			break;
		}
		
		ski_shadow_y = current_ski_track.ground_y;
		
		y += current_ski_spd;
		
		//get hit
		if place_meeting(x, y, Obj_ski_obstacle_parent){
			if !ski_hit {ski_hit = true};
		}
		if ski_hit {
			ski_hit_timer --;
			if (ski_hit_timer >= 0){
				Scr_blink(blink_time, blink_interval);
			}
			if ski_hit_timer == 0 {
				ski_hit_timer = ski_hit_time;
				visible = true;
				ski_hit = false;
			}
		}
		
		//--------end ski section---------//
		if place_meeting(x, bbox_bottom + 30, Obj_wall){
			//more particles for effect
			//stop sliding sound
			if (audio_is_playing(Snd_ski_slide)) {audio_stop_sound(Snd_ski_slide)};
			part_particles_create(Obj_particle_systems.ps_ski_land_snow, x, bbox_bottom, Obj_particle_systems.pt_ski_land_snow, 30);
			state_index = player_state.state_idle;
		}
		
		break;
		
		case player_state.state_heal:
		getControls();
		if acceptKey {
			global.mainch_heal_timer --;
			
			global.mainch_heal_timer = clamp(global.mainch_heal_timer, 0, global.mainch_heal_time);
			
			if (global.mainch_heal_timer <= 0) //if healing was succesfull
			{
				//discard the heal if there isn't enough vanilla fuel
				if (global.vanilla_force_current < global.mainch_vf_heal_price){
					show_debug_message("dgasdgdasdg");
					state_index = player_state.state_idle;
					global.mainch_heal_timer = global.mainch_heal_time;
				} else 
				//heal the player only if the hp isn't full
				if (global.mainch_hp != global.mainch_max_hp){
					Scr_mainch_hp_heal(global.mainch_heal_vf_amt);
					
					state_index = player_state.state_idle;
					global.mainch_heal_timer = global.mainch_heal_time;
					global.vanilla_force_current -= global.mainch_vf_heal_price;
				}
			}
			//show_debug_message(global.mainch_heal_timer);
		} else { //discard the heal if the player stopped pressing the button midway into the heal
				state_index = player_state.state_idle;
				global.mainch_heal_timer = global.mainch_heal_time;
		}
		show_debug_message([global.vanilla_force_current, global.mainch_vf_heal_price]);
		
		break;
		
	}
}
		
	
