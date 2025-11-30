# Структура проекта

## pg/ — кластер PostgreSQL (master + replica)

- User: postgres
- Password: postgres
- Основано на конфигурации курса:  
  https://github.com/mgcrp/hse_ftda_dwh_course_2025/tree/master/week02/sem/demo2_automated_replication

### Порты:
- 5432 — мастер  
- 5433 — реплика  

### Запуск:
./pg-init.sh

### Про добавление данных
При создании таблиц в соотвествии со схемой были использованы внешние ключи.  
Если значение отсутствует в родительской таблице — процесс завершится с ошибкой.

### Когортный анализ
- Представление (view): cohort_analysis_view 
- База данных: order_service_db


## pg_ha/ — отказоустойчивый кластер PostgreSQL (Patroni + etcd + HAProxy)

- User: postgres
- Password: postgres
- Основано на конфигурации курса:
  https://github.com/mgcrp/hse_ftda_dwh_course_2025/tree/master/week02/sem/demo3_ha_pg

### Порты:
- 5000 — мастер через HAProxy  
- 5001 — реплики через HAProxy  
- 5432 / 5433 / 5434 — PostgreSQL patroni-1 / patroni-2 / patroni-3  
- 7001 — веб-интерфейс HAProxy (статусы мастера и реплик, проксирование с 7000)

### Запуск:
./ha-init.sh

### Про добавление данных
При создании таблиц в соотвествии со схемой были использованы внешние ключи.  
Если значение отсутствует в родительской таблице — процесс завершится с ошибкой.

### Когортный анализ
- Представление (view): cohort_analysis_view 
- База данных: order_service_db