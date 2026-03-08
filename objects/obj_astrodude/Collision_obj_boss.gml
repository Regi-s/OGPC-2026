var pd = point_direction(x, y,other.x,other.y)

if(pd > 180 and pd < 360 and vsp > 0){
	vsp -= 30
	
	with(other){
		hp -= 1;
		
		if (hp <= 6) {
			gp_enable_if_low_hp();
		}
	}
} //else {
//	instance_change(obj_player_dead, true)