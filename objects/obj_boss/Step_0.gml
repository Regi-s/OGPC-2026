// Find player instance safely
var p = instance_nearest(x, y, obj_astrodude);
var p_ok = instance_exists(p);

// Boss death check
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

// repeat delay timer
if (gp_repeat_enabled) {
	if (gp_cycle_delay_timer > 0) gp_cycle_delay_timer--;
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

// Ground Pound State Machine
switch (gp_state) {
	
	case GPState.TRACK:
		if (p_ok) {
			var tx = p.x;
			var ty = p.y - gp_hover_height;
			
			//Clamp target
			var m = 32;
			tx = clamp(tx, m, room_width - m);
			ty = clamp(ty, m, room_height - m);
			
			var dx = clamp(tx - x, -gp_track_x_speed, gp_track_x_speed);
			var dy = clamp(ty - y, -gp_track_y_speed, gp_track_y_speed);
			
			// stop at the wall
			//if (place_meeting(x+hsp,y,obj_boss_wall)) {
			if (place_meeting(x+dx,y,obj_boss_wall)) {
				gp_cancel();
				exit;
			
				/*while (!place_meeting(x + sign(dx), y, obj_boss_wall)) {
					x += sign(dx);
				}*/
			} 
			/*else {
				x += dx;
			}*/
			
			x += dx;
			y += dy;
			
			/*if (place_meeting(x, y + dy, obj_boss_wall)) {
				while (!place_meeting(x, y + sign(dy), obj_boss_wall)) {
					y = sign(dy);
				}
			} else {
				y += dy;
			}*/
			
			x = clamp(x, m, room_width - m);
			y = clamp(y, m, room_height - m);			
		}
		
		gp_track_timer--;
		
		if (gp_track_timer <= 0) {
			gp_state = GPState.DROP;
			gp_vsp = 0;
		}
		exit;
		
	case GPState.DROP:
		gp_vsp += gp_gravity;
		
		if (place_meeting(x, y + gp_vsp, obj_ground_temp)) {
			while (!place_meeting(x, y + sign(gp_vsp), obj_ground_temp)) {
				y += sign(gp_vsp);
			}
			
			// Impact
			gp_fire_ground_icicles();
			
			gp_state = GPState.RECOVER;
			gp_recover_timer = gp_recover_time;
			gp_cycle_delay_timer = gp_min_cycle_delay;
			
			// little hop
			vsp = -8;
		}
		// Safety net: treat room bottom as ground if no collision object found
		else if (y + gp_vsp >= room_height - 32) {
			y = room_height - 32;

			gp_fire_ground_icicles();

			gp_state = GPState.RECOVER;
			gp_recover_timer = gp_recover_time;
			gp_cycle_delay_timer = gp_min_cycle_delay;

			vsp = -8;
		}		
		else {
			y += gp_vsp;			
		}
		exit;
		
	case GPState.RECOVER:
		gp_recover_timer--;
		
		if (gp_recover_timer <= 0) {
			if (gp_repeat_enabled && gp_cycle_delay_timer <= 0) {
				gp_start_track();
			} else {
				gp_state = GPState.NONE;
			}
		}
		// fall through to bounce code
		break;
		
	case GPState.NONE:
		// normal bounce code below
		break;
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
if (hp = 0)
{
	instance_destroy(obj_boss);
	alarm[2] = game_get_speed(gamespeed_fps) * 3;
}
