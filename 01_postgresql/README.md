# Всю рутину выполняет браузерный ИИ от google

<details>
<summary><b>Установка и проверка PostgreSQL</b></summary>
<img width="1868" height="700" alt="Снимок экрана от 2026-12-05 12-09-25" src="https://github.com/user-attachments/assets/a3742ac6-eab0-4c7e-a04c-e909075bb27f" />

- Установил сервер PostgreSQL (крутится в фоне как системная служба)
- Через `sudo ss -tlpn` вижу сервер баз данных 127.0.0.1:5432 и сервер нейросети 127.0.0.1:11434
- Поднял клиента `sudo -u postgres psql` проверил список баз `\l`
</details> 

<details>
<summary><b>Создал базу данных + таблицу</b></summary>
<img width="1792" height="1108" alt="Снимок экрана от 2026-12-05 13-12-55" src="https://github.com/user-attachments/assets/adf19626-e322-4bfd-9ba6-5575d22fc64a" />

- **Создал базу данных** tachograph_audit (аналогия создания директории) 
- **Перешёл в созданную базу** \c tachograph_audit (аналогия директорию)
- **Создал таблицу** CREATE TABLE can_logs (...) (аналогия структура на С++) 
- **Два индекса** CREATE INDEX (аналогия указатель, ссылка на Си) 
- **Проверка** \dt убедился что таблица создана физически и появилась в нутри базы

### Типы данных целые числа
В SQL нет беззнаковых целых чисел
- BYTEA - 8 разрядов int8_t 
- SMALLINT = 16 разрядов int16_t 
- INTEGER = 32 разряда int32_t 
- BIGINT = 64 разряда int64_t 

### Дробные числа
- REAL = float
- DOUBLE PRECISION = double 

### Строки 
- CHAR(n) - строка фиксированной длины (n) если короче добовляется пробелами
- VARCHAR(n) - строка переменой длины (n) c ограничением максимум сивлолов 
- TEXT - строка любой длины без искусственного литмита  

### Автоинкрементные счётчики 
- SMALLSERIAL = uint16_t
- SERIAL = uint32_t
- BIGSERIAL = uint64_t 

</details>
