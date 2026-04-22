draw_set_colour(c_black);
draw_set_font(controls_text);
if (global.game_controls = 1)
{
	draw_text_transformed(285, 500, "Arrow Keys", 0.8, 1, 0);
}
if (global.game_controls = 2)
{
	draw_text_transformed(285, 500, "WASD", 1, 1.2, 0);
}
