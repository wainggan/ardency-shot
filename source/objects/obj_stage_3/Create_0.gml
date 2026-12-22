// stage 3

event_inherited();

game_music(mus_stage3);

// enemies

addEnemy("big0", function (_lesshp = false, _smallbullet = false) {
	setSprite(spr_enemy_crystal);
	
	var _y = y;
	y = -64;
	
	setHp(_lesshp ? 50 : 60);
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
	
	b_smallbullet = _smallbullet;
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
				with bullet_shoot_dir(x, y, 1.6, _dir) {
					bullet_set_look(, other.b_smallbullet ? spr_bullet_large : spr_bullet_huge, cb_pink);
				}
				
				sound.play(snd_bulletshoot_2);
			}
			else if b_i % 2 == 0 {
				with bullet_shoot_dir2(x, y, 2, 0.1, 8, _dir) {
					bullet_set_look(, spr_bullet_pill, cb_black);
				}
				
				sound.play(snd_bulletshoot);
			}
			else {
				bullet_preset_plate(x, y, 2, 6, 8, 8, _dir, function (_x, _y, _dir) {
					with bullet_shoot_dir3(_x, _y, 8, 0.4, 0.1, 1, 2, _dir) {
						bullet_set_look(, spr_bullet_line, cb_white);
					}
				});
				
				sound.play(snd_bulletshoot);
			}
			
			b_i += 1;
			b_index += b_point;
			if abs(b_index) > abs(b_length) {
				
			}
			else {
				commandIndex--;
			}
		},
		40,
		function () {
			commandIndex -= 4;
		},
	]);
});

addEnemy("basic0", function () {
	setSprite(spr_enemy_fire);
	
	setHp(20);
	setInvincible(true);
	setPoints(1000, 2);
	setBomb();
	
	var _y = y;
	y = -50;
	
	movement_start(x, _y, 1 / 20, , function () {
		setInvincible(false);
	});
	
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
						bullet_set_look(, spr_bullet_normal, cb_pink);
					}
				});
			lastGroup = bullet_group_end();
			
			sound.play(snd_bulletshoot_2);
			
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
						bullets[i].dir = point_direction(bullets[i].x, bullets[i].y, obj_player.x, obj_player.y) + random_range(-3, 3);
						bullets[i].spd = 3;
					}
				});
			}
		},
		50,
		function () {
			commandIndex -= 2;
		},
	]);
});

addEnemy("tutorial", function (_dir) {
	setSprite(spr_enemy_flower_blue);
	
	setHp(100);
	setPoints(10000, 10);
	
	y = -50;
	
	movement_start(x, HEIGHT + 40, 1 / 480, "linear", function () {
		instance_destroy();
	});
	
	b_dir = _dir;
	
	command_set([
		60,
		6,
		function () {
			bullet_preset_plate(x, y, 2, 32, 24, 20, 270 + b_dir * 30, function (_x, _y, _dir) {
				with bullet_shoot_dir(_x, _y, 7, _dir) {
					bullet_set_look(, spr_bullet_spark, cb_teal);
				}
			});
			
			sound.play(snd_bulletshoot_3);
			
			commandIndex -= 1;
		},
	]);
});

addEnemy("big1", function () {
	setSprite(spr_enemy_fire);
	
	setHp(45);
	
	var _x = x;
	var _y = y;
	
	x += -directionToMove * WIDTH;
	
	b_offset = random(10);
	
	movement_start(_x, _y, 1 / 120);
	
	command_set([
		120,
		function () {
			movement_start(x, y - HEIGHT / 2, 1 / (60 * 8), "linear");
		},
		60 * 8 + 60 * 2,
		function () {
			movement_start(x + directionToMove * WIDTH, y - 16, 1 / 120, , function () {
				instance_destroy();
			});
		},
	]);
	
	command_add([
		120,
		2,
		function () {
			var _wave = wave(-1, 1, 6, b_offset);
			
			with bullet_shoot_dir2(x, y, 2, 0.02, 1, _wave * 360, 12) {
				bullet_set_look(, spr_bullet_small, cb_red);
			}
			
			sound.play(snd_bulletshoot_3);
			
			// less dense bullets around the ends of the sine wave, so there aren't too many walls
			command_get(1)[1] = abs(_wave) > 0.8 ? 3 : 2;
			
			commandIndex -= 1;
		}
	]);
});

