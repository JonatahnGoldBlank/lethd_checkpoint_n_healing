// Inherit the parent event
event_inherited();

randomize(){
	pitch= random_range(0.5, 1.2);
}

spr = undefined;
w = 30;




/*
function draw_spr(_spr, _w){
	draw_sprite_stretched(_spr, image_index, x, y, _w/(sprite_get_width(_spr)), sprite_get_height(_spr));
}

