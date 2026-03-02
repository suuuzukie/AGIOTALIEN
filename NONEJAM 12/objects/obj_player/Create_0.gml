tile_size = 32;

moving = false;
target_x = x;
target_y = y;
vida = 3;
imortal = 0;
itens = 0;

perdeu = 0;
alpha = 0;

global.dia++;

if(global.dia <= 3) global.divida = 100;
else if(global.dia <= 6) global.divida = 300;
else if(global.dia <= 9) global.divida = 700;

tempo_fase = 3600;

global.itens = 0;

rotacao = 0;