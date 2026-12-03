var _start_x = -40;
var _start_y = HEIGHT * 3 / 5;
var _end_x = WIDTH + 40;
var _end_y = _start_y - 60;

var _length = point_distance(_start_x, _start_y, _end_x, _end_y);
var _dir = point_direction(_start_x, _start_y, _end_x, _end_y);

draw_sprite_ext(spr_widepixel, 0, _start_x, _start_y - 20, _length, (40 + 10 + 10 + 4) / 2  * tween(Tween.Back, max(anim_fade - 0.5, 0) * 2), _dir, c_white, 1);
draw_sprite_ext(spr_widepixel, 0, _start_x, _start_y, _length * tween(Tween.Smooth, anim_fade), 10/2, _dir, c_black, 1);
draw_sprite_ext(spr_widepixel, 0, _end_x, _end_y - 40, _length * tween(Tween.Smooth, anim_fade), 10/2, _dir + 180, c_black, 1);

draw_set_halign(fa_left);
draw_set_valign(fa_middle);

draw_set_font(ft_splash);
draw_set_colour(c_black);

var _text_str = "STAGE 1";
var _text_height = (40 - 5 - 5) / string_height(_text_str);
var _text_length = string_width(_text_str) * _text_height + 20;
var _text_offset = global.time % _text_length;
var _text_x = _start_x - lengthdir_x(_text_offset, _dir);
var _text_y = _start_y - lengthdir_y(_text_offset, _dir) - 20;

while _text_x < WIDTH {
	draw_text_transformed(_text_x, _text_y + 2, _text_str, _text_height, _text_height * tween(Tween.Linear, anim_fade), _dir);
	_text_x += lengthdir_x(_text_length, _dir);
	_text_y += lengthdir_y(_text_length, _dir);
}

draw_set_valign(fa_top);

