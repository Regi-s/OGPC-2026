display_volume = volume*10;
if (global.game_controls = 1)
{
	display_controls = "Arrow Keys"
}
if (global.game_controls = 2)
{
	display_controls = "WASD"
}
draw_set_font(play);
draw_set_color(c_black);
draw_text(448, 276, display_volume/1);
draw_set_colour(c_black);
draw_set_font(controls_text);
draw_text(285, 500, display_controls)
