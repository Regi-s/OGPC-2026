vsp = 0;
owner = obj_boss
grv_pound = 1.5;
grv_normal = 0.1;
grv = grv_normal;
is_ground_pound = false;
walksp = 4;
hsp = walksp;
countdownrate = 105;
countdown = countdownrate;
max_hp = 9;
hp = max_hp;

function ground_pound() {
	//vsp = 0;
	grv = grv_pound;
	is_ground_pound = true;
	vsp = vsp + grv_normal;
}
