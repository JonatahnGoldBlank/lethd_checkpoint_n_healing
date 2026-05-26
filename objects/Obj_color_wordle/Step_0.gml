//get the guess here
var guess = [
inst_button_red.image_blend,
inst_button_orange.image_blend,
inst_button_pink.image_blend,
inst_button_purple.image_blend,
inst_button_green.image_blend,
inst_button_aqua.image_blend
//the image_blend is set to the color variables in this code so yeah
]



//controlling the algorithm

for (var i = 0; i < password_length; i ++)
{
	//guess
	
	for (var j = 0; j < password_length; j ++)
	{
		if Obj_guess_wordle_control.submitted == true {
		//sequence
		if (guess[i] == _color_sequence[j])
		{
			if (i == j) 
			{
				result[i] = "v"
			} 
			else {result[i] = "o"};
			}
		}
	}
	
}



