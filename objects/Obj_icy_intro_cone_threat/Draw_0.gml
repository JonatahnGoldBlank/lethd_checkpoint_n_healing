draw_self();

shader_set(Shd_flash);
draw_set_alpha(flash_alpha);
var flash_col = c_red;
draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_red, flash_alpha);
draw_set_alpha(1);
shader_reset();