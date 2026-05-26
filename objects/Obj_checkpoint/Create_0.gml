image_speed = 0;
image_index = irandom_range(0, image_number - 1);

menu_level = 0;

option[0, 0] = "Save Game";
option[0, 1] = "Back";

menu_exists = false;

pos = 0;

op_length = 0;

game_saved = false;

target_x = 0;
target_y = 0;

controlsSetUp();