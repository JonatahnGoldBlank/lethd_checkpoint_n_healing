var spd = 2;
var grav = 4;

if (place_meeting(x, y, Obj_wall)){
x += (spd*face);
} else y += 4;

if (place_meeting(x + (spd*face), y - grav, Obj_wall)){
	face = -face;
}

if place_meeting(x, y, [Obj_cableboss, Obj_mainch_2]){
	instance_destroy();
}

var damage = 12;
if place_meeting(x, y, Obj_mainch_2){
	Scr_mainch_hp_deal(damage);
}
