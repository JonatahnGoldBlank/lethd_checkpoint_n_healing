spr1_x += spr1_hspd;
spr1_vspd += grav;
spr1_y += spr1_vspd;

spr2_x += spr2_hspd;
spr2_vspd += grav;
spr2_y += spr2_vspd;

destroy_timer -= 0.0005;
if (destroy_timer <= 0){
	instance_destroy();
}