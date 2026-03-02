switch(image_index) 
{
	
	case 0:
		pai();
	break;
	
	case 1:
		mae();
	break;
	
	case 2:
		filho();
	break;
	
	case 3:
		cachorro();
	break;
	
}

if (moving)
{
    x = lerp(x, target_x, 0.4);
    y = lerp(y, target_y, 0.4);

    if (point_distance(x, y, target_x, target_y) < 1)
    {
        x = target_x;
        y = target_y;
        moving = false;
    }
}