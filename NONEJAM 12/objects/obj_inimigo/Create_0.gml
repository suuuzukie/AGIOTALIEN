tile_size = 32;

moving = false;
target_x = x;
target_y = y;
direcao = 0;
timer = 30;
delay = 30;

if(image_index == 3) direcao = irandom_range(0,3);

dx = 0;
dy = 0;

new_x = 0;
new_y = 0;

estado = image_index;

filho = function() //anda em circulos
{
	if (!moving)
	{
	    dx = 0;
	    dy = 0;
		timer--;
		if(direcao == 0 && timer <= 0)
		{
			dx = 1;
			timer = delay;
			direcao = 1;
		}
	
		if(direcao == 1 && timer <= 0)
		{
			dy = -1;
			timer = delay;
			direcao = 2;
		}
	
		if(direcao == 2 && timer <= 0)
		{
			dx = -1;
			timer = delay;
			direcao = 3;
		}
		if(direcao == 3 && timer <= 0)
		{
			dy = 1;
			timer = delay;
			direcao = 0;
		}

	    if (dx != 0 or dy != 0)
	    {
			new_x = x + dx * tile_size;
			new_y = y + dy * tile_size;

			if (!place_meeting(new_x, new_y, obj_wall))
			{
			    target_x = new_x;
			    target_y = new_y;
			    moving = true;
			}
			else 
			{
				direcao++;
				if(direcao > 3) direcao = 0;
			}
	    }
	}

}

pai = function() // vai de um lado para o outro
{
	if (!moving)
	{
	    dx = 0;
	    dy = 0;
		timer--;
		if(direcao == 0 && timer <= 0)
		{
			image_xscale = 1;
			dx = 1;
			timer = delay;
		}
	
		if(direcao == 1 && timer <= 0)
		{
			image_xscale = -1;
			dx = -1;
			timer = delay;
		}

	    if (dx != 0 or dy != 0)
	    {
			new_x = x + dx * tile_size;
			new_y = y + dy * tile_size;

			if (!place_meeting(new_x, new_y, obj_wall))
			{
			    target_x = new_x;
			    target_y = new_y;
			    moving = true;
			}
			else 
			{
			
				direcao = !direcao;
			
			}
	    }
	}

}

mae = function() //vai de cima para baixo
{
	if (!moving)
	{
	    dx = 0;
	    dy = 0;
		timer--;
		if(direcao == 0 && timer <= 0)
		{
			dy = 1;
			timer = delay;
		}
	
		if(direcao == 1 && timer <= 0)
		{
			dy = -1;
			timer = delay;
		}

	    if (dx != 0 or dy != 0)
	    {
			new_x = x + dx * tile_size;
			new_y = y + dy * tile_size;

			if (!place_meeting(new_x, new_y, obj_wall))
			{
			    target_x = new_x;
			    target_y = new_y;
			    moving = true;
			}
			else 
			{
			
				direcao = !direcao;
			
			}
	    }
	}

}

cachorro = function() //movimentos imprevisiveis
{
	if (!moving)
	{
	    dx = 0;
	    dy = 0;
		timer--;
		
		if(direcao == 0 && timer <= 0)
		{
			dx = 1;
			timer = delay;
		}
	
		if(direcao == 1 && timer <= 0)
		{
			dy = -1;
			timer = delay;
		}
	
		if(direcao == 2 && timer <= 0)
		{
			dx = -1;
			timer = delay;
		}
		if(direcao == 3 && timer <= 0)
		{
			dy = 1;
			timer = delay;
		}

	    if (dx != 0 or dy != 0)
	    {
			new_x = x + dx * tile_size;
			new_y = y + dy * tile_size;

			if (!place_meeting(new_x, new_y, obj_wall))
			{
			    target_x = new_x;
			    target_y = new_y;
			    moving = true;
			}
			else 
			{
			
				direcao = irandom_range(0,3);
			
			}
	    }
	}

}