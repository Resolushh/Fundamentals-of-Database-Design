[← Все занятия](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/main#занятия)　 /　 Практика 3

# Комплексная практика: DQL, агрегаты и DCL

Выборки, агрегация и управление правами доступа.

[Задание](task/assignment.pdf)　·　[Исходный SQL](task/source.sql)　·　[Решение](solution/practice.sql)　·　[Отчёт](solution/evidence.md)

## Запуск

В пустой базе PostgreSQL 18 под администратором выполните `task/source.sql`, затем `solution/practice.sql`. Проверки отказа в UPDATE выполняйте отдельными транзакциями по комментариям скрипта.


[Задание](task/assignment.pdf) | [Исходный SQL](task/source.sql) | [Решение](solution/practice.sql)

## 1. Выборки

### 1.1

В заданный диапазон попали мышь за 1 500 ₽ и клавиатура за 3 000 ₽.

![1.1. Результат в pgAdmin](solution/screenshots/1-1.png)

### 1.2

По имени и городу подошли Ирина, Павел, Ольга и Мария.

![1.2. Результат в pgAdmin](solution/screenshots/1-2.png)

### 1.3

У Павла и Антона нет электронной почты. В результате у обоих стоит «Не указан».

![1.3. Результат в pgAdmin](solution/screenshots/1-3.png)

### 1.4

Ноутбук и монитор попали в дорогую группу. Клавиатура в средней группе, мышь и кабель в бюджетной.

![1.4. Результат в pgAdmin](solution/screenshots/1-4.png)

### 1.5

На второй странице каталога сначала идёт клавиатура, затем мышь.

![1.5. Результат в pgAdmin](solution/screenshots/1-5.png)


## 2. Заказы и продажи

### 2.1

Всего 6 заказов от 4 клиентов. Первый заказ от 1 декабря, последний от 6 декабря 2026 года.

![2.1. Результат в pgAdmin](solution/screenshots/2-1.png)

### 2.2

Выручка по заказам: 50 800 ₽ (№ 1001), 2 900 ₽ (№ 1002), 16 000 ₽ (№ 1003) и 6 700 ₽ (№ 1006).

![2.2. Результат в pgAdmin](solution/screenshots/2-2.png)

### 2.3

У Ирины и Павла по два оплаченных заказа.

![2.3. Результат в pgAdmin](solution/screenshots/2-3.png)

### 2.4

Продано 6 мышей, 2 клавиатуры, 1 ноутбук и 1 монитор. У кабеля в отчёте нули.

![2.4. Результат в pgAdmin](solution/screenshots/2-4.png)


Всего продано 10 единиц товара. Выручка по товарам и по заказам совпала и составила 76 400 ₽.

## 3. Права доступа

В задании 3.1 аналитик и менеджер получили доступ к схеме и право читать четыре таблицы. Менеджер также получил INSERT и UPDATE для заказов и их позиций. Права PUBLIC на схему и таблицы отозваны.

![Выдача прав в pgAdmin](solution/screenshots/3-1.png)

В задании 3.2 аналитик смог прочитать шесть заказов. Для повторной проверки менеджер получил UPDATE внутри транзакции. Запрос вернул заказ № 1001 со статусом paid.

![UPDATE менеджера в pgAdmin](solution/screenshots/3-2-manager-update.png)

Аналитик не смог обновить заказ, а менеджер не смог обновить товар. В обоих случаях получен код 42501.

![Отказ аналитику в pgAdmin](solution/screenshots/3-2-analyst-denied.png)

![Отказ менеджеру в pgAdmin](solution/screenshots/3-2-manager-denied.png)

В задании 3.3 у менеджера отозван UPDATE на заказы. SELECT и INSERT остались.

![Права до отзыва](solution/screenshots/3-2-before.png)

![Права после отзыва](solution/screenshots/3-3-after.png)

| Роль и таблица | SELECT | INSERT | UPDATE | DELETE |
| --- | --- | --- | --- | --- |
| Аналитик / orders | да | нет | нет | нет |
| Менеджер / orders до отзыва | да | да | да | нет |
| Менеджер / products | да | нет | нет | нет |
| Менеджер / orders после отзыва | да | да | нет | нет |

---

[← Взаимосвязи в моделях](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/practice_2)　·　[Первая нормальная форма →](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_06)
