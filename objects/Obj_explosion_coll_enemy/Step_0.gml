timer --;
if (timer < 0){instance_destroy()};

var _damage = 30;
if place_meeting(x, y, Obj_mainch_2){
	Scr_mainch_hp_deal(_damage);
}

