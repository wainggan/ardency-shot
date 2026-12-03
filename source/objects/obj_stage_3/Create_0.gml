// stage 3

event_inherited();

game_music(mus_stage3);

// enemies

addEnemy("big0", function () {
	sprite_index = spr_enemy_crystal;
	
	var _y = y;
	y = -64;
	
	setHp(40);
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

addEnemy("basic0", function (_point) {
	sprite_index = spr_enemy_fire;
	
	setHp(12);
	setPoints(100, _point);
});

// sequence

addPause(beat_to_frame(2));

addSection(function(){
	game_background( , 3);
	
	spawnTitle();
});
addPause(10000);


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

addPause(beat_to_frame(24));

addSection(function () {
	spawnTitle();
});

addPause(, true);
