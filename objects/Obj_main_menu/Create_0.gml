startgame = "Start";
continuegame = "Continue";

option[0, 0] = startgame;
if (file_exists("SaveFile1")){
	option[0, 0] = continuegame;	
}
option[0, 1] = "Settings";
option[0, 2] = "Quit";

option[1, 0] = "Controls";
option[1, 1] = "Reset Game";
option[1, 2] = "Back";

option[2, 0] = "Back";




pos = 0;
menu_level = 0;

op_length = 0;

target_x = 375; //where should the player spawn after the sequence is over
target_y = 450;
target_room = Rm_parlor_view;

