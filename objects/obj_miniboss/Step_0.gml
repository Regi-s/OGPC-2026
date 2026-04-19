var p = instance_nearest(x, y, obj_astrodude);
var p_ok = instance_exists(p);

if (hp <= 0){
	with (obj_icicle) instance_destroy();
	room_goto(rm_gameover);
	exit;
}

// Hit invincible timer 
if (hit_invincible){
	hit_invincible_timer--;
	if(hit_invincible_timer <= 0){
		hit_invincible = false;	
	}
}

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
	vsp = -min(abs(vsp), 10);
}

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

// Safety net
var m_room = 32;

if (x < m_room) { x = m_room; hsp = abs(hsp); }
else if (x > room_width - m_room) {x = room_width - m_room; hsp = -abs(hsp); }

if (y < m_room) { y = m_room; vsp = abs(vsp); }
else if (y > room_height - m_room) { y = room_height - m_room; vsp = -abs(vsp); }
