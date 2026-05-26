snd_backtrack= Snd_intro_sequence;
audio_play_sound(snd_backtrack, 1, false);

if (instance_exists(Obj_mainch_2)){
	with (Obj_mainch_2){
		state_index = player_state.state_empty;
	}
}

text_array = [
	"intro_seq_1",
	"intro_seq_2",
	"intro_seq_3",
	"intro_seq_4",
	"intro_seq_5",
	"intro_seq_6",
	"intro_seq_7"
];

text_index = 0;
text_id = text_array[text_index];

backtrack_time = 59*60;

mark_arr = [54*60, 48*60, 42.7*60, 36*60, 30*60, 24*60, 20*60];

mark_index = 0;

mark_end_seq = 0;

//target_x = 375; //where should the player spawn after the sequence is over
//target_y = 450;
target_x = - 100;
target_y = - 100;
target_room = Rm_titlemenu;

able_to_show_text = true; //turns false once the intro is over/ the player skipped the cutscene

controlsSetUp();
getControls();

frame_index = 0;

