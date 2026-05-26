function SaveString(_string, _filename){
	var _buffer = buffer_create(string_byte_length(_string) + 1, buffer_fixed, 1);
	buffer_write(_buffer, buffer_string, _string);
	buffer_save(_buffer, _filename);
	buffer_delete(_buffer);
}

function LoadString(_filename){
	var _buffer = buffer_load(_filename);
	var _string = buffer_read(_buffer, buffer_string);
	
	buffer_delete(_buffer);
	return (_string);
}


function Scr_game_save(){
	
	var json_plot = json_stringify(global.plot);
	SaveString(json_plot, "SaveFile1");
	show_debug_message(json_plot);
	
	/*
	ini_open("save.ini");
	
	ini_write_real("player", "x", global.spawn_x = x);
	ini_write_real("player", "y", global.spawn_y = y);
	ini_write_real("player", "room", global.spawn_room = room);
	ini_close();
	show_debug_message(global.spawn_room);
	
	/*
	var save = {}
		
	save.x = Obj_mainch_2.x;
	save.y = Obj_mainch_2.y;
	
	//write to disk
	var json = json_stringify(global.plot);
	ini_open("save.ini");
	ini_write_string("save", "plot", json);
	ini_close();
	show_debug_message(json);
	*/
//	var buffer = buffer_create(string_byte_length(json)+1, buffer_fixed, 1);
//	buffer_write(buffer, buffer_text, json);
//	buffer_save(buffer, "save1.sav");
//	buffer_delete(buffer);
}

function Scr_game_load(){
	
	if (!file_exists("SaveFile1")) return;
	
	//load JSON
	var _json_plot = LoadString("SaveFile1");
	var _struct_plot = json_parse(_json_plot);
	show_debug_message(_struct_plot);
	global.plot = _struct_plot;
	
	/*
	if file_exists("save.ini") {
	ini_open("save.ini");
	
	Obj_mainch_2.x = ini_read_real("player", "x", global.spawn_x);
	Obj_mainch_2.y = ini_read_real("player", "y", global.spawn_y);
	room = ini_read_real("player", "room", global.spawn_room);
	room_goto(global.spawn_room);
	ini_close();
	show_debug_message(global.spawn_room);
	}
	
	/*
	if !(file_exists("save.ini")) exit;
	
	ini_open("save.ini");
	
	var json = ini_read_string("save", "plot", "");
	ini_close();
	
	
	
	if (json != ""){
		if variable_global_exists(global.plot){
		global.plot = json_parse(json);	
		show_debug_message("game is loaded!!!");
		show_debug_message(json);
		}
	}
	
	//var buffer = buffer_load("save1.sav");
	//var json = buffer_read(buffer, buffer_text);
	//buffer_delete(buffer);
	
	//var save = json_parse(json);
	
	//restore room
//	room_goto(save.room);
	
	//store spawn data temporarily
//	global.spawn_x = save.x;
//	global.spawn_y = save.y;
	*/
}

function Scr_game_reset(){
	if file_exists("SaveFile1"){
		file_delete("SaveFile1");
		global.plot = Scr_default_data();
		show_debug_message(global.plot);
	}
}