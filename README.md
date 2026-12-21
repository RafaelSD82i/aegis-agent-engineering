# AEGIS Agent Engineering

Sistema de agentes de IA isolados, com permissões por agente, segredos fora do
alcance do agente e humano aprovando o que sai.

Construído por Rafael Silva (SD82iTech) com Lester, em 20 de dezembro de 2026.

## O desenho

- **Sofia**, agente de segurança holística, trabalha numa VM isolada
  (Alpine Linux), sem acesso à rede de casa nem às contas do dono.
- **API de ferramentas**: cada agente tem token próprio, permissão do que
  pode usar e toda chamada fica registrada em log.
- **Segredo fora da VM**: o modelo de linguagem é chamado pela API, fora da
  sandbox. A agente recebe só a resposta, nunca a chave.
- **Identidade e conhecimento**: a agente sabe quem é, onde está e quais
  arquivos tem, em vez de responder como modelo genérico.
- **Esteira de conteúdo**: lista de produtos entra, a agente cura os
  melhores com motivo e legenda, e tudo cai numa fila aguardando aprovação
  humana antes de publicar.
- **Painel único**: chat, fila de publicação, relatórios e execução
  confirmada na VM, num endereço só.

## Papéis

- Rafael decide e aprova.
- Lester constrói, coordena e confere.
- Sofia executa dentro da sandbox.

## Documentos

- `docs/arquitetura.md` — componentes e fluxo
- `docs/missoes.md` — primeiras missões da Sofia
- `docs/seguranca.md` — decisões de segurança

O método completo, passo a passo, faz parte do curso pago da SD82iTech.
Este repositório é a vitrine e o registro público do trabalho.
