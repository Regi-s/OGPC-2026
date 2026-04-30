if (sprite_index = Sbunny)
{
	global.projectile = obj_carrot
}
if (sprite_index = spr_rock_dude)
{
	global.projectile = obj_boulder
}
if (sprite_index = Sfire_dude)
{
	global.projectile = obj_fire_ball
}
if (sprite_index = spr_leaf_dude)
{
	global.projectile = obj_leaf
}
if (sprite_index = Sicedude)
{
	global.projectile = obj_icicle_bullet
}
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
				with (instance_create_layer(x,y, "player", global.projectile))
				{
					speed = 4.5
					image_angle = point_direction(x, y, obj_astrodude.x,obj_astrodude.y) + random_range(-3, 3)
					direction = image_angle;
				}
			}
			else
			{
				with (instance_create_layer(x,y, "Instances", global.projectile))
				{
					speed = 4.5
					image_angle = point_direction(x, y, obj_astrodude.x,obj_astrodude.y) + random_range(-3, 3)
					direction = image_angle;
				}
			}
		}
	}
}