window_set_caption("Lethal Dessert");


global.puzzles = {
	//state_id: false
};

global.flags = {};

global.kill_count = 0;

global.coins = 0;
displayed_coins = 0;
coins_tick_spd = 1;
coins_alpha = 0;
coins_display_time = 60*3;
coins_display_timer = coins_display_time;

global.camera_freeze = false;
camera_freeze_time = 0.2*60;
camera_freeze_timer = camera_freeze_time;

//Scr_game_load();