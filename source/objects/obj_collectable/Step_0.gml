var _dist = distance_to_object(obj_player)
if _dist < obj_player.collectDist {
	if latch = false {
		
	}
	latch = true;
}

latchTimer -= global.delta_multi;

if latch && latchTimer <= 0 {
	var _dir = point_direction(x, y, obj_player.x, obj_player.y);
	
	dir += median(angle_difference(_dir, dir), dir_accel * global.delta_multi, -dir_accel * global.delta_multi);
	
	x_vel = lengthdir_x(accel, dir) * global.delta_multi;
	y_vel = lengthdir_y(accel, dir) * global.delta_multi;
	
	accel = clamp(accel + accel_accel * global.delta_multi, 0, 8);
	accel_accel = clamp(accel_accel + 0.02 * global.delta_multi, 0, 0.3);
	
	dir_accel = clamp(dir_accel + dir_accel_accel * global.delta_multi, 0, 52);
	dir_accel_accel = clamp(dir_accel_accel + 0.04 * global.delta_multi, 0, 0.5);
	
	image_angle = point_direction(0, 0, x_vel, y_vel) + 90;
	
	x += x_vel * global.delta_multi;
	y += y_vel * global.delta_multi;
}
else {
	x_vel = approach(x_vel, 0, damp * global.delta_multi);
	y_vel = min(y_vel + 0.04 * global.delta_multi, 3);
	
	image_angle = 0;
	
	dir = 270;
	accel = point_distance(0, 0, x_vel, y_vel);
	
	x += x_vel * global.delta_multi;
	
	var _y_vel = y_vel;
	if obj_player.grazeCollectableSlow > 0 && y_vel > 0 {
		_y_vel *= 1 / 3;
	}
	
	y += _y_vel * global.delta_multi;
}


if sprite_index = spr_collectable_bulletbonus {
	image_alpha = clamp(1 - (142 - _dist) / 142, 0, 1) * 0.8 + 0;
}
else {
	image_alpha = clamp(1 - (96 - _dist) / 96, 0, 1) * 0.5 + 0.5;
}

if y > HEIGHT + 64 {
	instance_destroy()
}
