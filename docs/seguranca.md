# Decisões de segurança

- Agente isolado em VM, rede de casa bloqueada, snapshots de retorno.
- Segredo nunca dentro da VM: uso diário pela API, fora da sandbox;
  reserva criptografada destravada só para a RAM, com senha digitada
  pelo dono.
- Permissão por agente e log de cada chamada de ferramenta.
- Execução de comando exige confirmação humana mostrando o comando.
- Publicação exige aprovação humana na fila.
