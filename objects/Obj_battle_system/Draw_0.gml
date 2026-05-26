//draw the arena
//draw_sprite_stretched(Spr_battle_arena, 0, rectangle_x, rectangle_y, rectangle_width, rectangle_height);
if sprite_exists(Spr_battle_arena)
{
	//draw_text(x, y, "it does");	
}
if dodging == true
{
	draw_sprite_ext(Spr_battle_arena, 0, rectangle_x, rectangle_y, (rectangle_width/sprite_get_width(Spr_battle_arena)), rectangle_height/sprite_get_width(Spr_battle_arena), arena_rotation, c_white, 1);
}


//draw_text(x + 120, y, sprite_get_width(Spr_battle_arena));
//draw_text(x + 60, y, rectangle_width/(Spr_battle_arena.sprite_width));
//draw_text(x +20, y, rectangle_width);
//draw_text(x + 60, y, Obj_arena_walls.sprite_width);
//draw_text(x + 90, y, Obj_arena_walls.sprite_height);

if dodging == true
{
	draw_sprite_ext(Spr_introduce_enemy_textbox, 0, introduction_x, introduction_y,  introduction_width/sprite_get_width(Spr_introduce_enemy_textbox) , introduction_height/sprite_get_width(Spr_introduce_enemy_textbox), 0, c_white, 1 );
	draw_set_font(Font_main);
	draw_text_color(introduction_x + 20, introduction_y + 5, "A bell spawns near!", c_white, c_white, c_white, c_white, 1);
}