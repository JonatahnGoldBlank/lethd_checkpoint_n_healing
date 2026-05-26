/// end the red warning and destroy the safe zone 

first_attack = false;
second_attack = false;

//calculate how many spears we can fit inside th left side of the platform
//creat the spear after the warning is over

var _left_sided_spears = floor( Obj_safe_zone.x);

for (var i = Obj_big_elevator_plat.x; i < _left_sided_spears; i += 12 + spear_space) //12 = width of the spears
{
	
		instance_create_layer(i, y, "spears", Obj_spear);
}

var _right_sided_spears = floor((Obj_big_elevator_plat.sprite_width - (Obj_safe_zone.x + Obj_safe_zone.sprite_width)));

for (var j = (Obj_safe_zone.x + Obj_safe_zone.sprite_width); j < (Obj_big_elevator_plat.x + Obj_big_elevator_plat.sprite_width ); j += 12 + spear_space)
{
	instance_create_layer(j, y, "spears", Obj_spear);
}


show_debug_message(2*(Obj_big_elevator_plat.x) + Obj_big_elevator_plat.sprite_width - (Obj_safe_zone.x + Obj_safe_zone.sprite_width));

instance_destroy(Obj_safe_zone);


alarm_set(2, 120); //to clean the spears from screen

