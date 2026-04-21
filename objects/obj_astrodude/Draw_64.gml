if (global.lives) = 2 
{
	draw_sprite(SHearts,true ,30 ,30)
	draw_sprite(SHearts, true, 180, 30)
} 
else if (global.lives < 2)
{
	draw_sprite(SHearts, true, 30 ,30)
}