addEnemy("basic1", function () {
	setSprite(spr_enemy_thing);
	
	setHp(50);
	
	command_set([
		120,
		function () {
			movement_start(x, y - HEIGHT / 2, 1 / (60 * 8), "linear");
		},
		60 * 8 + 60 * 2,
		function () {
			movement_start(x + (WIDTH + 64) * choose(-1, 1), y - 16, 1 / 120, , function () {
				instance_destroy();
			});
		},
	]);
	
	command_add([
		40,
		function () {
			with bullet_laser(x, y, point_direction(x, y, obj_player.x, obj_player.y), 10, 60) {
				bullet_laser_set_look(, , cb_pink);
			}
		},
		20,
		function () {
			bullet_preset_ring(x, y, 20, 16, irandom_range(0, 359), function (_x, _y, _dir) {
				with bullet_shoot_dir2(_x, _y, 2, 0.02, 3, _dir, 10) {
					bullet_set_look(, spr_bullet_arrow, cb_teal);
					
					bullet_set_dir_target(, 0.5, -90);
					
					bullet_set_command();
					command_timer(40, function () {
						repeat 2 {
							with bullet_shoot_dir2(x + random_range(-2, 2), y + random_range(-2, 2), 5, 0.1, 2, point_direction(x, y, obj_player.x, obj_player.y) + random_range(-30, 30)) {
								bullet_set_look(, spr_bullet_point, cb_black);
							}
						}
						instance_destroy();
					});
				}
			});
			sound.play(snd_bulletshoot);
		},
		40,
		function () {
			sound.play(snd_bulletshoot_2);
		},
	]);
});

addEnemy("basic2", function () {
	setSprite(spr_enemy_flower);
	
	setHp(20);
	
	var _side = choose(-1, 1);
	x = WIDTH / 2 + (WIDTH / 2 + 60) * _side;
	
	movement_start(WIDTH / 2 + (WIDTH / 2 + 60) * -_side, y + 100, 1 / 60 / 3, , function () {
		instance_destroy();
	});
	
	b_dir = 0;
	
	command_set([
		40,
		1,
		function () {
			repeat 2 {
				with bullet_shoot_dir2(x, y, 0.5, 0.01, 1, b_dir + random_range(-1, 1), 20) {
					bullet_set_look(, spr_bullet_smaller, cb_black);
				}
				b_dir += 3.4;
			}
			
			sound.play(snd_bulletshoot_3);
			
			commandIndex -= 1;
		},
	]);
});

addEnemy("big2", function () {
	setSprite(spr_enemy_cat);
	
	setHp(200);
	
	b_side = 1;
	
	command_set([
		30,
		function () {
			bullet_group_start(x, y);
			
			bullet_preset_ring(x, y, 9, 48, irandom_range(0, 359), function (_x, _y, _dir) {
				with bullet_laser(_x, _y, _dir, 120, 40) {
					bullet_laser_set_look(, , cb_white);
				}
			});
			
			with bullet_group_end() {
				dir = -90;
				spd = 2;
				b_side = other.b_side;
				step = function () {
					rotate(0.2 * global.delta_multi * b_side);
				};
			}
			
			b_side *= -1;
			
			sound.play(snd_bulletshoot_2);
		},
		160,
		function () {
			commandIndex = 1;
		},
	]);
});

