away = false;
met = false;
falling = false;

fall_spd = 6;
increase_amount = 1.05;

max_velocity = 8;

fall_timer = 0.5 * 60;

my_plat = noone;

rot_spd = 0.01 * 60;

randomize(){
	rot_side = irandom_range(1, -1);
}