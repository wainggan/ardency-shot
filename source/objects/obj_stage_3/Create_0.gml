// stage 3

event_inherited();

game_music(mus_stage3);

// enemies

addEnemy("big0", function () {
	sprite_index = spr_enemy_crystal;
	
	var _y = y;
	y = -64;
	
	setHp(60);
	setInvincible(true);
	setPoints(100, 4);
	
	movement_start(x, _y, 1 / 40, , function () {
		setInvincible(false);
	});
	
	command_timer(60 * 12, function(){
		command_reset();
		movement_start(x + irandom_range(-64, 64), HEIGHT + 64, 1/360, , function () {
			instance_destroy();
		});
	});
	
	b_i = 0;
	b_dir = 270;
	b_point = choose(-1, 1);
	b_index = 1;
	b_length = 1;
	
	command_set([
		50,
		function () {
			if b_length <= 10 {
				b_length += 2;
			}
			b_point *= -1;
			b_index = b_length * -b_point;
			if instance_exists(obj_player) {
				b_dir = point_direction(x, y, obj_player.x, obj_player.y);
			}
		},
		4,
		function () {
			var _dir = b_dir + b_index * 4;
			
			if b_index == 0 {
				with bullet_shoot_dir(x, y, 2, _dir) {
					bullet_set_look(, spr_bullet_huge, cb_pink);
				}
			}
			else if b_i % 2 == 0 {
				with bullet_shoot_dir2(x, y, 2, 0.1, 8, _dir) {
					bullet_set_look(, spr_bullet_pill, cb_black);
				}
			}
			else {
				bullet_preset_plate(x, y, 2, 6, 8, 8, _dir, function (_x, _y, _dir) {
					with bullet_shoot_dir3(_x, _y, 8, 0.4, 0.1, 1, 2, _dir) {
						bullet_set_look(, spr_bullet_line, cb_white);
					}
				});
			}
			
			sound.play(snd_bulletshoot, 1);
			
			b_i += 1;
			b_index += b_point;
			if abs(b_index) > abs(b_length) {
				
			}
			else {
				commandIndex--;
			}
		},
		30,
		function () {
			commandIndex -= 4;
		},
	]);
});

addEnemy("basic0", function () {
	sprite_index = spr_enemy_fire;
	
	setHp(20);
	setPoints(1000, 2);
	setBomb();
	
	var _y = y;
	y = -50;
	
	movement_start(x, _y, 1 / 20);
	
	command_timer(60 * 4, function () {
		movement_start(irandom_range(-32, WIDTH + 32), HEIGHT + 64, 1 / 300, "smoothStart", function () {
			instance_destroy();
		});
	})
	
	command_set([
		30,
		function () {
			bullet_group_start(x, y);
				bullet_preset_poly(x, y, 4, 3, 2, 0, function (_x, _y, _dir) {
					with bullet_shoot(_x, _y) {
						bullet_set_look(, spr_bullet_small, cb_pink);
					}
				});
			lastGroup = bullet_group_end();
			
			with lastGroup {
				growVel = 0.35;
				growAccel = 0.016;
				
				rotate(irandom_range(0, 359));
				
				step = function () {
					scale(1 + growVel);
					growVel = max(0, growVel - growAccel);
				};
				
				command_timer(20, function () {
					for (var i = 0; i < array_length(bullets); i++) {
						bullets[i].dir = point_direction(bullets[i].x, bullets[i].y, obj_player.x, obj_player.y) + random_range(-2, 2);
						bullets[i].spd = 3;
					}
				});
			}
		},
	]);
});

// sequence

addPause(beat_to_frame(2));

addSection(function () {
	game_background(, 3);
	
	enemy("big0", WIDTH / 2, 100);
});

addPause(beat_to_frame(8));

addPause(, true);

addSection(function () {
	enemy("big0", WIDTH / 2 - 200, 80);
	enemy("big0", WIDTH / 2 + 200, 80);
});

addPause(beat_to_frame(24 - 2));

addSection(function () {
	spawnTitle();
	
	enemy_delay("basic0", WIDTH / 2, 120, beat_to_time(2));
});

addPause(beat_to_frame(8));

addSection(function () {
	enemy_delay("basic0", WIDTH / 2, 120, beat_to_time(2));
});

addPause(, true);
