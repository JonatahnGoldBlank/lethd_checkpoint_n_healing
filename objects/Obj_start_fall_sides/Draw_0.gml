//-------------draw sprites moving in parallax----------------//
//sprite setup
var _spr_index = Spr_startfall_side;
var _spr_front = 0;
var _spr_back = 1;

//parallax setup
var p_spd = [1, 1.5]; //parallax amount for each sprite

//pos setup
var right_side_x = 120;
var left_side_x = 720 - right_side_x;


draw_self();