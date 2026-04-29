
if (instance_exists(obj_astrodude)) && canShoot == true
{
	pd = point_distance(obj_astrodude.x, obj_astrodude.y, x, y);

	if (pd < 1500 && pd > 450)
	{
		countdown--;
		if (countdown <= 0)
		{
			countdown = countdownrate + random_range (-10, 10);			
			
			if ( room = rm_desert_jungle )
			{
				with (instance_create_layer(x,y, "player", obj_fire_ball))
				{
					speed = 4.5
					image_angle = point_direction(x, y, obj_astrodude.x,obj_astrodude.y) + random_range(-3, 3)
					direction = image_angle;
				}
			}
			else
			{
				with (instance_create_layer(x,y, "Instances", obj_fire_ball))
				{
					speed = 4.5
					image_angle = point_direction(x, y, obj_astrodude.x,obj_astrodude.y) + random_range(-3, 3)
					direction = image_angle;
				}
			}
		}
	}
}