key_right = keyboard_check(vk_right);
key_left = keyboard_check(vk_left);
key_jump = keyboard_check(vk_space) or keyboard_check(vk_up);

var move = key_right - key_left; 

hsp = move * walksp;

if (move){
hsp = move * walksp;	
}

vsp = grv + vsp;

canjump -= 1;
if (canjump > 0) && (key_jump)
{
	vsp = -7;
	canjump = 0;
}

