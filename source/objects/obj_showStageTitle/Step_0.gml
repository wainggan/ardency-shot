if anim_wait > 0 {
	anim_fade = approach(anim_fade, 1, 0.04 * global.delta_multi);
	if anim_fade >= 1 {
		anim_wait -= global.delta_multi;
	}
}
else {
	anim_fade = approach(anim_fade, 0, 0.04 * global.delta_multi);
	if anim_fade <= 0 {
		instance_destroy();
	}
}
