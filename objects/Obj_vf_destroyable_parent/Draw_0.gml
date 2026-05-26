shader_set(Shd_flash);
draw_set_color(c_red);
draw_sprite_ext(sprite_index, image_index, x, y, image_xscale*size, image_yscale*size, 0, c_red, col);
shader_reset();
draw_set_color(c_white);
draw_self();
