function Scr_fake_tiles_alpha_set(){
	if event_number == 0 {
		shader_set(Shd_transparent_layer);
		shader_set_uniform_f(global.u_fake_tiles_alpha, global.fake_tiles_alpha);
	}
}

function Scr_fake_tiles_alpha_reset(){
	if shader_current() != -1 {shader_reset()};
}