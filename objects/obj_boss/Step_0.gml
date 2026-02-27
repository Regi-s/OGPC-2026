vsp = vsp + grv;

if (place_meeting(x+hsp,y,obj_ground_temp))
{
	while (!place_meeting(x+sign(hsp),y,obj_ground_temp))
	{
	x = x + sign(hsp);
	}
	hsp = -hsp;
}
x = x + hsp;


if (place_meeting(x,y+vsp,obj_ground_temp))
{
	while (!place_meeting(x,y+sign(vsp),obj_ground_temp))
	{
	y = y + sign(vsp);
	}
	vsp = -10;
}
y = y + vsp;




if (place_meeting(x+hsp,y,obj_boss_wall))
{
	while (!place_meeting(x+sign(hsp),y,obj_boss_wall))
	{
	x = x + sign(hsp);
	}
	hsp = -hsp;
}



if (place_meeting(x,y+vsp,obj_boss_wall))
{
	while (!place_meeting(x,y+sign(vsp),obj_boss_wall))
	{
	y = y + sign(vsp);
	}
	vsp = -20;
}


if (is_ground_pound) {
	if (place_meeting(x, y + 1, obj_ground_temp)) {
		//grv = grv_normal;
		//vsp = 0;
		is_ground_pound = false;
		instance_position(obj_astrodude.x + 1000, obj_astrodude.y +1000, self )
				
	}
}