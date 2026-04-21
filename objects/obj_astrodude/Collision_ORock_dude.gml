
var pd = point_direction(x, y,other.x,other.y)

if(pd > 180 and pd < 360 and vsp > 0)
{
	vsp -= 20
	with(other)
	{
		instance_destroy()
	}
} 
else if (iframes = true)
{
	exit;
}
else
{
	global.lives -=1;
	iframes = true;
	alarm[0] = game_get_speed(gamespeed_fps) * 3;
}
