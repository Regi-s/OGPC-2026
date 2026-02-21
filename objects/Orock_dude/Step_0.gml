

if (place_meeting(x-1,y-1,invisble_block)){
	hsp = 5
} else if (place_meeting(x+1,y-1,invisble_block)){
	hsp = -5
}

vsp = vsp + grv;

if (place_meeting(x+hsp,y-1,invisble_block) and hsp != 0)
{
	while (!place_meeting(x+sign(hsp),y-1,invisble_block) and hsp != 0)
	{
	    x = x + sign(hsp);
		hsp -= sign(hsp);
	}
	hsp = 0;
}
x = x + hsp;


if (place_meeting(x,y+vsp,invisble_block))
{
	while (!place_meeting(x,y+sign(vsp),invisble_block) and vsp != 0)
	{
		y = y + sign(vsp);
		vsp -= sign(vsp);
	}
	vsp = 0;
}
y = y + vsp;


if (hsp != 0) image_xscale = sign(hsp);