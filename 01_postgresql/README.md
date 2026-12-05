# Всю рутину выполняет браузерный ИИ от google

<details>
<summary><b>Установка и проверка PostgreSQL</b></summary>
<img width="1868" height="700" alt="Снимок экрана от 2026-12-05 12-09-25" src="https://github.com/user-attachments/assets/a3742ac6-eab0-4c7e-a04c-e909075bb27f" />

- Установил сервер PostgreSQL (крутится в фоне как системная служба)
- Через `sudo ss -tlpn` вижу сервер баз данных 127.0.0.1:5432 и сервер нейросети 127.0.0.1:11434
- Поднял клиента `sudo -u postgres psql` проверил список баз `\l`
</details> 

