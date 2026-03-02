trans_inicio--;
if(estado == -1)
{
	if(global.itens > 0)
	{
		if(global.dia == 1)
		{
		var frases = ["Você deve apertar a espaço assim que o ponteiro estiver em cima de alguma cor para barganhar em cima do item, mas CUIDADO se cair vermelho o item é perdido! APERTE ESPAÇO PARA COMEÇAR",
		"Você deve apertar a espaço assim que o ponteiro estiver em cima de alguma cor para barganhar em cima do item, mas CUIDADO se cair vermelho o item é perdido! APERTE ESPAÇO PARA COMEÇAR"]
		}
		else
		{
			var frases = 
			[
	        "Susucabeludo humano! que quer dizer seja bem vindo! quando quiser começar a negociação basta apertar 'ESPAÇO'",
	        "Chupanocano humano! que quer dizer vamos negociar! quando quiser começar a negociação basta apertar 'ESPAÇO'",
		    ];
		}
	}
	else 
	{
	
		var frases = 
		[
        "Me parece que você não teve sorte hoje... Se não tem coisas para vender então saia daqui! aperte 'ESPAÇO' para continuar",
        "Humano está fazendo eu perder meu tempo, não trouxe nenhum item... Saia daqui! aperte 'ESPAÇO' para continuar",
	    ];
	
	}
    //fazer mais frazes
	//fazer a frase caso não tenha nenhum item
	 if (tempo_fala <= 0) fala_alien = choose(frases[0], frases[1]);
	 tempo_fala = 10;
	 
	if(keyboard_check_pressed(vk_space))
	{	
		audio_play_sound(snd_passar,0,0);
		estado = "trans";
		trans_inicio = 10;
	}
}

if(estado == "trans") 
{
	if(trans_inicio <= 0)
	{
		if(global.itens > 0)
		{
			estado = 1;
		}
		else estado = 3;
	}
}

if(estado == 0)//ESTADO DE ESCOLHER SE QUER VENDER OU ARRISCAS
{
	

	if(keyboard_check_pressed(vk_space))
	{
		audio_play_sound(snd_dinheiroganhou,0,0);
		//VENDE E NÃO ARRISCA
		estado = 2;
		resultado = mult_boa;
	}
	
	if(keyboard_check_pressed(vk_enter))
	{
		//ARRISCA
		audio_play_sound(snd_passar,0,0);
		//fazendo ele falar
		    var frases = 
		[
        "Ambicioso...",
        "Você gosta de arriscar né.",
        "Cuidado com a ganancia rapaz.",
        "Cuidado..."
	    ];
    
	    fala_alien = choose(frases[0], frases[1], frases[2], frases[3]);
	    tempo_fala = 90;
		resultado = -1;
		////////////////////////
		
		barra_ruim_max = irandom_range(min_barra + 120,max_barra);
		barra_ruim_min = barra_ruim_max - 120;

		//criar um valor que vai ser o principio do outro
		barra_medio_max = irandom_range(min_barra + 60,max_barra);
		barra_medio_min = barra_medio_max - 60;

		barra_boa_max = irandom_range(min_barra + 20,max_barra);
		barra_boa_min = barra_boa_max - 20;
		
		estado = 1;
	}
}

if(estado == 1) //ESTADO NORMAL DE VENDA
{
	timer_max-=.7;//diminuindo o interrese do alien
	if(timer_max < min_barra) 
	{
		valor = 0;
		estado = 2;
	}
	ponteiro += vel_ponteiro * dir_ponteiro
	if(ponteiro >= max_barra) dir_ponteiro = -dir_ponteiro;
	if(ponteiro < min_barra) dir_ponteiro = -dir_ponteiro;

	if(keyboard_check_pressed(vk_space))
	{
		if(ponteiro <= barra_boa_max && ponteiro >= barra_boa_min)//1.5
		{
			audio_play_sound(snd_dinheiroganhou,0,0);
			if(qnt_boa > 0)
			{
				valor *= mult_boa;
				estado = 0;
				qnt_boa--;
			}
			else
			{
				audio_play_sound(snd_dinheiroganhou,0,0);
				valor *= mult_boa;
				estado = 2;
				resultado = mult_boa;
			}
			
		}
	
		else if(ponteiro <= barra_medio_max && ponteiro >= barra_medio_min)//1.1
		{
			audio_play_sound(snd_dinheiroganhou,0,0);
			valor *= mult_medio;
			estado = 2;
			resultado = mult_medio;
		}
	
		else if(ponteiro <= barra_ruim_max && ponteiro >= barra_ruim_min)//.8
		{
			audio_play_sound(snd_dinheiroganhou,0,0);
			valor *= mult_ruim;
			estado = 2;
			resultado = mult_ruim;
			
		}
		else//PERDE O ITEM
		{
			audio_play_sound(snd_dinheiroperdeu,0,0);
			valor = 0;
			estado = 2;
			resultado = 0;
		}
	}
}

if (dinheiro_alpha > 0)
{
    dinheiro_y_offset -= 1;          // sobe
    dinheiro_alpha -= 0.03;          // vai sumindo
    
    if (dinheiro_alpha < 0)
    {
        dinheiro_alpha = 0;
        dinheiro_anim = 0;
    }
}

