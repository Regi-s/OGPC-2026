
var pd = point_direction(x, y,other.x,other.y)
if (iframes = true)
{
	exit;
}
else if (pd > 180 and pd < 360 and vsp > 0)
{
	vsp -= 50
	with(other){
		hp -= 1;
		if (hp <= 3) {
			gp_enable_if_low_hp();
		}
		if (hp = 0)
		{
			instance_destroy(obj_boss);
			alarm[2] = game_get_speed(gamespeed_fps) * 3;
		}
	}
}
else
{
	global.lives -=1;
	iframes = true;
	alarm[0] = game_get_speed(gamespeed_fps) * 3;
}