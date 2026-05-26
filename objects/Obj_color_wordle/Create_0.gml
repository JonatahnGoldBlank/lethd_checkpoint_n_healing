//setup
password_length = 4;

g_ = c_green;
r_ = c_red;
pu_ = c_purple;
pi_ = c_fuchsia;
o_ = c_orange;
a_ = c_aqua;

var _color_list = [g_, r_, pu_, pi_, o_, a_];
total_colors = array_length(_color_list);

//var color_sequence = undefined;

//pick the colors randomally
randomize() {
_color_sequence = array_shuffle(_color_list);
}
show_message(_color_sequence);

/*
for (var i = 0; i < total_colors; i ++)
{
	 _color_sequence = _color_list[i];

}*/

result = array_create(password_length);
for (var i = 0; i < password_length; i ++)
{ result[i] = "x"; }
//show_message(result);

//guess = [g_, r_, pu_, pi_, o_, a_];
//guess = array_shuffle(guess);


