if (room = rm_desert_jungle) or (room = rm_ice_cave) or (room = rm_bunny_ball)
{
x = obj_astrodude.x;
y = obj_astrodude.y;
}
if (room = rm_desert_jungle)
{
	global.checkroom = 1;
}
if (room = rm_ice_cave)
{
	global.checkroom = 2;
}
if (room = rm_bunny_ball)
{
	global.checkroom = 3;
}