pattern_add("stage3-miniboss-0", function () {
	b_funnel = 0;
	b_timer = 0;
	b_rot = 0;
	b_side = 1;
	b_moveside = 1;
	
	command_set([
		b_meta ? 60 : 80,
		b_meta ? 30 : 40,
		function () {
			movement_start(WIDTH / 2 + b_moveside * 140 + irandom_range(-60, 60), irandom_range(100, 110), 1 / 40);
			b_moveside *= -1;
			b_funnel = b_meta ? 120 : 150;
		},
		40,
		function () {
			command_get_set_index(3, 0);
		},
		b_meta ? 30 : 40,
		10,
		function () {
			with bullet_shoot_dir2(x + b_funnel, -30, 6, 0.2, 4, 270) {
				bullet_set_look(, spr_bullet_normal, cb_red);
			}
			
			with bullet_shoot_dir2(x - b_funnel, -30, 6, 0.2, 4, 270) {
				bullet_set_look(, spr_bullet_normal, cb_red);
			}
			
			b_funnel = approach(b_funnel, 40, 12);
			if b_funnel <= 40 {
				b_timer = b_meta ? 14 : 20;
				command_get_set_index(1, 0);
				command_get_set_index(2, 0);
				command_get_set_index(3, 100);
			}
			else {
				commandIndex -= 1;
			}
		},
		8,
		function () {
			with bullet_shoot_dir2(x + b_funnel, -30, 6, 0.2, 4, 270) {
				bullet_set_look(, spr_bullet_normal, cb_red);
			}
			
			with bullet_shoot_dir2(x - b_funnel, -30, 6, 0.2, 4, 270) {
				bullet_set_look(, spr_bullet_normal, cb_red);
			}
			
			b_funnel = approach(b_funnel, 30, 0.5);
			
			b_timer -= 1;
			if b_timer <= 0 {
				command_get_set_index(1, 100);
				command_get_set_index(2, 100);
				commandIndex = 1;
			}
			else {
				commandIndex -= 1;
			}
		},
	]);
	
	command_add([
		6,
		function () {
			var _len = 20;
			
			var _x;
			
			_x = x - b_funnel - 10 - irandom_range(10, 20);
			while _x > 0 {
				with bullet_shoot_dir2(_x, -40 + irandom_range(-10, 10), 8, 0.04, 6, 270) {
					bullet_set_look(, spr_bullet_point, cb_red);
				}
				
				_x -= _len;
			}
			
			_x = x + b_funnel + 10 + irandom_range(10, 20);
			while _x < WIDTH {
				with bullet_shoot_dir2(_x, -40 + irandom_range(-10, 10), 8, 0.04, 6, 270) {
					bullet_set_look(, spr_bullet_point, cb_red);
				}
				
				_x += _len;
			}
			
			sound.play(snd_bulletshoot_3);
			
			commandIndex -= 1;
		},
	]);
	command_get_set_index(1, 100);
	
	command_add([
		b_meta ? 11 : 13,
		function () {
			with bullet_shoot_dir(x + b_side * 10 + irandom_range(-2, 2), y, 3, 270, 20) {
				bullet_set_look(, spr_bullet_arrow, cb_blue);
			}
			b_side *= -1;
			
			sound.play(snd_bulletshoot);
			
			commandIndex -= 1;
		},
	]);
	command_get_set_index(2, 100);
	
	command_add([
		1,
		function () {
			b_rot = bullet_preset_golden2(x, y, b_meta ? 72 : 64, b_meta ? 4 : 3, 0, b_rot, , function (_x, _y, _dir) {
				with bullet_shoot_dir3(_x, _y, 0.1, 0.5, 8, 0.1, 1.9, _dir + 180) {
					bullet_set_look(, spr_bullet_arrow, cb_blue);
				}
			});
			
			sound.play(snd_bulletshoot);
			
			commandIndex -= 1;
		},
	]);
	command_get_set_index(3, 100);
});

addEnemy("miniboss0", function () {
	setBoss();
	
	setSprite(spr_boss_red, true);
	setInvincible(true);
	
	x = WIDTH / 2 - 58;
	y = -80;
	
	movement_start(WIDTH / 2, 200, 1 / 40, , function () {
		setInvincible(false);
		startPhase();
	});
	
	setPatterns([
		new Pattern("stage3-miniboss-0"),
	]);
	
	b_meta = false;
		
	setPhases([
		new AttackPhase(beat_to_time(8 * 4), [0]),
		new AttackPhase(beat_to_time(8 * 4), [0], function () {
			b_meta = true;
		}),
	]);
});

addEnemy("rain", function (_dir, _spd) {
	setHp(26);
	setPoints(500, 2);
	
	setSprite(spr_enemy_flower_blue);
	
	movement_start(WIDTH / 2 + (WIDTH / 2 + 64) * _dir, y, 1 / abs(x - (WIDTH / 2 + (WIDTH / 2 + 64) * _dir)) * _spd, "linear", function () {
		instance_destroy();
	});
	
	command_set([
		3,
		function(){
			with bullet_shoot_dir(x, y, 1, random_range(180, 360)) {
				y_vel = -1
				bullet_set_vel_target_y(, 0.01, 2);
				
				bullet_set_look(, spr_bullet_point, choose(cb_teal, cb_pink));
			}
			
			commandIndex -= 1;
		}
	]);
});

