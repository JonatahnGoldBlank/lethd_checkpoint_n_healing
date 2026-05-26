attack = true;


var _spears_attack = Obj_trap1brick.x + sprite_width;

for (var i = Obj_trap1brick.x; i < _spears_attack; i += (12 + spears_space))
{
	instance_create_layer(i, y, "spears", Obj_spear);
}