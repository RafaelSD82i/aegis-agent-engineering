# Decisoes de seguranca

- Agente isolado em VM, rede de casa bloqueada, snapshots de retorno.
- Segredo nunca dentro da VM: uso diario pela API, fora da sandbox;
  reserva criptografada destravada so para a RAM, com senha digitada
  pelo dono.
- Permissao por agente e log de cada chamada de ferramenta.
- Execucao de comando exige confirmacao humana mostrando o comando.
- Publicacao exige aprovacao humana na fila.
