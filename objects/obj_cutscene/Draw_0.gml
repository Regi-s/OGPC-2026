draw_set_colour(c_white);
if (global.panel = 1)
//x scale is 0.595, y scale is 0.645
{
	draw_sprite_ext(spr_cutscene1, 1, 0, 0, 0.595, 0.645, 0, c_white, 1)
}
if (global.panel = 2)
{
	draw_sprite_ext(spr_cutscene2, 1, 0, 0, 0.595, 0.645, 0, c_white, 1)
}
if (global.panel = 3)
{
	draw_sprite_ext(spr_cutscene3, 1, 0, 0, 0.595, 0.645, 0, c_white, 1)
}
if (global.panel = 4)
{
	draw_sprite_ext(spr_cutscene4, 1, 0, 0, 0.595, 0.645, 0, c_white, 1)
}
if (global.panel > 4)
{
	room_goto(rm_desert_jungle)
}