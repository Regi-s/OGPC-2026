audio_master_gain(volume);
if (volume > 1)
{
	volume = 1;
}
if (volume < 0.1)
{
	volume = 0.1;
}
if (global.game_controls > 2)
{
	global.game_controls = 2;
}
if (global.game_controls < 1)
{
	global.game_controls = 1
}
if (keyboard_check_pressed(ord("X")))
{
	if (global.game_controls = 1)
	{
		global.game_controls = 2
	}
	if (global.game_controls = 2)
	{
		global.game_controls = 1
	}
}
	