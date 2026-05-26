color_time = 0;
col = undefined;
comp_col = undefined;
i = 0;

snd_gameover = Snd_game_over;
audio_stop_all();
audio_play_sound(snd_gameover, 1, true);
bg_new_time = 20.5 * 60;
bg_new_timer = 0;
fade_in_alpha = 0;

bg_1_spd = 0.5;
bg_2_spd = 1;

bg_1_x = 0;
bg_2_x = 0;

//set speed for the sprites
image_speed = 0.06316;

option[0] = "Continue";
option[1] = "Quit";
op_index = 0;


target_x = 375; //where should the player spawn after the sequence is over
target_y = 450;
target_room = Rm_parlor_view;



