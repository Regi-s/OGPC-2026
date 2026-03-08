// Find player instance safely
var p = instance_nearest(x, y, obj_astrodude);
var p_ok = instance_exists(p);

// repeat delay timer
if (gp_repeat_enabled) {
	if (gp_cycle_delay_timer > 0) gp_cycle_delay_timer--;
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
			
			x += clamp(tx - x, -gp_track_x_speed, gp_track_x_speed);
			y += clamp(ty - y, -gp_track_y_speed, gp_track_y_speed);
			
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
		} else {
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



if (place_meeting(x+hsp,y,obj_boss_wall))
{
	while (!place_meeting(x+sign(hsp),y,obj_boss_wall))
	{
		x = x + sign(hsp);
	}
	hsp = -hsp;
}

if (is_ground_pound)
{
	if (place_meeting(x, y + 1, obj_ground_temp))
	{
		is_ground_pound = false;
	}
		instance_position(obj_astrodude.x + 1000, obj_astrodude.y +1000, self );
}

if (place_meeting(x,y+vsp,obj_boss_wall))
{
	while (!place_meeting(x,y+sign(vsp),obj_boss_wall))
	{
		y = y + sign(vsp);
	}
	vsp = -min(abs(vsp), 10);
}

// Safety net
var m_room = 32;

if (x < m_room) { x = m_room; hsp = abs(hsp); }
else if (x > room_width - m_room) {x = room_width - m_room; hsp = -abs(hsp); }

if (y < m_room) { y = m_room; vsp = abs(vsp); }
else if (y > room_height - m_room) { y = room_height - m_room; vsp = -abs(vsp); }