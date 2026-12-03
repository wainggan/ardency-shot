// obj_player might have been destroyed before this was even set lol
if variable_instance_exists(self, nameof(cachelist)) {
	ds_list_destroy(cachelist);
}
