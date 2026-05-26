//create platform
myplat = instance_create_layer(x  - 45, y, "Inst_walls", Obj_semiSolidPlat);
myplat.image_xscale = 90/sprite_get_width(myplat.sprite_index);

// with-player behavior
sink_wait_time = 0.3 * 60; //time to wait_before sinking
sink_wait_timer = sink_wait_time;
met = false;
origin_y = y;
sink_spd = 1;
sink_limit = 60;

image_speed = 0;

lamp_h = 20;
//create light
mylight = instance_create_layer(x, y + lamp_h, "Inst_lamp_lights", Obj_lamp_light);