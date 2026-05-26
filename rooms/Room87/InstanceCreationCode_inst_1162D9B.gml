if (!global.plot.fl1_wire_slashed){
	if (!global.plot.fl1_gridbox_puzzle_janitor_key_solved){
		//door is locked
		text_id = "janitor door f1 locked";
	} else {
		//door is unlocked
		text_id = "janitor door f1 unlocked";
	}
} else {
	instance_destroy();
}