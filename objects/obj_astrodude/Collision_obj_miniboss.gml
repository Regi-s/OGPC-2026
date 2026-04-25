var pd = point_direction(x, y,other.x,other.y)
if (iframes = true) or (sprite_index = spr_miniboss_dead)
{ 
	exit;
}
else if (pd > 180 and pd < 360 and vsp > 0)
{
	vsp -= 30
	with(other)
	{
		hp -= 1;
		if (hp <= 0) {
			global.dying_enemy = 5;
			instance_create_layer(x, y, Instances, obj_dying_enemy);
			instance_destroy();
		}
	}
} 
else
{
	global.lives -=1;
	iframes = true;
	alarm[0] = game_get_speed(gamespeed_fps) * 3;
}