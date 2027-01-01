#!/usr/bin/env bash
set -euo pipefail
# Baixa e roda Windows 10 oficial dentro do Codespace Linux via QEMU/Docker (Dockur).
# O Codespace em si continua Linux (limite oficial do GitHub); o Windows roda como VM convidada.
mkdir -p "$HOME/windows10" "$HOME/logs"
cd "$HOME/windows10"

echo "=== Ambiente ==="
uname -a; nproc; free -h; df -h "$HOME" || true
ls -l /dev/kvm 2>/dev/null && echo "KVM: disponível (rápido)" || echo "KVM: não disponível (emulação TCG, lento)"
docker --version 2>/dev/null || echo "Docker não encontrado ainda (feature docker-in-docker)"

cat > "$HOME/windows10/run-windows10.sh" <<'EOS'
#!/usr/bin/env bash
set -euo pipefail
cd "$HOME/windows10"
mkdir -p storage
# Dockur baixa a ISO oficial do Windows 10 da Microsoft e instala via QEMU.
# Web/VNC: porta 8006 | RDP: 3389
docker rm -f windows10 2>/dev/null || true
ARGS=(--name windows10 --restart unless-stopped -it)
if [ -e /dev/kvm ]; then ARGS+=(--device /dev/kvm --device /dev/net/tun --cap-add NET_ADMIN); fi
docker run "${ARGS[@]}" \
  -e VERSION=10 \
  -e RAM_SIZE=8G \
  -e CPU_CORES=4 \
  -e DISK_SIZE=64G \
  -p 8006:8006 -p 3389:3389/tcp -p 3389:3389/udp -p 3390:3389/tcp \
  -v "$HOME/windows10/storage:/storage" \
  --stop-timeout 120 \
  dockurr/windows:latest
EOS
chmod +x "$HOME/windows10/run-windows10.sh"

cat > "$HOME/windows10/baixar-windows10.sh" <<'EOS'
#!/usr/bin/env bash
# Apenas baixa/usa a ISO oficial via Dockur (inicia o container).
exec bash "$HOME/windows10/run-windows10.sh"
EOS
chmod +x "$HOME/windows10/baixar-windows10.sh"
echo "Scripts prontos em ~/windows10/ . Para iniciar o download+instalação: ~/windows10/run-windows10.sh"
