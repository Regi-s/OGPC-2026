var pd = point_direction(x, y,other.x,other.y)

if(pd > 180 and pd < 360 and vsp > 0){
	vsp -= 30
	with(other){
		hp -= 1;
		if(hp == 6){
			ground_pound();
			hp = 7;
			//instance_destroy()
		}
	}
} //else {
//	instance_change(obj_player_dead, true)