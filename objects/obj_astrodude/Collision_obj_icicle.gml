if (iframes = false)
{
	x = Ocheckpiont.x;
	y = Ocheckpiont.y;
	global.lives = global.lives -1
	iframes = true;
	alarm[0] = game_get_speed(gamespeed_fps) * 3;

	with (other) {
		instance_destroy();
	}
}