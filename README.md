[← Все занятия](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/main#занятия)　 /　 ДЗ 6

# Первая нормальная форма

Перенос составных значений в первую нормальную форму (1НФ).

[Задание](Условие.docx)　·　[Стартовый SQL](hw06_start.sql)　·　[Решение](hw06.sql)

## Запуск

В PostgreSQL 18 через pgAdmin 4 создайте пустую базу и выполните скрипты в указанном порядке.


1. Выполнить `hw06_start.sql` один раз.
2. Выполнить `hw06.sql` один раз.

Перенос и проверки выполнены в pgAdmin, база `hw06_db`.
Получены 5 позиций. Для товара 201: 10 по 45.50 и 5 по 44.00.

- `hw06.sql` - решение для сдачи.
- `hw06_start.sql` - исходные таблицы и данные.
- `Условие.docx` - задание.
- `screenshots/` - результаты запуска.

![Все позиции](screenshots/01_all_positions.png)
![Товар 201](screenshots/02_product_201.png)

Обязательные запросы и короткие ответы есть.
Проектный шаг дан на примере учёта поступлений; для личного проекта его нужно уточнить.

---

[← Комплексная практика: DQL, агрегаты и DCL](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/practice_3)　·　[Соединения таблиц в PostgreSQL →](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_08)
