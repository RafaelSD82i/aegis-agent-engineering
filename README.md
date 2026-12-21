# AEGIS Agent Engineering

Sistema de agentes de IA isolados, com permissoes por agente, segredos fora do
alcance do agente e humano aprovando o que sai.

Construido por Rafael Silva (SD82iTech) com Lester, em 20 de dezembro de 2026.

## O desenho

- **Sofia**, agente de seguranca holistica, trabalha numa VM isolada
  (Alpine Linux), sem acesso a rede de casa nem as contas do dono.
- **API de ferramentas**: cada agente tem token proprio, permissao do que
  pode usar e toda chamada fica registrada em log.
- **Segredo fora da VM**: o modelo de linguagem e chamado pela API, fora da
  sandbox. A agente recebe so a resposta, nunca a chave.
- **Identidade e conhecimento**: a agente sabe quem e, onde esta e quais
  arquivos tem, em vez de responder como modelo generico.
- **Esteira de conteudo**: lista de produtos entra, a agente cura os
  melhores com motivo e legenda, e tudo cai numa fila aguardando aprovacao
  humana antes de publicar.
- **Painel unico**: chat, fila de publicacao, relatorios e execucao
  confirmada na VM, num endereco so.

## Papeis

- Rafael decide e aprova.
- Lester constroi, coordena e confere.
- Sofia executa dentro da sandbox.

## Documentos

- `docs/arquitetura.md` - componentes e fluxo
- `docs/missoes.md` - primeiras missoes da Sofia
- `docs/seguranca.md` - decisoes de seguranca

O metodo completo, passo a passo, faz parte do curso pago da SD82iTech.
Este repositorio e a vitrine e o registro publico do trabalho.
