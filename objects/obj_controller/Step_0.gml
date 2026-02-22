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