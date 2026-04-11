if (room = rm_desert_jungle)
{
	checkroom = 1
}
if (room = rm_ice_cave)
{
	checkroom = 2
}
if (room = rm_bunny_ball)
{
	checkroom = 3
}
if (room = rm_desert_jungle) or (room = rm_ice_cave) or (room = rm_bunny_ball)
{
	visible = false;
}
if (room = rm_pause)
{
	visible = true;
}