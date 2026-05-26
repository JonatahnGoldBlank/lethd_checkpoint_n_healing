var j = 1.2; //difference between latyers


for (var i = 0; i < image_number; i ++)
{
	j -= (i * 0.02);
//	draw_sprite_ext(sprite_index, i, x, y - i, (_microheight/(i))*(0.9 * i), image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(sprite_index, i, x, y - i, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}