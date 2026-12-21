# Instalador da Sofia — VM limpa

Um comando cria a VM isolada da Sofia na sua máquina Linux:

```bash
bash instalar-sofia.sh
```

Requisitos: Linux com KVM, libvirt, virt-install e xorriso (para o modo sem clique). Com xorriso, o instalador gera um ISO automatico com apkovl: a VM boota, instala o Alpine com usuario sofia, pacotes e skills, e desliga sozinha. Ligue de novo para usar. Chave SSH opcional: SOFIA_SSH_KEY="ssh-ed25519 ..." bash instalar-sofia.sh

O que nasce: VM Alpine, 2 vCPU, 3 GB de RAM, 20 GB de disco, rede isolada sem acesso à rede da casa, partida automática no boot. Dentro da VM, `sofia/preparar-sofia.sh` instala ferramentas, pastas e as skills iniciais: segurança de rede, curadoria de produtos, esteira de conteúdo e diário de aprendizado.

Nenhuma chave, nenhum dado pessoal e nenhum relatório de ninguém vão junto. A sua Sofia nasce limpa, as chaves ficam fora da VM e nada publica sem a sua aprovação.
