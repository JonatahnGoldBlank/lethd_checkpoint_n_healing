//move in a circle
//if place_meeting(x, y-1, Obj_mainch_2){
dir += rotSpd;

//get our target positions
var _targetX = xstart + lengthdir_x(radius, dir);
var _targetY = ystart + lengthdir_y(radius, dir);

//get our xspd and yspd

//xspd = _targetX - x;
// put this: xspd = 0; instead of the above to make it move vertically
xspd = 0;
yspd = _targetY - y; //found out that if it is changed to xspd the platform moves hrizontaly
//yspd = 0;

x += xspd;
y += yspd;
//}