pattern_add("stage3-boss-0", function () {
	command_set([
		new CommandBeat(8),
		function () {
			var _dir = point_direction(x, y, obj_player.x, obj_player.y)
			for (var i = 2; i < 6; i++) {
				with bullet_shoot_dir(x, y, 0.5 + i * 0.6, _dir) {
					bullet_set_look(, spr_bullet_heart, cb_black);
				}
			}
			
			sound.play(snd_bulletshoot);
			
			commandIndex -= 1;
		},
	]);
	
	command_add([
		20,
		new CommandBeat(16),
		function () {
			bullet_preset_ring(x, y, 12, 0, point_direction(x, y, obj_player.x, obj_player.y) + (360 / 12 / 2), function (_x, _y, _dir, _i) {
				with bullet_laser(_x, _y, _dir, 20, 40) {
					bullet_laser_set_look(, , cb_green);
				}
			});
				
			sound.play(snd_bulletshoot_2);
				
			commandIndex -= 1;
		},
	]);
		
	command_add([
		20,
		4,
		function () {
			bullet_preset_ring(x, y, 3, 0, wave(-480, 480, 10), function (_x, _y, _dir, _i) {
				with bullet_shoot_dir2(_x, _y, 10, 0.3, 2, _dir) {
					bullet_set_look(, spr_bullet_normal, cb_indigo);
				}
			});
				
			sound.play(snd_bulletshoot_3);
				
			commandIndex -= 1;
		},
	]);
				
	command_add([
		120,
		90,
		function () {
			movement_start(approach(x, obj_player.x + irandom_range(-16, 16), 32), 96 + irandom_range(-8, 64), 1 / 60);
			command_repeat(5);
		},
		240,
		nextPattern,
	]);
});

pattern_add("stage3-boss-2", function () {
	b_ldir = 1;
	
	command_set([
		24,
		function(){
			bullet_preset_plate(irandom_range(0, WIDTH), 32, 7, 20, 16, 2, random_range(270 - 10, 270 + 10), function (_x, _y, _dir) {
				bullet_preset_line2(_x, _y, _dir, 12, 6, function (_x, _y, _dir) {
					with bullet_shoot_dir3(_x, _y, 1, 0.8, 8, 0.8, 2, _dir) {
						bullet_set_look(, spr_bullet_small, cb_indigo);
					};
				})
			});

			commandIndex -= 1;
		}
	]);
	
	command_add([
		20,
		new CommandBeat(8 * 4),
		function () {
			bullet_preset_ring(x, y, 24, 0, irandom_range(0,360), function(_x, _y, _dir, _i){
				with bullet_laser(_x, _y, _dir, 80, 48) {
					bullet_laser_set_look(, , cb_green);
					angle_vel = 0.06 * other.b_ldir;
				}
			});
			
			b_ldir = -b_ldir;
			
			commandIndex -= 1;
		},
	]);
	
	command_add([
		120,
		new CommandBeat(8 * 3),
		function () {
			movement_start(approach(x, clamp(obj_player.x + irandom_range(-16, 16), WIDTH/2 - 64, WIDTH/2 + 64), 32), 96 + irandom_range(-8, 64), 1 / 60);
			command_repeat(4);
		},
		new CommandBeat(8 * 3 * 4),
		nextPattern,
	]);
});

addEnemy("boss", function () {
	setBoss();
	
	setSprite(spr_boss_red, true);
	setInvincible(true);
	
	x = WIDTH + 40;
	y = 200;
		
	movement_start(WIDTH / 2, 100, 1 / 180, , function () {
		textbox_scene_create([
			["a", [spr_portraittest, 0, -1]],
			["b", [spr_car, 0, 1]],
			["c", [spr_portraittest, 0, -1]],
			["e", [spr_car, 0, 1]],
			["what", [spr_portraittest, 0, -1], function () {
				game_music(mus_boss3);
				setInvincible(false);
				startPhase();
			}],
		]);
	});
	
	setPatterns([
		new Pattern("stage3-boss-0"),
		new Pattern("stage3-boss-2"),
	]);
		
	setPhases([
		new AttackPhase(beat_to_time(16 * 4), [1]),
		new AttackPhase(beat_to_time(16 * 4), [0]),
	]);
});

// sequence

// stageIndex = 10

b_mix_start = #448899;
b_mix_end = #994477;

