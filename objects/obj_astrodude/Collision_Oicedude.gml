var pd = point_direction(x, y,other.x,other.y)

if(pd > 180 and pd < 360 and vsp > 0){
	vsp -= 20
	with(other){
		instance_destroy()
	}
} else {
	instance_position(x, y, Ocheckpiont)
}