var move = 1
if (place_meeting(-1,y,obj_ground_temp)){
	var move = 1
}

hsp = move * walksp;

if(move) 
{
	hsp = move * walksp;
}

vsp = vsp + grv;

if (place_meeting(x+hsp,y,obj_ground_temp) and hsp != 0)
{
	while (!place_meeting(x+sign(hsp),y,obj_ground_temp) and hsp != 0)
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