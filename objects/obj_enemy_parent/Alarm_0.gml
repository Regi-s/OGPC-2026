if (instance_exists(obj_astrodude) && distance_to_object(obj_astrodude) < distance_to_player1)
{
	target_x = obj_astrodude.x;
	target_y = obj_astrodude.y;
}
else
{
	target_x = random_range(xstart - 100, xstart + 100);
	target_y = random_range(ystart - 100, ystart + 100);
}

alarm[0] = 60;