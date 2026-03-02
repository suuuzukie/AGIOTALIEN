draw_set_font(Fnt1);
draw_set_halign(1);
draw_set_valign(1);

draw_set_color(c_black);
draw_rectangle(min_barra-5,y+alt_b+5,max_barra+5,y-alt_b-5,0);

draw_set_color(c_red);
draw_rectangle(min_barra,y+alt_b,max_barra,y-alt_b,0);
draw_set_color(c_blue);
draw_rectangle(barra_ruim_min,y+alt_b,barra_ruim_max,y-alt_b,0);
draw_set_color(c_green);
draw_rectangle(barra_medio_min,y+alt_b,barra_medio_max,y-alt_b,0);
draw_set_color(c_yellow);
draw_rectangle(barra_boa_min,y+alt_b,barra_boa_max,y-alt_b,0);
draw_set_color(c_white);
draw_sprite(spr_ponteiro,image_index,ponteiro,y);
draw_rectangle(min_barra,y-alt_b*2,timer_max,y-alt_b*3,0);//barra de paciencia do alien

if (estado == 0)
{
	
    draw_set_alpha(0.8);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    
    draw_set_alpha(1);
    draw_set_color(c_white);

    draw_text(room_width/2, room_height/2 - 60, "VENDER AGORA?");
	draw_text(room_width/2, room_height/2 - 40, string (valor) + "$");
    draw_text(room_width/2, room_height/2 - 20, "'ESPACO' - VENDER");
    draw_text(room_width/2, room_height/2, "'ENTER' - ARRISCAR");
}

if (dinheiro_anim > 0)
{
    draw_set_alpha(dinheiro_alpha);
    draw_set_color(c_lime);
	
    draw_text(x_ponteiro, room_height/2 + dinheiro_y_offset, "+" + string(dinheiro_anim));
    
    draw_set_alpha(1);
}
if (dinheiro_anim == 0)
{
	draw_set_alpha(dinheiro_alpha/5);
	draw_set_color(c_red);
    draw_rectangle(0, 0, room_width, room_height, false);
	draw_set_alpha(1);
}

//FALA DO ALIEN

if (tempo_fala > 0)
{
	draw_set_halign(0);
	draw_set_valign(0);
    var margem = 40;
    
    draw_set_color(c_black);
    draw_set_alpha(0.8);
    draw_rectangle(margem, room_height - 120, room_width - margem, room_height - 40, false);
    
    draw_set_alpha(1);
    draw_set_color(c_white);
    
    draw_text_ext(margem + 20, room_height - 100, fala_alien, 20,room_width-margem-80);
	draw_set_halign(1);
	draw_set_valign(1);
}

if(estado == 3 && tempo_fala <= 0)
{
	//aparece as statisticas
	draw_set_alpha(0.85);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    
    draw_set_alpha(1);
    draw_set_color(c_white);
	
	draw_text(room_width/2, room_height/2 - 60, "DIA " + string(global.dia));
	draw_text(room_width/2, room_height/2 - 40, "DIVIDA ATUAL: " + string(global.divida));
	draw_text(room_width/2, room_height/2 - 20, "DINHEIRO TOTAL: $ " + string(global.dinheiro));
	if(global.dia == 1) draw_text(room_width/2, room_height/2, "ATENÇÃO ACADA 3 DIAS VOCÊ TERÁ QUE PAGAR O AGIOTA!");
if(global.dia == 3 or global.dia == 6 or global.dia == 9)
{
	if(divida_paga == 0) draw_text(room_width/2, room_height/1.5, "PRESSIONE ESPAÇO PARA CALCULAR O DINHEIRO");
	else if(global.dinheiro == divida) draw_text(room_width/2, room_height/1.5, "PRESSIONE ESPAÇO PARA CONTINUAR");
}
else draw_text(room_width/2, room_height/1.5, "PRESSIONE ESPAÇO PARA CONTINUAR");
}

if(gameover == 1)
{
	//aparece as statisticas
	draw_set_alpha(gameover_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_color(c_white);
	
	draw_text(room_width/2, room_height/2 - 60, "O AGIOTA TE CORTO DESSA VIDA KK VOCÊ SOBREVIVEU " + string(global.dia) + " DIAS");
	
    draw_set_alpha(1);


}

