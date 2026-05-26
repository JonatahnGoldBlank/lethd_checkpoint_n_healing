var spd = 2;
if (y < (ystart + spd)) && spawning {
	image_alpha = abs((y - spawn_y)/(spawn_y - ystart));
	y += spd;
}
if (y > ystart) && spawning{
	image_alpha = 1;
	spawning = false;
}
if !spawning {
	y = Scr_wave(ystart, ystart - 15, 2, 0);
	flash_alpha = Scr_wave(0.3, 0, 2, 0);
}