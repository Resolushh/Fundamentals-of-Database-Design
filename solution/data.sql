BEGIN;
SET LOCAL search_path TO hr_practice;

INSERT INTO departments (name, parent_id) VALUES
    ('Дирекция', NULL),
    ('Кадры', 1),
    ('Бухгалтерия', 1),
    ('ИТ-отдел', 1),
    ('Разработка', 4),
    ('Отдел продаж', 1);

INSERT INTO positions (name, level) VALUES
    ('Директор', 5),
    ('Руководитель отдела', 4),
    ('HR-менеджер', 3),
    ('Бухгалтер', 3),
    ('Разработчик', 3),
    ('Тестировщик', 2);

INSERT INTO employees
    (personnel_number, last_name, first_name, email, hire_date,
     department_id, position_id, manager_id)
VALUES
    ('E001', 'Волков', 'Александр', 'volkov@example.test', '2022-01-10', 1, 1, NULL),
    ('E002', 'Соколова', 'Мария', 'sokolova@example.test', '2022-03-15', 2, 3, 1),
    ('E003', 'Морозова', 'Ольга', 'morozova@example.test', '2023-02-01', 3, 4, 1),
    ('E004', 'Лебедев', 'Илья', 'lebedev@example.test', '2023-04-03', 4, 2, 1),
    ('E005', 'Кузнецова', 'Анна', 'kuznetsova@example.test', '2024-01-15', 5, 5, 4),
    ('E006', 'Попов', 'Максим', 'popov@example.test', '2024-05-20', 5, 5, 4),
    ('E007', 'Орлова', 'Дарья', 'orlova@example.test', '2025-02-10', 5, 6, 4);

INSERT INTO employees
    (personnel_number, last_name, first_name, email, hire_date,
     dismissal_date, status, department_id, position_id, manager_id)
VALUES
    ('E008', 'Новиков', 'Артём', 'novikov@example.test', '2023-07-01',
     '2025-10-31', 'dismissed', 4, 5, 4);

INSERT INTO accounts (employee_id, login, active) VALUES
    (1, 'volkov', true),
    (2, 'sokolova', true),
    (4, 'lebedev', true),
    (5, 'kuznetsova', true),
    (6, 'popov', true),
    (8, 'novikov', false);

INSERT INTO roles (name, description) VALUES
    ('employee', 'Сотрудник'),
    ('manager', 'Руководитель'),
    ('hr', 'HR-менеджер'),
    ('interviewer', 'Интервьюер'),
    ('admin', 'Администратор');

INSERT INTO account_roles (account_id, role_id) VALUES
    (1, 1), (1, 2), (1, 5),
    (2, 1), (2, 3),
    (3, 1), (3, 2),
    (4, 1), (4, 4),
    (5, 1),
    (6, 1);

INSERT INTO vacations
    (employee_id, start_date, end_date, type, status, approved_by_id, decision_at)
VALUES
    (5, CURRENT_DATE - 2, CURRENT_DATE + 3, 'annual', 'approved', 4, CURRENT_DATE - 7),
    (6, CURRENT_DATE - 20, CURRENT_DATE - 14, 'annual', 'approved', 4, CURRENT_DATE - 30),
    (7, CURRENT_DATE + 10, CURRENT_DATE + 15, 'annual', 'submitted', NULL, NULL),
    (2, CURRENT_DATE + 20, CURRENT_DATE + 22, 'unpaid', 'draft', NULL, NULL),
    (3, CURRENT_DATE + 5, CURRENT_DATE + 8, 'unpaid', 'rejected', 1, CURRENT_DATE - 1),
    (6, CURRENT_DATE + 30, CURRENT_DATE + 36, 'annual', 'cancelled', NULL, NULL);

INSERT INTO sick_leaves
    (employee_id, start_date, end_date, confirmation_number, status)
VALUES
    (3, CURRENT_DATE - 1, CURRENT_DATE + 1, 'SL-001', 'confirmed'),
    (7, CURRENT_DATE - 8, CURRENT_DATE - 5, NULL, 'registered'),
    (2, CURRENT_DATE - 4, CURRENT_DATE - 2, NULL, 'cancelled');

INSERT INTO resumes (file_path, status, uploaded_at, hr_comment) VALUES
    ('resumes/ivanova.pdf', 'reviewing', CURRENT_DATE - 8, 'Назначена встреча'),
    ('resumes/petrov.pdf', 'accepted', CURRENT_DATE - 12, 'Подходит на должность'),
    ('resumes/smirnova.pdf', 'new', CURRENT_DATE, NULL),
    ('resumes/orlov.pdf', 'rejected', CURRENT_DATE - 6, 'Не подходит по опыту');

INSERT INTO interviews
    (resume_id, interviewer_id, scheduled_at, format, status, assessment, comment)
VALUES
    (1, 5, CURRENT_DATE + 2 + TIME '11:00', 'remote', 'scheduled', NULL, NULL),
    (2, 5, CURRENT_DATE - 3 + TIME '14:00', 'onsite', 'completed', 'Подходит', 'Знает SQL'),
    (1, 5, CURRENT_DATE + 5 + TIME '10:00', 'remote', 'cancelled', NULL, NULL),
    (1, 5, CURRENT_DATE - 1 + TIME '12:00', 'remote', 'completed', 'Второй этап', 'Знает основы SQL');

COMMIT;
