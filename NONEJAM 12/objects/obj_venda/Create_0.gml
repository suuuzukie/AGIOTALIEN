randomize();
max_barra = room_width * 0.75;
min_barra = room_width * 0.25;
ponteiro = min_barra;
vel_ponteiro_default = 5;
vel_ponteiro = vel_ponteiro_default;
dir_ponteiro = 1;

mult_ruim = .8;
barra_ruim_max = irandom_range(min_barra + 120,max_barra);
barra_ruim_min = barra_ruim_max - 120;

//criar um valor que vai ser o principio do outro
mult_medio = 1.1;
barra_medio_max = irandom_range(min_barra + 60,max_barra);
barra_medio_min = barra_medio_max - 60;

mult_boa = 1.5;
barra_boa_max = irandom_range(min_barra + 20,max_barra);
barra_boa_min = barra_boa_max - 20;

alt_b = 5; //alturas das barras

qnt_boa_default = 2; //quantidades de tentativas apos acerta o mais foda
qnt_boa = qnt_boa_default;

estado = -1;

valor = 20;

timer_max = max_barra; // timer que o alien vai ter interesse no item

dinheiro_anim = 0;
dinheiro_alpha = 0;
dinheiro_y_offset = 0;
x_ponteiro = 0;

fala_alien = 0;
tempo_fala = 0;
resultado = -1;

trans_inicio = 10;

divida_paga = 0;
gameover = 0;
divida = 0;

gameover_alpha = 0;
dinheiro_vel = 4; /// tempo para calcular o resultado loja

global.lista_salas = [
    Room1,
    Room2,
    Room3,
    Room4,
    Room5,
    Room6,
    Room7,
    Room8,
    Room9,
	Room10
];