# Arquitetura

```
Rafael --aprova--> Painel (chat, fila, relatórios)
                      |
Lester --coordena--> API de ferramentas (token, permissão, log)
                      |                    |
                      |              modelo de linguagem
                      |              (chave fora da VM)
                      v
                 VM isolada da Sofia
                 (projetos, scripts, relatórios)
```

Automações de trabalho rodam dentro da VM. A portaria, a chave e o painel
rodam fora. Conteúdo gerado cai na fila e só publica com aprovação humana.
