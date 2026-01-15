key_left = keyboard_check(vk_left);
key_right = keyboard_check(vk_right);
key_jump = keyboard_check_pressed(vk_up) or keyboard_check_pressed(vk_space);

var move = key_right - key_left;

if (key_left or key_right){
	sprite_index = Sastrodude
} else {
    sprite_index = Sastrodudestill	
}
if (hsp != 0) image_xscale = sign(hsp);

hsp = move * walksp;
vsp = vsp + grv;
if (place_meeting(x,y+1,Otile)) && (key_jump)
{
	
	vsp = -12;
	
}

if (place_meeting(x+hsp,y,Otile)){
	while (!place_meeting(x + sign(hsp),y,Otile)){
		x = x + sign(hsp);
	}
	
	hsp = 0;
}
x = x + hsp;

if (place_meeting(x,y+vsp,Otile)){
	while (!place_meeting(x,y + sign(vsp),Otile)){
		y = y + sign(vsp);
	}
	
	vsp = 0;
}
y = y + vsp;

