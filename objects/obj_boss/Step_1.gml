if (instance_exists(obj_astrodude)) && canShoot == true
{
	pd = point_distance(obj_astrodude.x, obj_astrodude.y, x, y);

	if (pd < 1500 && pd > 450)
	{
		if (gp_state == GPState.TRACK || gp_state == GPState.DROP) exit;
	
		countdown--;
		if (countdown <= 0)
		{
			countdown = countdownrate + random_range (-10, 10);
			
			with (instance_create_layer(x,y, "Instances", obj_icicle))
			{
				speed = 4.5
				image_angle = point_direction(x, y, obj_astrodude.x,obj_astrodude.y) + random_range(-3, 3)
				direction = image_angle
			}
		}
	}
}