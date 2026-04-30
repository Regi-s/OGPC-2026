display_volume = volume * 10;
audio_master_gain(volume);
if (volume > 1)
{
	volume = 1;
}
if (volume < 0.1)
{
	volume = 0.1;
}
	