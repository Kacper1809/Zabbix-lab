# Zabbix Lab

Środowisko testowe zabbix
## Dzień 1: Zabbix w Dockerze
- Uruchomienie wielokontenerowego środowiska (`zabbix-server`, `zabbix-web`, `postgres`, `zabbix-agent2`) za pomocą Docker Compose.
- Podpięcie monitorowanego hosta `app-node-01` po nazwie DNS w sieci wewnętrznej Dockera.
- Konfiguracja szablonu `Linux by Zabbix agent`, własnego triggera dla pamięci RAM oraz dashboardu operacyjnego.
- Przeprowadzenie testu wyzwolenia i automatycznego wygaszenia alertu (auto-resolve).

## Zrzuty ekranu

### Dashboard operacyjny (CPU i RAM)
![Dashboard Zabbix](docs/img/dashboard.png)

### Status agenta
![Problem Zabbix](docs/img/Problem.png)
![Problem Zabbix](docs/img/resolved.png)
