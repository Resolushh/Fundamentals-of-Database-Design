![Основы проектирования баз данных](assets/cover.svg)

[О курсе](#о-курсе)　·　[Структура репозитория](#структура-репозитория)　·　[Занятия](#занятия)　·　[Дополнительные работы](#дополнительные-работы)　·　[Скачивание](#скачивание)

Учебный репозиторий по основам проектирования баз данных. Здесь собраны домашние задания, практические работы и материалы по моделированию данных и работе с SQL.

<table>
  <tr><td>Студент</td><td>Зотов Владислав Сергеевич</td></tr>
  <tr><td>Группа</td><td>РПО 9/25/3</td></tr>
  <tr><td>Дисциплина</td><td>Основы проектирования баз данных</td></tr>
  <tr><td>Курс и учебный год</td><td>2 курс · 2026–2027</td></tr>
</table>

## О курсе

Курс посвящён проектированию реляционных баз данных и работе с ними. В ходе занятий изучаются модели данных и связи между таблицами, нормализация, создание и изменение структуры базы данных, выборка и обработка данных с помощью SQL. На практических работах используются PostgreSQL, запросы с соединениями и агрегатными функциями, а также методы проверки качества данных.

## Структура репозитория

- **Практические работы (`practice_*`).** Задания, SQL-запросы и отчёты по работе с базами данных.
- **Занятия (`lesson_*`).** Домашние задания, решения и материалы по проектированию баз данных.
- **Дополнительные работы.** Отдельные задания и этапы учебных проектов, доступные по ссылкам в каталоге.

## Занятия

| № | Тема | Материалы |
| :-: | :--- | :--- |
| **1** | [Основы баз данных](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/practice_1) | [Практика](https://github.com/Resolushh/Fundamentals-of-Database-Design/blob/practice_1/solution/report.pdf) |
| **2** | [Взаимосвязи в моделях](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/practice_2) | [Практика](https://github.com/Resolushh/Fundamentals-of-Database-Design/blob/practice_2/solution/report.pdf) |
| **3** | [Комплексная практика: DQL, агрегаты и DCL](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/practice_3) | [Практика](https://github.com/Resolushh/Fundamentals-of-Database-Design/blob/practice_3/solution/practice.sql) |
| **6** | [Первая нормальная форма](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_06) | [ДЗ](https://github.com/Resolushh/Fundamentals-of-Database-Design/blob/lesson_06/hw06.sql) |
| **8** | [Соединения таблиц в PostgreSQL](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_08) | [ДЗ](https://github.com/Resolushh/Fundamentals-of-Database-Design/blob/lesson_08/solution/PostgreSQL_JOIN_Зотов_Владислав.zip) |
| **12–13** | [ALTER TABLE и CRUD](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_12_13) | [ДЗ](https://github.com/Resolushh/Fundamentals-of-Database-Design/blob/lesson_12_13/solution/answer.sql) |

## Дополнительные работы

- [Поиск и анализ ошибок в данных](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/practice_data_quality)
- [Первые шаги в PostgreSQL](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/practice_postgresql)
- [Этап 1. Сбор и анализ требований](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_design_stage_1)
- [Этап 2. Концептуальное проектирование](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_design_stage_2)
- [Итоговый проект. HR-система предприятия](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/project)
- [Нормализация и SQL Academy №109](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/lesson_sql_109)
- [Patch Notes 2027.0](https://github.com/Resolushh/Fundamentals-of-Database-Design/tree/homework_new_year)

## Скачивание

```bash
git clone https://github.com/Resolushh/Fundamentals-of-Database-Design.git
cd Fundamentals-of-Database-Design
git switch lesson_06
```

Для скачивания отдельной работы откройте нужную ветку и выберите **Code → Download ZIP**. Инструкция запуска и материалы находятся в README каждой работы.
