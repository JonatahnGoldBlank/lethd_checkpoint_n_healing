timer --;
show_debug_message("freeze");
if (timer <= 0){
	instance_destroy();
}