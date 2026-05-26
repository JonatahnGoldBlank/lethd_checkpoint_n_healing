//create the spear of the third attack

instance_create_layer(Obj_big_elevator_plat.x + third_att_spear_x_position + 5, y, "spears", Obj_spear);
third_attack = false;

alarm_set(5, 90);
