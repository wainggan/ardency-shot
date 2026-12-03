//if !active exit

lastX = x;

if step != undefined step();

command_update();
movement_update();

shakeAmount -= global.delta_multiNP

if onGround {
	y += render.backgroundSpeed * global.delta_multi;
}

if hp > maxhp {
	maxhp = hp
}


if timer != -1 || timerMod != undefined {
	timer += global.delta_multi;
	if timerMod != undefined {
		if timerMod[currentTimerMod] < timer {
			if currentTimerMod == currentHpMod hp = 0;
			currentTimerMod++;
		}
	} else {
		if timer > ftime {
			hp = 0;
			time()
		}
	}
}
if timerMinActive timerMin -= global.delta_multi
time_total += global.delta_multi

phaseTimer += global.delta_milliP
if phaseStartTimer >= 0 {
	phaseStartTimer -= global.delta_milliP
	if phaseStartTimer < 0 {
		phaseStartTimer = -1;
		startPattern()
	}
} else {
	time_phase += global.delta_multi
}


if hp <= 0 && shakeFix == undefined { // todo: complete rewrite
	if timerMod == undefined time()
	
	var _godWHYY = false
	if currentPhase != -1 {
		_godWHYY = nextPhase()
		
		screenShake_set(4, 0.3)
		game_pause(4)
		
		var inst = instance_create_layer(x, y, layer, obj_bulletdestroyer)
		inst.targetSize = deathRadius
		inst.sizeSpeed = 32;
		inst.bulletBonus = true;
		inst.destroy = false;
		inst.destroyAll = true;
		
		sound.play(snd_bossphase)
	}
	
	if !_godWHYY {
		var _checkHpMod = hpModArray == undefined || currentHpMod >= array_length(hpModArray)
		if _checkHpMod {
			global.score += scoreGive;
		
			repeat 20
				text_splash_random(x, y, round(scoreGive/20), 96, 20, 20)
			
			if !bossFlag && deathRadius > 0 {
				with instance_create_layer(x, y, layer, obj_bulletdestroyer) {
					// obj_bulletdestroyer is removed if currentSize is equal to targetSize
					// so, kill after one frame
					targetSize = other.deathRadius;
					currentSize = other.deathRadius;
					sizeSpeed = 32;
					bulletBonus = true;
					destroy = true;
					destroyAll = false;
				}
			}
		
			instance_create_depth(x, y, depth + 100, obj_effect_hitpop).sprite_index = sprite_index;
			
			var _spread = (16 * 1) / (log10(1 / 5 + 1)) * log10(pointGive / 5 + 1);
			
			for (var i = 0; i < pointGive; i++) {
				var _offset;
				if pointGive == 1 {
					_offset = 0;
				}
				else {
					_offset = (i / (pointGive - 1) * 2 - 1) * _spread;
				}
				
				var _inst = instance_create_layer(x, y, "Instances", obj_collectable);
				
				// obj_collectable moves x_vel to zero by damp per frame.
				// integration yields this.
				var _vel = sqrt(2 * _inst.damp * abs(_offset)) * sign(_offset);
				
				with _inst {
					sprite_index = spr_collectable_point;
					scoreGive = 1000;
					x_vel = _vel;
					y_vel = -2;
				}
			}
			
			if bombGive != 0 {
				var _inst = instance_create_layer(x, y, "Instances", obj_collectable);
				
				with _inst {
					sprite_index = spr_collectable_bomb;
					bombGive = true;
					scoreGive = 1000;
					x_vel = 0;
					y_vel = -1;
				}
			}
	
			var shockwave = render.shockwave_create(x, y)
			shockwave.mode = 1
			shockwave.scaleTarget = deathRadius * 2
			shockwave.scaleSpeed = 24
		
			//game_pause(2)
			if bossFlag {
				screenShake_set(5, 0.2);
				//instance_create_layer(0, 0, "Instances", obj_kosplash);
				
				game_pause(26)
				shakeAmount = 26
				
				instance_create_layer(x, y, layer, obj_effect_hit)

				
			} else {
				screenShake_set(2, 0.25);
				sound.play(snd_enemydeath)
			}
		
		}
	
		onDeath();
		if canDie {
			shakeFix = 1
			particle_burst(x, y, ps_enemypop_1)
		}
	}
	
	//func_destroyBullets()
}
if shakeFix != undefined {
	

	shakeFix -= global.delta_multi
	if canDie && shakeFix < 0 instance_destroy();
}

fade = max(fade - global.delta_multi, 0)
importantAnim.update(global.delta_milli, x);