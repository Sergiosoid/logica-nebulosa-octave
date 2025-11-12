comida = input("Avaliação da comida (0 a 10): ")
servico = input("Avaliação do serviço (0 a 10): ")

comida_ruim = triang(comida,0,0,5);
comida_boa = triang(comida,0,5,10);
comida_otima = triang(comida,5,10,10);


servico_ruim = triang(servico,0,0,5);
servico_bom = triang(servico,0,5,10);
servico_otimo = triang(servico,5,10,10);

fprintf("[COMIDA] otima : %.2f - boa: %.2f - ruim: %.2f", comida_otima, comida_boa, comida_ruim);
fprintf("[SERVIÇO] otimo : %.2f - bom: %.2f - ruim: %.2f", servico_otimo, servico_bom, servico_ruim);

regra_pequena = max(comida_ruim, servico_ruim);
regra_media = max(comida_boa, servico_bom);
regra_grande = max(comida_otima, servico_otimo);

numerador = (regra_pequena * 5) + (regra_media * 10) + (regra_grande * 15);
denominador = regra_pequena + regra_media + regra_grande;

if (denominador == 0)
  gorjeta_final = 0;
else
  gorjeta_final = numerador / denominador;
endif

fprintf('\n[Gorjeta nebulosa] Gorjeta recomendada: %.2f%%\n', gorjeta_final);
