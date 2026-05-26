shake_time = 2*60; //time between each shake
shake_timer = shake_time;
shake_num = 3;
shake_count = 0;
broke_in = false;
initiated = false;

icy_object = noone;

text_id = "";

icy_spawn_x = 760;
icy_spawn_y = 210;

created_threat_cones = false;

cs_mus = undefined;

cutscene_over = false;

icy_ran = false;

//create camera follower
if instance_exists(Obj_mainch_2){
	instance_create_depth(Obj_mainch_2.x, y, depth, Obj_camera_slide_follower);
}

//destroy the cutscene if already happened
if (global.plot.icy_intro = true){
	instance_destroy();	
}