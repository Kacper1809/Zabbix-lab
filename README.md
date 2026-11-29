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

## Dzień 1.1: Elasticsearch i Kibana (analiza logów i dashboard)
- Uruchomienie stosu Elasticsearch + Kibana w Docker Compose.
- Analiza logów serwera WWW (Sample web logs) oraz filtrowanie incydentów HTTP w KQL.
- Stworzenie dashboardu w Kibana Lens wizualizującego rozkład kodów odpowiedzi HTTP w czasie.

### Dashboard w Kibana
![Kibana Dashboard](docs/img/kibana_1.png)
![Kibana Dashboard](docs/img/kibana_2.png)


## Dzień 2: Diagnostyka Linux i analiza incydentów w SQL
- Weryfikacja zasobów systemowych (uptime, free -m, df -h), procesów (ps aux) oraz portów sieciowych (netstat -tuln) na hoście `app-node-01`.
- Analiza historii zdarzeń, reguł alarmowych i metryk bezpośrednio w bazie PostgreSQL Zabbixa.

### Sql
![Komendy](docs/img/basic_commands.png)
![Zapytania sql](docs/img/sql_queries.png)

## Dzień 3: Wizualizacja metryk i zdarzeń w Grafanie
- Aktywacja wtyczki Zabbix w Grafanie i konfiguracja źródła danych przez API.
- Utworzenie dedykowanego dashboardu dla hosta app-node-01 (wykresy wydajności oraz historia zdarzeń PROBLEM / RESOLVED).

### Dashboard w Grafanie
![Grafana Dashboard](docs/img/grafana.png)
