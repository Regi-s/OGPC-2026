draw_set_font(play);
draw_set_color(c_black);
draw_text_transformed(350, 270, volume * 10, 1, 1, 0);
if (global.game_controls = 1)
{
draw_text(360, 520, "Arrow Keys")
}
else
{
	draw_text(360, 520, "WASD")
}