addSection(function () {
	game_background(, 6, 12);
	render.look_set_water(b_mix_start, #333344, true);
	render.look_set_overlay(0.02, #2211ff, true);
	render.look_set_atmosphere(0.08, [ #ff22ff, c_orange], true);
	// render.look_set_water_mix(c_white, , true);
});

addSection(function () {
	enemy("boss", 0, 0);
});

addPause(, true);

addPause(beat_to_frame(2));

addSection(function () {
	game_background(, 3, 0.01);
	render.look_set_overlay(0.1, #2211ff);
	
	enemy("big0", WIDTH / 2, 100);
});

addPause(beat_to_frame(8));

addPause(, true);

addSection(function () {
	render.look_set_water(merge_colour(b_mix_start, b_mix_end, 0.333));
	
	enemy("big0", WIDTH / 2 - 200, 80);
	enemy("big0", WIDTH / 2 + 200, 80);
});

addPause(beat_to_frame(24 - 2));

addSection(function () {
	game_background([1, 2]);
	
	spawnTitle("STAGE 3");
});

addPause(beat_to_frame(8));

addSection(function () {
	render.look_set_water(merge_colour(b_mix_start, b_mix_end, 0.666));
	
	enemy_delay("basic0", WIDTH / 2, 240, beat_to_frame(0));
	
	enemy_delay("tutorial", WIDTH / 2 - 190, 120, beat_to_frame(2), [1]);
	enemy_delay("tutorial", WIDTH / 2 + 190, 120, beat_to_frame(2), [-1]);
	
	enemy_delay("tutorial", WIDTH / 2, 100, beat_to_frame(4), [0]);
});

addPause(beat_to_frame(24));

addSection(function () {
	game_background(, 2);
	
	render.look_set_water(b_mix_end, #443333);
	
	for (var i = 0; i < 4; i++) {
		enemy_delay("big1", 40, HEIGHT - 140 + i * 15, beat_to_frame(4 * (i * 2)));
		enemy_delay("big1", WIDTH - 40, HEIGHT - 140 + i * 15, beat_to_frame(4 * (i * 2 + 1)));
	}
	
	enemy_delay("basic0", WIDTH / 2, 240, beat_to_frame(16));
});

addPause(beat_to_frame(64));

addSection(function () {
	for (var i = 0; i < 6; i++) {
		enemy_delay("big0", WIDTH / 2 + sin(i * 0.2) * 160, irandom_range(70, 100), beat_to_frame(i * 9), [true, true])
	}
	
	for (var i = 1; i < 2; i++) {
		enemy_delay("big1", 60, HEIGHT - 100, beat_to_frame(16 * (i * 2) - 1));
		enemy_delay("big1", WIDTH - 60, HEIGHT - 100, beat_to_frame(16 * (i * 2 + 1)));
	}
});

addPause(beat_to_frame(64));

addSection(function () {
	enemy_delay("basic1", WIDTH / 2, 140, beat_to_frame(2));
	
	enemy_delay("basic1", WIDTH / 2, 140, beat_to_frame(14));
	enemy_delay("basic2", 0, 40, beat_to_frame(16));
	
	enemy_delay("basic2", 0, 80, beat_to_frame(20));
	
	enemy_delay("basic1", WIDTH / 2 - 80, 100, beat_to_frame(26));
	enemy_delay("basic1", WIDTH / 2 + 80, 100, beat_to_frame(26));
	
	enemy_delay("basic2", 0, 90, beat_to_frame(30));
	
	enemy_delay("big2", WIDTH / 2, 100, beat_to_frame(44));
	enemy_delay("big1", 70, HEIGHT - 120, beat_to_frame(31));
	enemy_delay("big1", WIDTH - 70, HEIGHT - 120, beat_to_frame(31));
});

addPause(beat_to_frame(64));

addPause(, true);

addSection(function () {
	enemy("miniboss0", WIDTH / 2, 100);
});

addPause(, true);

addPause(beat_to_frame(4));

addSection(function () {
	spawnUpgrade();
});

addPause(beat_to_frame(4));

addSection(function () {
	for (var i = 1; i < 18; i++) {
		var _c = i % 2 == 0 ? 1 : (i % 3 == 0 ? 1 : -1);
		enemy_delay("rain", WIDTH / 2 + ((WIDTH / 2) + 128) * _c, irandom_range(-8, 160), power(i * 8, 0.6) * 60, [-_c, 1]);
	}
	
	enemy_delay("basic0", WIDTH / 2 - 70, 240, beat_to_frame(20));
	enemy_delay("basic0", WIDTH / 2 - 60, 250, beat_to_frame(40));
});

addPause(beat_to_frame(64 - 8) - 1);

addPause(, true);

