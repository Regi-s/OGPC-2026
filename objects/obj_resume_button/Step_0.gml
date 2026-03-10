if paused = 0
{
	visible = false
}	
else
{
	visible = true
}

var cam = view_camera[0];

x = camera_get_view_x(cam) + (camera_get_view_width(cam) / 2) - 130;
y = 224