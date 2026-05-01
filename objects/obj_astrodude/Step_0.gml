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
	audio_play_sound(snd_Astro_Dude_Jumping, 10, false);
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
if (hsp != 0) image_xscale = sign(hsp);

if (room == rm_ice_cave) and (place_meeting(x,y+1,Oground) and hsp != 0) and (!audio_is_playing(snd_walking_on_ice))
{
	walk_sound_id = audio_play_sound(snd_walking_on_ice,15,false);
	walk_sound_timer = walk_sound_max_time;
}

if (room == rm_bunny_ball) and (place_meeting(x,y+1,Oground) and hsp != 0) and (!audio_is_playing(snd_walking_in_bunns))
{
	walk_sound_id = audio_play_sound(snd_walking_in_bunns,15,false);
	walk_sound_timer = walk_sound_max_time;
}

if (room == rm_desert_jungle) and (place_meeting(x,y+1,obj_ground_temp) and hsp != 0) and (!audio_is_playing(snd_Walking_in_desert))
{
	walk_sound_id = audio_play_sound(snd_Walking_in_desert,15,false);
	walk_sound_timer = walk_sound_max_time;
}

if (walk_sound_timer > 0)
{
	walk_sound_timer -= delta_time / 1000000;
	
	if(walk_sound_timer <= 0)
	{
		if (audio_is_playing(walk_sound_id))
		{
			audio_stop_sound(walk_sound_id);
		}
		
		walk_sound_id = -1;
	}	
}

if (iframes = true)
{
	image_alpha = 0.4
}
else
{
	image_alpha = 1
}
if (global.lives = 0)
{
	room_goto(rm_gameover)
}
global.checkx = x;
global.checky = y;