# Windows 10 no GitHub Codespace (Linux)

> O GitHub Codespaces é oficialmente **Linux** — Windows/macOS não são suportados como SO do Codespace.
> Este projeto roda o **Windows 10 oficial como VM convidada (QEMU/Dockur) dentro do Codespace Linux**.

## Como usar
1. Abra o Codespace **Windows 10** (máquina 4 núcleos / 16 GB / 64 GB).
2. Na porta **8006** encaminhada, abra no navegador — é a tela do Windows (web/VNC).
3. O download da ISO oficial da Microsoft e a instalação começam automaticamente na primeira execução de `~/windows10/run-windows10.sh`.
4. RDP: porta 3389.

## Arquivos
- `.devcontainer/devcontainer.json` — Docker-in-Docker + portas 8006/3389/5900
- `scripts/setup.sh` — prepara `~/windows10/` no pós-criação

## Avisos
- Sem `/dev/kvm` no Codespace, roda em emulação (lento) e consome cota de horas.
- Pare o Codespace ao terminar para não gastar a cota gratuita.
