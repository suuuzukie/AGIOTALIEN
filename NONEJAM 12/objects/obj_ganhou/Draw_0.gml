	draw_set_valign(1);
	draw_set_halign(1);
	draw_set_font(Fnt1);
	draw_text(room_width/2,room_height/2 - 40,"PARABÉNS VOCÊ PAGOU O AGIOTA!");
	draw_text(room_width/2,room_height/2 - 20,"E AINDA SOBROU: $" + string(global.dinheiro));
	draw_text(room_width/2,room_height/2 + 20,"JOGO E O RESTO TODO FEITO POR: SUZUKIE");
	draw_text(room_width/2,room_height/2 + 20,"aperte 'espaço' para voltar para o menu");
	draw_set_alpha(1);