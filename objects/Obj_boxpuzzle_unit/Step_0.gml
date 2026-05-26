
if (my_manager != noone){
	var caller = my_manager.my_caller;
//	show_debug_message(caller);
	if (!instance_exists(caller)){
		instance_destroy();
	}
	
	if (instance_exists(caller)){
	//blink
	visible = caller.visible;
	}
}

