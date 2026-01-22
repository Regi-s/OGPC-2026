key_right = keyboard_check(vk_right);
key_left = keyboard_check(vk_left);
key_jump = keyboard_check(vk_space) or keyboard_check(vk_up);

var move = key_right - key_left; 

hsp = move * walksp;

if (move){
hsp = move * walksp;	
}

vsp = grv + vsp;

if (place_meeting(x+hsp,y,obj_ground_temp) and hsp != 0)
{
	while (!place_meeting(x+sign(hsp),y,obj_ground_temp) and hsp != 0)
	{
	    x = x + sign(hsp);
		hsp -= sign(hsp);
	}
	hsp = 0;
}

