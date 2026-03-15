// Ctrl + C -> go to bunny ball
if (keyboard_check(vk_control) && keyboard_check_pressed(ord("C"))) {
	room_goto(rm_bunny_ball);
}
// ctrl + I to go to ice cave
if (keyboard_check(vk_control) && keyboard_check_pressed(ord("I"))) {
	room_goto(rm_ice_cave);
}
// ctrl + R to restart
if (keyboard_check(vk_control) && keyboard_check_pressed(ord("R"))) {
	room_goto(rm_main_menu);
}
// ctrl + B -> skip to boss in bunny ball room
if (keyboard_check(vk_control) && keyboard_check_pressed(ord("B"))) {
	if (room == rm_bunny_ball) && instance_exists(obj_boss) && instance_exists(obj_astrodude) {
		obj_astrodude.x = obj_boss.x;		
		obj_astrodude.y = obj_boss.y - 100;		
	}
}
