currentSize = 0;
sizeSpeed = 12;
targetSize = 128;

bulletBonus = false;
bulletCharge = false;

destroyAll = false;
destroy = true;
fix = false;

listcache = ds_list_create();
show_debug_message(listcache);

hasTouched = {};