if(estado == 2) //REINICIANDO O SISTEMA DO JOGO
{
	if(qnt_boa < 2 && resultado != 0) resultado = mult_boa; // fazendo com que caso voce esteja na fase bonus ele não conte como um item ruim caso erre o perfeito
	obj_camera.shake = 5;
	if(global.itens > 1)
	{
		//animação dinheiro
		x_ponteiro = ponteiro;
		global.dinheiro += valor;
		dinheiro_anim = valor;
		dinheiro_alpha = 1;
		dinheiro_y_offset = 0;
		///
		timer_max = max_barra;
		valor = 20;
		global.itens--; //tirando quantidade de item
		vel_ponteiro = vel_ponteiro_default;//resetando a velocidade do ponteiro
		qnt_boa = qnt_boa_default; //resetando a quantidade de acertos perfeitos
		
	
		barra_ruim_max = irandom_range(min_barra + 120,max_barra);
		barra_ruim_min = barra_ruim_max - 120;

		//criar um valor que vai ser o principio do outro
		barra_medio_max = irandom_range(min_barra + 60,max_barra);
		barra_medio_min = barra_medio_max - 60;

		barra_boa_max = irandom_range(min_barra + 20,max_barra);
		barra_boa_min = barra_boa_max - 20;
		
		estado = 1;
	}
	else
	{
		
		//vai passar para o proximo dia mostrando o resultado na tela
		estado = 3;
		resultado = 0;
		//animação dinheiro
		x_ponteiro = ponteiro;
		global.dinheiro += valor;
		dinheiro_anim = valor;
		dinheiro_alpha = 1;
		dinheiro_y_offset = 0;
		///
		
	}

}

if(estado == 3) //ACABOU OS ITENS PARA VENDA
{
	
	if (resultado == 0)

	{
	    var frases = 
		[
	        "Parece que por hoje é só, te espero amanhã para novas negociações.",
	        "Parece que por hoje é só, Até logo...",
	        "Parece que por hoje é só, Obrigado pela preferencia.",
	        "Parece que por hoje é só, Tragame mais coisas amanhã.",
	        "Parece que por hoje é só, Foi um bom negócio."
	    ];
    
	    fala_alien = choose(frases[0], frases[1], frases[2], frases[3], frases[4]);
	    tempo_fala = 9999;
		resultado = -1;
	}
	if(keyboard_check_pressed(vk_space) && tempo_fala <= 0 && divida_paga == 0 && gameover == 0)
	{
		audio_play_sound(snd_passar,0,0);
	show_debug_message(estado);
			if(global.dia == 3 or global.dia == 6 or global.dia == 9) 
			{

					divida = global.dinheiro - global.divida;
					divida_paga = 1;
			}
			else room_goto(global.lista_salas[global.dia]); // VAI PARA PROXIMA FASE
	}
	if(keyboard_check_pressed(vk_space) && tempo_fala < 9990) tempo_fala = 0;
	
	//quando a divida for paga
	if(divida_paga == 1)
	{
		if(global.divida > 0) global.divida -= dinheiro_vel;
		if(global.divida < 0) global.divida = 0;
		if(global.dinheiro > divida) global.dinheiro -= dinheiro_vel;
		if(global.dinheiro < divida) global.dinheiro = divida;
		if(global.dinheiro == divida) 
		{
			if(keyboard_check_pressed(vk_space))
			{
				if(global.dinheiro < 0) gameover = 1;
				else room_goto(global.lista_salas[global.dia]);///VAI PARA A PROXIMA FASE
				
			}
			
 			if(gameover == 1) gameover_alpha += .02;
			
		}
	}
 }

//SISTEMA DE FALA DO ALIEN


if (resultado == 0)
{
    var frases = 
	[
        "Lixo.",
        "Inutil.",
        "Eu nao pago por isso.",
        "Que desperdicio...",
        "Proximo."
	];
    
    fala_alien = choose(frases[0], frases[1], frases[2], frases[3], frases[4]);
    tempo_fala = 90;
	resultado = -1;
}

if (resultado == 0.8)
{
    var frases = 
	[
        "Hmm... aceitavel.",
        "Tá... da pra usar.",
        "Não é grande coisa.",
        "Ja vi melhores.",
        "Pago pouco por isso."
    ];
    
    fala_alien = choose(frases[0], frases[1], frases[2], frases[3], frases[4]);
    tempo_fala = 90;
	resultado = -1;
}

if (resultado == 1.1)
{
    var frases = 
	[
        "Muito bom.",
        "Isso me interessa.",
        "Boa qualidade.",
        "Gostei disso.",
        "Tem algum valor."
    ];
    
    fala_alien = choose(frases[0], frases[1], frases[2], frases[3], frases[4]);
    tempo_fala = 90;
	resultado = -1;
}

if (resultado == 1.5)
{
    var frases = [
        "Magnifico!",
        "Isso eh raro!",
        "Que brilho interessante...",
        "Perfeito!",
        "Mamamia!"
    ];
    
    fala_alien = choose(frases[0], frases[1], frases[2], frases[3], frases[4]);
    tempo_fala = 90;
	resultado = -1;
}


if (tempo_fala > 0)
{
    tempo_fala--;
}

////////////////////////////////////////////////////////////
