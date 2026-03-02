draw_set_font(Fnt1);
draw_set_halign(1);
draw_set_valign(1);
draw_set_color(c_black);
draw_text(room_width/2, room_height/2, textos[indice]);
draw_set_color(c_white);
draw_text(room_width/2, room_height/2-2, textos[indice]);

draw_text(room_width/2, room_height/2+100, "aperte espaço");