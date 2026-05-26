// Inherit the parent event
event_inherited();

// with-player behavior
sink_wait_time = 0.5 * 60; //time to wait_before sinking
sink_wait_timer = sink_wait_time;
met = false;
origin_y = y;
sink_spd = 1;
sink_limit = 60;

//melt if too close to lava
lava_dist = 90; //the distance from the lava within the plat melts
melt_time = 180; //the time it take for the plat to melt
melt_timer = melt_time;

