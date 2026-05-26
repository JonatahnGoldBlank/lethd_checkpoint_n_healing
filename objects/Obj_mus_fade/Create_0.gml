point_x = bbox_right;
point_y = bbox_top;

start_y = bbox_bottom; //where the player first meets the object
start_x = bbox_right;

max_dist = point_distance(point_x, point_y, start_x, start_y);

found_start = false;

vol = 1;


end_vol = 1; //volume of the sound when reaching the end
start_vol = 1;


//special adjustments if we want to calculate the distance only on x or y axis
by_x = false;
by_y = false;