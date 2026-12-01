// stage 3

event_inherited();

game_music(mus_stage3);

// enemies

addEnemy("basic0", function () {
	setHp(6);
	
	onDeath = function () {
		bullet_preset_ring(x, y, 10, 60, 0, function (_x, _y, _dir) {
			bullet_shoot_dir(_x, _y, 4, _dir);
		});
	};
});

// sequence

addPause(beat_to_frame(2));

addSection(function () {
	game_background( , 3);
	
	enemy("basic0", WIDTH / 2, 80);
})

addPause(, true)
