# Redragon M914-RGB Battery Monitor (Linux)

Utilitário de linha de comando (`m914-battery`) e indicador de bandeja GTK3 (`m914-tray`) para monitorar a carga e o status de carregamento do mouse sem fio **Redragon M914-RGB** (`25a7:fa7c`) no Linux Mint, Ubuntu e Debian.

## Recursos

- Leitura direta via `hidraw` sem necessidade de `sudo` (regra `udev` com `TAG+="uaccess"`).
- Ícone na bandeja do sistema com atualização automática a cada 60 segundos.
- Indicação visual quando o cabo USB está conectado (carregando).
- Notificação nativa no desktop quando a bateria atinge 20% ou menos.
- Início automático na sessão gráfica (`/etc/xdg/autostart`).

## Instalação (pacote `.deb`)

Baixe o arquivo `redragon-m914-battery_1.0.0_all.deb` na aba [Releases](https://github.com/fabianoseverino-prog/redragon-m914-battery/releases) e instale com:

```bash
sudo apt install ./redragon-m914-battery_1.0.0_all.deb
```

## Uso

- **Terminal:** execute `m914-battery` para consultar o percentual e o estado atual.
- **Bandeja do sistema:** o ícone inicia automaticamente no próximo login (ou executando `m914-tray &`).

## Compilar o `.deb` a partir do código-fonte

```bash
./build-deb.sh
```

## Créditos e Licença

Desenvolvido por **Fabiano Severino** (<fabianoseverino@gmail.com>).
Distribuído sob a licença **MIT** — consulte o arquivo [LICENSE](LICENSE) para mais detalhes.
