rotacao+=2;
imortal--;

image_blend = c_white;
if(perdeu == 0)
{
	tempo_fase--;
	if (!moving)
	{
	    var dx = 0;
	    var dy = 0;

	    if (keyboard_check_pressed(ord("D"))) dx = 1;
	    if (keyboard_check_pressed(ord("A")))  dx = -1;
	    if (keyboard_check_pressed(ord("S")))  dy = 1;
	    if (keyboard_check_pressed(ord("W")))    dy = -1;

	    if (dx != 0 or dy != 0)
	    {
			var new_x = x + dx * tile_size;
			var new_y = y + dy * tile_size;

			if (!place_meeting(new_x, new_y, obj_wall))
			{
			    target_x = new_x;
			    target_y = new_y;
			    moving = true;
			}
	    }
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

	if (place_meeting(x, y, obj_inimigo))
	{
	    if(imortal <= 0)
		{
			repeat(20)
			{
				instance_create_layer(x,y,"efeitos",obj_particulas);
			}
			obj_camera.shake = 5;
			image_blend = c_red;
			if(vida > 1)
			{
				audio_play_sound(snd_playerdano,0,0);
				if(global.itens >= 1) global.itens--;
				vida--;
			}
			else
			{
				global.itens = 0;
				perdeu = 1;
			}
			imortal = 60;
		}
	}
}
else
{
	
	alpha = lerp(alpha,1,.02);
	if(keyboard_check_pressed(vk_space)) room_goto(Room_alien);

}

show_debug_message(global.itens);