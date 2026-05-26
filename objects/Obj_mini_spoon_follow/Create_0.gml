randomize(){
	image_angle = irandom_range(0, 359);
	image_index = irandom_range(0, image_number - 1);
}
image_speed = 0;
image_alpha = 0;

spinning = true;

can_hurt = false;

target_dir = 0;

wait_time = 15;

audio_play_sound(Snd_snap1, 1, false, 1);