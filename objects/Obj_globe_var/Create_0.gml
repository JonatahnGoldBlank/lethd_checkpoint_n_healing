global.mainch_hp = 100;
global.mainch_max_hp = 100;
global.mainch_hp_precent = global.mainch_hp / global.mainch_max_hp;

global.moving = false;
global.allow_moving = noone;
global.damage = 10; //how much damage the player's attacks deal to enemies

global.enemy = false;

global.died = false;
global.enemy_to_point = undefined;
global.ready_to_battle = false;

global.pull_force = 3;

global.remain = false; //make the charecter to moving in importent parts

global.interactive = true;

global.doing_puzzle = false; //control the mainch sprite when doing puzzles
global.puzzle_bridge1 = false; //once it turns true, it means the puzzle is complete.

global.death_postition_x = 0;
global.death_postition_y = 0;

global.slide_room_camera = false;

global.invisibility_frames = 60 * 3;
global.invisibility_time = global.invisibility_frames;

global.vanilla_force_max = 100;
global.vanilla_force_current = 0;

global.vanilla_force_amt = 15;



//checkpoint
global.spawn_x = 0;
global.spawn_y = 0;
global.spawn_room = room;

//heal
global.mainch_heal_time = 60*1;
global.mainch_heal_timer = global.mainch_heal_time;
global.mainch_vf_heal_price = 20; //how much of the vanilla to take after a heal was performed
global.mainch_heal_vf_amt = 8; //how much to heall the player after they performed a heal using vanilla fuel









//-------------------------------plot-----------------------------//
global.met_icy = false;



//begin boss battles

global.boss1 = false;



global.plot = Scr_default_data();

Scr_game_load();

show_debug_message("plot:" + string(global.plot));