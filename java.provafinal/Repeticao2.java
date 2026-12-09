/*Analisador de Tempo de Espera em Fila de Atendimento
Elabore um programa em Java 25 (utilizando a estrutura simplificada, sem classes explícitas) para avaliar a qualidade do
atendimento de uma agência a partir do tempo que cada cliente esperou na fila. O programa deve funcionar da seguinte
forma:
• Estrutura de Repetição e Atribuição: O programa deve solicitar ao usuário o tempo de espera de cada cliente (em
minutos, número inteiro). Um cliente pode ter sido atendido sem espera (0 minutos). A leitura deve ser interrompida
imediatamente quando o usuário digitar um valor negativo (ex.: -1).
• Processamento: Durante a leitura, o programa deve acumular o tempo total de espera e contar quantos clientes
foram registrados.
• Estrutura Condicional: Ao encerrar a repetição, o programa deve calcular o tempo médio de espera (Tempo Total /
Clientes Registrados), exibi-lo com casas decimais e mostrar uma classificação conforme os critérios:
➢ Se a média for até 10 minutos (inclusive): "Atendimento Ágil"
➢ Se a média for maior que 10 e até 20 minutos (inclusive): "Atendimento Regular"
➢ Se a média for maior que 20 minutos: "Atendimento Lento: Reforçar a Equipe"
Nota: Garanta que o programa exiba uma mensagem de aviso caso o usuário digite um valor negativo logo para o primeiro
cliente, evitando divisão por zero. */
void main(){
    int soma=0, contador= 0;
    int tempo= Integer.parseInt(IO.readln("Informe o tempo de espera: "));
    while  (tempo>0){
        contador= contador+1;
        soma= soma+tempo;
        tempo= Integer.parseInt(IO.readln("Informe o tempo de espera: "));
    }
    if(tempo==0)
        IO.println("Tempo não válido. ");
    else {
        float media= (float) soma/contador;
        IO.println("Tempo médio: "+ media);
        IO.println("Pacientes atendidos: "+ contador);
        if (tempo <=10)
            IO.println("Atendimento ágil" );
        if ( tempo<=20)
        if ( tempo>10)
            IO.println("Atendimento regular");
if (tempo>=21)
    IO.println("Atendimento lento: reforçar a equipe");
    }
}