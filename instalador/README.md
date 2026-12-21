# Instalador da Sofia — VM limpa

Um comando cria a VM isolada da Sofia na sua máquina Linux:

```bash
bash instalar-sofia.sh
```

Requisitos: Linux com KVM, libvirt e virt-install.

O que nasce: VM Alpine, 2 vCPU, 3 GB de RAM, 20 GB de disco, rede isolada sem acesso à rede da casa, partida automática no boot. Dentro da VM, `sofia/preparar-sofia.sh` instala ferramentas, pastas e as skills iniciais: segurança de rede, curadoria de produtos, esteira de conteúdo e diário de aprendizado.

Nenhuma chave, nenhum dado pessoal e nenhum relatório de ninguém vão junto. A sua Sofia nasce limpa, as chaves ficam fora da VM e nada publica sem a sua aprovação.
