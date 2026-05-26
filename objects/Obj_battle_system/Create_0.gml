rectangle_width = 120;
rectangle_height = 120;

rectangle_x = 255;
rectangle_y = 125;

top_wall = 0;
down_wall = 0;
right_wall = 0;
left_wall = 0;

arena_rotation = 0;

introduction_x = 215;
introduction_y = 30;

introduction_width = 200;
introduction_height = 60;

dodging = true;

///creating the player inside the arena if the sprite of the arena exists


if sprite_exists(Spr_battle_arena)
{
instance_create_depth(lerp(rectangle_x, rectangle_x + rectangle_width, 0.5), lerp(rectangle_y, rectangle_y + rectangle_height, 0.5), 0, Obj_light );
}
//control width and height of the walls


