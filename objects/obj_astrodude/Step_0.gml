key_left = keyboard_check(vk_left);
key_right = keyboard_check(vk_right);
key_jump = keyboard_check_pressed(vk_space) or keyboard_check_pressed(vk_up);

if (key_right or key_left) {
	sprite_index = Splayerwalk
}

if !(key_right or key_left) {
	sprite_index = Splayerstill
}

var move = key_right - key_left;

hsp = move * walksp;

if(move) 
{
	hsp = move * walksp;
}

vsp = vsp + grv;

canjump -= 1;
if (canjump > 0) && (key_jump)
{
	vsp = -7;
	canjump = 0;
}

if (place_meeting(x,y+1,obj_ground_temp)) and (key_jump)
{
	
	vsp = -24;
}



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

if !(hsp = 0) image_xscale = -1 else image_xscale = 1;
