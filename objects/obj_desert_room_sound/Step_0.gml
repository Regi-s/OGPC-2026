if (obj_astrodude.x < x) and (!audio_is_playing(snd_burning_sands))
{
	audio_play_sound(snd_burning_sands, 10, true)
}

if (obj_astrodude.x > x) and (!audio_is_playing(snd_Tropical_Jungle))
{
	audio_play_sound(snd_Tropical_Jungle, 10, true)
}