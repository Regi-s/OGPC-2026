

if (place_meeting(x-1,y-1,obj_ground_temp)){
	hsp = 5
} else if (place_meeting(x+1,y-1,obj_ground_temp)){
	hsp = -5
}

vsp = vsp + grv;

if (place_meeting(x+hsp,y-1,obj_ground_temp) and hsp != 0)
{
	while (!place_meeting(x+sign(hsp),y-1,obj_ground_temp) and hsp != 0)
	{
	    x = x + sign(hsp);
		hsp -= sign(hsp);
	}
	hsp = 0;
}
x = x + hsp;


if (place_meeting(x,y+vsp,obj_ground_temp))
{
	while (!place_meeting(x,y+sign(vsp),obj_ground_temp) and vsp != 0)
	{
		y = y + sign(vsp);
		vsp -= sign(vsp);
	}
	vsp = 0;
}
y = y + vsp;

if (hsp != 0) image_xscale = sign(hsp);