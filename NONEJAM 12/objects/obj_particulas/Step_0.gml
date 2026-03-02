xx = lerp(xx,0,.1);
yy = lerp(yy,3,.1);

if(y > ys) 
{
	yy = 0;
	image_alpha-=.01
}

if(image_alpha <= 0) instance_destroy();