# Arquitetura

```
Rafael --aprova--> Painel (chat, fila, relatorios)
                      |
Lester --coordena--> API de ferramentas (token, permissao, log)
                      |                    |
                      |              modelo de linguagem
                      |              (chave fora da VM)
                      v
                 VM isolada da Sofia
                 (projetos, scripts, relatorios)
```

Automacoes de trabalho rodam dentro da VM. A portaria, a chave e o painel
rodam fora. Conteudo gerado cai na fila e so publica com aprovacao humana.
