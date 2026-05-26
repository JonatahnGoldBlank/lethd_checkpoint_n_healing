function Scr_player_states(){
	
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
		if onGround && (downkey || place_meeting(x, y, Obj_wall))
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
	
	
	if crouching { xspd = moveDir * crouching_spd}; //-----------------------------code to stop moving if crouching---------------------------------------//
	

	//x collision
	var _subPixel = 1;
	var wallgrab = false;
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
			var horiwall = instance_place(x + xspd, y, Obj_wall);
			if (!position_meeting((sign(xspd) == 1) ? horiwall.bbox_left : horiwall.bbox_right, horiwall.bbox_top - 1, Obj_wall))
			if jumpKeyPressed {
				show_debug_message("dvfdf");
				wallgrab = true;
			}
			if wallgrab && (jumpKey){wallgrab = false};
			
			if wallgrab {
				grav = 0;
			}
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
		if can_dash {
			if dashKey {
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
			} else if dash_timer <= 0 {dashing = false};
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
	} else if !place_meeting(x, y + moveSpd[0], Obj_lader) || (place_meeting(x, y + 1, Obj_semiSolidPlat) && place_meeting(x, y, Obj_lader)) {on_ladder = false};

	
	if !on_ladder {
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
		if place_meeting(x, y + 1, Obj_jumpy)&& (!place_meeting(x, y, Obj_wall)){
			_floorIsSolid = true;	
		}
	//}
	
	//noraml jumps
	if jumpKeyBuffered && jumpCount < jumpMax && (!downkey || _floorIsSolid)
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
	
	} else if on_ladder {
		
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
			instance_destroy();	
		}
	} else {
	crushTimer = 0;
	}
	
	if attacking {
		if n_attack {
			n_attack_timer --;
		}
		if u_attack {
			u_attack_timer --;
		}
	}
	
	//attack
	if attackKey && !attacking && !dashing && !jumpKeyPressed && !upkeyPressed && !upkey {
		//attack_side = 1;
		//if face == 0 {attack_side = -1} else {attack_side = 1};
		
		//normal attack
		n_attack = true;
		attacking = true;
		if face == 1 {
			instance_create_depth(x + face*20, y - sprite_height/2, depth - 1, Obj_n_att_coll);
		} else if face == -1 {
			instance_create_depth(x + face*20, y - sprite_height/2, depth - 1, Obj_n_att_coll);
		}
		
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
		}
	}
	
	if u_attack_timer <= 0 {
		if instance_exists(Obj_u_att_coll){
			instance_destroy(Obj_u_att_coll);
		}
		attacking = false;
		u_attack = false;
		u_attack_timer = 0.3*60
		};
		
		//show_debug_message(instance_number(Obj_u_att_coll));
		
		if !can_be_damaged {
			inv_timer -= 1;
	
			if inv_timer <= 0 {
				can_be_damaged = true;
				inv_timer = 0;
			}
		}
	
//sprite control
//walking
if abs (xspd) > 0 {sprite_index = Spr_mainch_walk};
//running
if abs (xspd) >= moveSpd[1] {sprite_index = Spr_mainch_run};
//not moving
if xspd == 0 {sprite_index = Spr_mainch_stand};
//in the air
if !onGround {sprite_index = Spr_mainch_jump};
if crouching {sprite_index = crouchspr};

if on_ladder {sprite_index = climbspr};

if climbing_up {sprite_index = climbspr};

if climbing_down {//sprite_index = climbspr;
	sprite_index = Spr_mainch_climb_down;
	} 
if dashing {sprite_index = Spr_mainch_dash};
	
if global.ready_to_battle == true
{sprite_index = Spr_mainch_scared;
instance_create_depth(x, y, 0, Obj_mainch_prison);}


//set the collision mask
mask_index = Spr_mainch_stand;

if crouching {mask_index = crouchspr};

		break;
		
		case player_state.state_dash:
		
		break;
		
	}

}