squish = lerp(squish, 1, 1 - power(1 - 0.9999, global.delta_milliP * 2))

var _offset_x = 0;
var _offset_y = 0;
var _offset_blend = image_blend;
if !latch && obj_player.grazeCollectableSlow > 0 && y_vel > 0 {
	_offset_x = irandom_range(-1, 1);
	_offset_y = irandom_range(-1, 1);
	_offset_blend = #d4cccc;
}

draw_sprite_ext(
	sprite_index,
	image_index,
	round(x + offsetX) + _offset_x,
	round(y + offsetY) + _offset_y,
	image_xscale * squish,
	image_yscale * (1 + (1 - squish)),
	image_angle,
	_offset_blend,
	image_alpha
);

