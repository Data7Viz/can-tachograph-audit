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

<details>
<summary><b>Чистим логи can шины</b></summary>

- Для практики нужна база данных. У меня есть логи CAN шины записаные в файл.
- Перед загрузкой данных на развёрнутый сервер файл чистим и записываем с расширением .csv

### Было 

```
(1782249168.274188)  can0  08FE6E0B   [8]  00 00 00 00 00 00 00 00

```
### Чистим 

```
awk '{
    gsub(/[()]/, "", $1);
    gsub(/[\[\]]/, "", $4);
    data="";
    for(i=5; i<=NF; i++) data=data $i;
    print $1 "," $3 "," $4 ",\\x" data
}' ваш_лог.log > clean_can.csv

```
### Стало 
 
```
1787079137.050406,0CF00400,8,\xF17D7D500000FFFF

```
</details>

<details>
<summary><b>Первый запрос к серверу базы данных</b></summary>

- Создал новую таблицу старую удалил. 
- Скаримил ИИ очищеную строку в формате csv 

- **ИИ сгенерировал таблицу структуру**   

```
CREATE TABLE can_logs (
    id BIGSERIAL PRIMARY KEY,
    frame_timestamp DOUBLE PRECISION NOT NULL,
    can_id VARCHAR(8) NOT NULL,
    dlc SMALLINT NOT NULL,
    payload BYTEA NOT NULL
);

```
- **Изменил имена полей, столбцы будущей таблицы**

```
CREATE TABLE can_logs (
    num_str BIGSERIAL PRIMARY KEY,
    time DOUBLE PRECISION NOT NULL,
    id VARCHAR(8) NOT NULL,
    dlc SMALLINT NOT NULL,
    data BYTEA NOT NULL
);

```
- **Загрузил данные**

```
\copy can_logs (time, id, dlc, data) FROM 'clean_log.csv' WITH (FORMAT csv);

```

- **Первый запрос**

```
SELECT * FROM can_logs LIMIT 5;

```

- SELECT - аналог принта, FROM - цикл for, can_logs - имя структуры, LIMIT - интерации

<img width="1186" height="875" alt="Снимок экрана от 2026-12-05 19-51-53" src="https://github.com/user-attachments/assets/4bc48a5f-2aad-4023-a944-e27582117bd7" />

В реальной практике аналитика я думаю основа это запросы. Хотя с другой стороны берёшь данные с удалённого сервера загружаешь на сервер локал хост и крути их как хочешь. В этом случае делай что хочешь серевер если и положишь то на 127 адресе. 

### Нужно практиковаться с запросами на сервер базы данных 

</details> 

<details>
<summary><b>Генерация SQL-запросов с помощью ИИ</b></summary>

### Моя рабочая среда
<img width="1889" height="1146" alt="Снимок экрана от 2026-12-06 11-09-54" src="https://github.com/user-attachments/assets/9c053e3c-c521-4bb0-85e1-853f0ef340ef" />

Чтобы не тратить время на ручное написание запросов и исключить синтаксические ошибки, используем связку **схема БЗ + ИИ**
### Собираем контекст для ИИ.
- Имя таблицы, имена полей, типы данных, примеры реальных строк.
- `\d can_logs` `SELECT * FROM can_logs LIMIT 5;`
- Делаем скриншот 
<img width="1281" height="568" alt="Снимок экрана от 2026-12-06 11-06-51" src="https://github.com/user-attachments/assets/f7b44ca1-7bab-438a-879e-5887f5ef5377" />

- Открываем ИИ вставляем фото пишем задачу (промпт) 
<img width="1153" height="1020" alt="Снимок экрана от 2026-12-06 11-18-32" src="https://github.com/user-attachments/assets/eeb476f8-76ed-4de0-8099-9ace20918420" />

- SQL-запрос вставляем в файл query.sql
- Отправляем запрос `\i query.sql` 
- Получаем ответ 
<img width="1103" height="601" alt="Снимок экрана от 2026-12-06 11-24-10" src="https://github.com/user-attachments/assets/9275653d-4d51-4f7b-9057-e76b58eebc4b" />

### Все вещательные сообщения тахографа
Есть нюанс. Чтобы вывести все вещательные сообщения тахографа необходимо двигануть разряды и наложить маску. Байт 1 должен быть >= 240 если < 240 это адресное сообщение. Не суть я думаю идея понятна. А идея формировать SQL-запросы используя ИИ.

</summary> 
 




































