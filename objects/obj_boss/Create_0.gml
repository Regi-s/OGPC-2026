vsp = choose(-1, 1) * 3;
hsp = choose(-1, 1) * 2.5;
max_hp = 6;
hp = max_hp;
enum GPState { NONE, TRACK, DROP, RECOVER, }
gp_state = GPState.NONE;
ground_pound_triggered = false
gp_repeat_enabled = false

gp_track_time = 30; // how long to follow player (in frames)
gp_track_timer = 0;

gp_hover_height = 170; // how high above player to hover
gp_track_x_speed = 10; // how fast to move sidways during track
gp_track_y_speed = 8; // how fast to move up/down during track

gp_gravity = 1.2; // how fast it accelerates downward
gp_vsp = 0; // special vertical speed for the slam

gp_recover_time = 60; // how long to bounce after impact
gp_recover_timer = 0;

gp_min_cycle_delay = 20; // small pause before next attack starts
gp_cycle_delay_timer = 0;

canShoot = true;
countdownrate = 105;
countdown = countdownrate;
is_ground_pound = false;

hit_invincible = false;
hit_invincible_timer = 0;
hit_invincible_time = 30;

owner = obj_boss
grv_pound = 6;
grv_normal = 0.1;
grv = grv_normal;
walksp = 4;

function gp_start_track() {
	gp_state = GPState.TRACK;
	gp_track_timer = gp_track_time;
}

function gp_fire_ground_icicles() {
	var yy = y + sprite_height * 0.3;
	
	// left
	with (instance_create_layer(x, yy, "Instances", obj_icicle)) {
		direction = 180;
		image_angle = direction;
		speed = 5;
	}
	
	// right
	with (instance_create_layer(x, yy, "Instances", obj_icicle)) {
		direction = 0;
		image_angle = direction;
		speed = 5;
	}
	
	// up
	with (instance_create_layer(x, yy, "Instances", obj_icicle)) {
		direction = 90;
		image_angle = direction;
		speed = 5
	}
}

function gp_enable_if_low_hp() {
	if (hp <= 3) {
		gp_repeat_enabled = true;
		
		if (!ground_pound_triggered) {
			ground_pound_triggered = true;
			gp_start_track();
		}
	}
}

function gp_cancel(){
	gp_state = GPState.NONE;
	gp_track_timer = 0;
	gp_vsp = 0;
	gp_recover_timer = 0;
	gp_cycle_delay_timer = gp_min_cycle_delay;
}
