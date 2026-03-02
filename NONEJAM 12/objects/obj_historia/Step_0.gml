if (keyboard_check_pressed(vk_space))
{
	audio_play_sound(snd_passar,0,0);
    indice += 1;

    if (indice >= array_length(textos))
    {
        room_goto(Room1); // sua primeira fase
    }
}