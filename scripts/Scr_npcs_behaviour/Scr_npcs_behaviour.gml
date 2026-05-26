// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information


function Scr_npcs_face(_bound_left, _bound_right, _spr_idle, _spr_right, _spr_left){
	
	sprite_index = _spr_idle;
	//first let's check if we're within the vertical bounds of the npc
	if ( Obj_mainch.bbox_bottom < bbox_bottom + 1 && Obj_mainch.bbox_bottom > bbox_top - 1)
	//EXTREMELY IMPORTANT: we add subtruct 1 because without it our y coordinates will be
	//exactly equal to the npc's height, and then nothing would execute
	{
		if Obj_mainch.x > (x - _bound_left) && Obj_mainch.x < x
		{
			sprite_index = _spr_left;
		} 
		if Obj_mainch.x < (x + _bound_right) && Obj_mainch.x > x
		{
			sprite_index = _spr_right;
		}
	}
}

function Scr_enemy_backoff () { //the code to make the enemy bounce a bit if hit by the player
	backoff_timer = 0.4 * 60;
	got_hit = false;
	backoff_side = 0;
	backoff_spd = 4;
	
	//check the direction of the hit
	if instance_exists(Obj_mainch_2){
		if instance_exists(Obj_n_att_coll){
			if place_meeting(x, y, Obj_n_att_coll) {
				got_hit = true;
				
				if Obj_mainch_2.x > (bbox_left + sprite_width/2) {//player comes from the right
					backoff_side = -1; //pushed left
				}
			
				if Obj_mainch_2.x < (bbox_left + sprite_width/2) {//player comes from the left
					backoff_side = 1; //pushed right
				}
			}
		}
	}
	if got_hit && backoff_timer <= 0 {
		backoff_timer --;
		x += backoff_spd*backoff_side;
		
		if backoff_timer <= 0 {backoff_timer = 0.4};
	}
}

function Scr_destroyable(hp){
//	if place
	
}

//make sprite move according to text in the textbox
function Scr_speak_text(){
	if place_meeting(x, y, Obj_mainch_2){
		if (instance_exists(Obj_textbox)){
			if (Obj_textbox.draw_char < Obj_textbox.text_length[Obj_textbox.page]){
				image_speed = 1;
			}
			else {
			image_speed = 0;
			image_index = 0;
			}
		}
	}
}