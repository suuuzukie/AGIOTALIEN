if(room != Room_alien)
{
	draw_set_font(Fnt1);
	draw_set_valign(1);
	draw_set_halign(1);
	//aparece as statisticas
	draw_set_alpha(alpha_trans);
    draw_set_color(c_black);
   draw_sprite_ext(spr_portal,1,room_width/2,room_height/2,image_xscale,image_yscale,rotacao,c_white,alpha_trans);
    
    draw_set_color(c_white);
	draw_set_color(c_black);
	draw_text(room_width/2, room_height/2 - 18, "DIA " + string(global.dia));
	draw_set_color(c_white);
	draw_text(room_width/2, room_height/2 - 20, "DIA " + string(global.dia));
	 draw_set_color(c_black);
	draw_text(room_width/2, room_height/2 + 10, "PEGUE OS ITENS E SAIA PELA PORTA, RAPIDO!");
	 draw_set_color(c_white);
	draw_text(room_width/2, room_height/2-2 + 10, "PEGUE OS ITENS E SAIA PELA PORTA, RAPIDO!");
	
	draw_set_alpha(1);
	draw_set_valign(0);
	draw_set_halign(0);
}

if(room == Room_alien)
{
	draw_set_font(Fnt1);
	draw_set_valign(1);
	draw_set_halign(1);
	//aparece as statisticas
	draw_set_alpha(alpha_trans);
    draw_set_color(c_black);
    draw_sprite_ext(spr_portal,1,room_width/2,room_height/2,image_xscale,image_yscale,rotacao,c_white,alpha_trans);
    
    draw_set_color(c_white);
	
	draw_set_color(c_black);
	draw_text(room_width/2, room_height/2 - 18, "DIA " + string(global.dia));
	draw_set_color(c_white);
	draw_text(room_width/2, room_height/2 - 20, "DIA " + string(global.dia));
	 draw_set_color(c_black);
	draw_text(room_width/2, room_height/2 + 10, "LOJA DO ALIEN");
	 draw_set_color(c_white);
	draw_text(room_width/2, room_height/2 + 8, "LOJA DO ALIEN");
	draw_set_alpha(1);
	draw_set_valign(0);
	draw_set_halign(0);
}