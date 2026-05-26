xspd = move_spd;
yspd = 0;

if keyboard_check(vk_up)
{
	yspd = -move_spd;
} else if keyboard_check(vk_down)
{
	yspd = move_spd;
}

if keyboard_check(vk_left)
{
	xspd = move_spd/2;
} else if keyboard_check(vk_right)
{
	xspd = move_spd * 1.5;
}

if !(place_meeting(x + xspd, y, Obj_wall)) {x += xspd};
if !(place_meeting(x, y + yspd, Obj_wall)) {y += yspd};

//sound
if keyboard_check_pressed(vk_space)
{
	audio_play_sound(Snd_quaq, 3, false);
}