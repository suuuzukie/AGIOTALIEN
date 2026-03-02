draw_self();
if(perdeu == 1)
{
	draw_set_valign(1);
	draw_set_halign(1);
	draw_set_font(Fnt1);
	draw_set_alpha(alpha);
	draw_sprite_ext(spr_portal,1,room_width/2,room_height/2,image_xscale,image_yscale,rotacao,c_white,1);
	draw_set_color(c_white);
	draw_text(room_width/2,room_height/2 - 20,"VOCÊ FOI EXPULSO DA CASA!");
	draw_text(room_width/2,room_height/2 + 10,"PRESSIONE ESPAÇO PARA CONTINUAR");
	draw_set_alpha(1);
}
draw_set_valign(1);
draw_set_halign(1);
draw_text(room_width/2,20,tempo_fase/60);

if(room == Room1)
{
	draw_set_color(c_black);
	draw_text(room_width/2,room_height*.94,"CUIDADO COM A MÃE ELA ANDA NA VERTICAL");
	draw_set_color(c_white);
	draw_text(room_width/2,room_height*.94-2,"CUIDADO COM A MÃE ELA ANDA NA VERTICAL");
}
if(room == Room2)
{
	draw_set_color(c_black);
	draw_text(room_width/2,room_height*.94,"CUIDADO COM O PAI ELE ANDA NA HORIZONTAL");
	draw_set_color(c_white);
	draw_text(room_width/2,room_height*.94-2,"CUIDADO COM O PAI ELE ANDA NA HORIZONTAL");
}
if(room == Room3)
{
	draw_set_color(c_black);
	draw_text(room_width/2,room_height*.94,"CUIDADO COM O FILHO ELE ANDA EM CIRCULOS");
	draw_set_color(c_white);
	draw_text(room_width/2,room_height*.94-2,"CUIDADO COM O FILHO ELE ANDA EM CIRCULOS");
}
if(room == Room4)
{
	draw_set_color(c_black);
	draw_text(room_width/2,room_height*.94,"CUIDADO COM O CACHORRO ELE É IMPREVISIVEL");
	draw_set_color(c_white);
	draw_text(room_width/2,room_height*.94-2,"CUIDADO COM O CACHORRO ELE É IMPREVISIVEL");
	
}