//cal the arena to appear
if dodging == true
{
	//create the walls of the rectangle
	
	

	//the down wall
//	down_wall = instance_create_depth(rectangle_x, rectangle_y + rectangle_height - sprite_get_height(Spr_arena_walls), 0, Obj_arena_walls);
//	down_wall.image_xscale  = (Spr_arena_walls.sprite_width); //truns to be 1. that means that bc rect_w = 150 the rest must be 150 yes??
	//the top wall
	top_wall = instance_create_depth(rectangle_x, rectangle_y, -10, Obj_arena_walls);
	var _hor_wall = rectangle_width/(Spr_arena_walls.sprite_width);
	top_wall.image_xscale  =  _hor_wall; //rectangle_width/(Spr_arena_walls.sprite_width); //truns to be 30. that means that bc rect_w = 150 the rest must be 5
	top_wall.image_angle = arena_rotation;
	
	
	down_wall = instance_create_depth(rectangle_x, rectangle_y + rectangle_height - sprite_get_height(Spr_arena_walls), -10, Obj_arena_walls);
	down_wall.image_xscale  = _hor_wall; //rectangle_width/(Spr_arena_walls.sprite_width);
	down_wall.image_angle = arena_rotation;
	
	//the left wall
	left_wall = instance_create_depth(rectangle_x, rectangle_y, -10, Obj_arena_walls);
	left_wall.image_yscale  = rectangle_height/(Spr_arena_walls.sprite_height);
	left_wall.image_angle = arena_rotation;
	
	//the right wall
	right_wall = instance_create_depth(rectangle_x + rectangle_width - sprite_get_width(Spr_arena_walls), rectangle_y, -10, Obj_arena_walls);
	right_wall.image_yscale  = rectangle_height/(Spr_arena_walls.sprite_height); 
	right_wall.image_angle = arena_rotation;
	
	
	
	
	
}