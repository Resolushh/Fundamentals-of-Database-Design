-- 1. Действующие сотрудники.
SELECT personnel_number AS "Табельный номер",
       last_name AS "Фамилия", first_name AS "Имя", email AS "Почта"
FROM hr_practice.employees
WHERE status = 'active'
ORDER BY last_name, first_name;

-- 2. Сотрудники с отделами и должностями.
SELECT e.personnel_number AS "Табельный номер",
       e.last_name AS "Фамилия", e.first_name AS "Имя",
       d.name AS "Отдел", p.name AS "Должность"
FROM hr_practice.employees e
JOIN hr_practice.departments d ON d.id = e.department_id
JOIN hr_practice.positions p ON p.id = e.position_id
WHERE e.status = 'active'
ORDER BY d.name, e.last_name;

-- 3. Отделы и их родительские отделы.
SELECT d.name AS "Отдел",
       parent.name AS "Родительский отдел"
FROM hr_practice.departments d
LEFT JOIN hr_practice.departments parent ON parent.id = d.parent_id
ORDER BY d.name;

-- 4. Сотрудники и их руководители.
SELECT e.last_name AS "Фамилия", e.first_name AS "Имя",
       manager.last_name AS "Фамилия руководителя", manager.first_name AS "Имя руководителя",
       d.name AS "Отдел"
FROM hr_practice.employees e
LEFT JOIN hr_practice.employees manager ON manager.id = e.manager_id
JOIN hr_practice.departments d ON d.id = e.department_id
WHERE e.status = 'active'
ORDER BY d.name, e.last_name;

-- 5. Утвержденные отпуска по отделам.
SELECT d.name AS "Отдел",
       e.last_name AS "Фамилия",
       e.first_name AS "Имя",
       v.start_date AS "Начало",
       v.end_date AS "Окончание"
FROM hr_practice.vacations v
JOIN hr_practice.employees e ON e.id = v.employee_id
JOIN hr_practice.departments d ON d.id = e.department_id
WHERE v.status = 'approved'
ORDER BY d.name, v.start_date;

-- 6. Зарегистрированные и подтвержденные больничные.
SELECT e.last_name AS "Фамилия", e.first_name AS "Имя",
       s.start_date AS "Начало", s.end_date AS "Окончание",
       s.status AS "Статус"
FROM hr_practice.sick_leaves s
JOIN hr_practice.employees e ON e.id = s.employee_id
WHERE s.status IN ('registered', 'confirmed');

-- 7. Запланированные собеседования.
SELECT i.scheduled_at AS "Дата и время", r.file_path AS "Резюме",
       e.last_name AS "Фамилия интервьюера", e.first_name AS "Имя интервьюера",
       i.format AS "Формат"
FROM hr_practice.interviews i
JOIN hr_practice.resumes r ON r.id = i.resume_id
JOIN hr_practice.employees e ON e.id = i.interviewer_id
WHERE i.status = 'scheduled'
ORDER BY i.scheduled_at;

-- 8. Учетные записи и их роли.
SELECT a.login AS "Логин", r.description AS "Роль", a.active AS "Активна"
FROM hr_practice.accounts a
JOIN hr_practice.account_roles ar ON ar.account_id = a.id
JOIN hr_practice.roles r ON r.id = ar.role_id
ORDER BY a.login, r.name;

-- 9. Кто может читать больничные.
SELECT has_table_privilege('college_hr_reader', 'hr_practice.sick_leaves', 'SELECT') AS "Читатель",
       has_table_privilege('college_hr_staff', 'hr_practice.sick_leaves', 'SELECT') AS "HR",
       has_table_privilege('college_hr_admin', 'hr_practice.sick_leaves', 'SELECT') AS "Администратор";

-- 10. Пересекающиеся утвержденные отпуска одного сотрудника.
SELECT a.employee_id, a.id AS first_vacation, b.id AS second_vacation
FROM hr_practice.vacations a
JOIN hr_practice.vacations b ON a.employee_id = b.employee_id AND a.id < b.id
WHERE a.status = 'approved' AND b.status = 'approved'
  AND a.start_date <= b.end_date
  AND b.start_date <= a.end_date;

-- 11. Решения по отпуску, принятые не текущим руководителем.
SELECT v.id AS vacation_id, v.employee_id, v.approved_by_id, e.manager_id
FROM hr_practice.vacations v
JOIN hr_practice.employees e ON e.id = v.employee_id
WHERE v.status IN ('approved', 'rejected')
  AND (e.manager_id IS NULL OR v.approved_by_id <> e.manager_id);

-- 12. Учетные записи без роли.
SELECT a.id, a.login
FROM hr_practice.accounts a
LEFT JOIN hr_practice.account_roles ar ON ar.account_id = a.id
WHERE ar.account_id IS NULL;

-- 13. Уволенные сотрудники с активной учетной записью.
SELECT e.last_name, e.dismissal_date, a.login
FROM hr_practice.employees e
JOIN hr_practice.accounts a ON a.employee_id = e.id
WHERE e.status = 'dismissed' AND a.active = true;

-- 14. Сотрудники, которые подчиняются друг другу.
SELECT a.personnel_number AS employee, b.personnel_number AS manager
FROM hr_practice.employees a
JOIN hr_practice.employees b ON a.manager_id = b.id
WHERE b.manager_id = a.id AND a.id < b.id;

-- 15. Взаимное подчинение отделов.
SELECT a.name AS department, b.name AS parent_department
FROM hr_practice.departments a
JOIN hr_practice.departments b ON a.parent_id = b.id
WHERE b.parent_id = a.id AND a.id < b.id;

-- 16. Действующие сотрудники с уволенным руководителем.
SELECT e.last_name AS "Сотрудник", m.last_name AS "Руководитель"
FROM hr_practice.employees e
JOIN hr_practice.employees m ON m.id = e.manager_id
WHERE e.status = 'active' AND m.status = 'dismissed';

-- 17. Поиск сотрудника по фамилии и отделу.
SELECT e.personnel_number, e.last_name, e.first_name, e.email
FROM hr_practice.employees e
JOIN hr_practice.departments d ON d.id = e.department_id
WHERE e.last_name = 'Кузнецова' AND d.name = 'Разработка';

-- 18. Заявки на рассмотрении у Лебедева.
SELECT e.last_name, v.start_date, v.end_date, v.type
FROM hr_practice.vacations v
JOIN hr_practice.employees e ON e.id = v.employee_id
JOIN hr_practice.employees m ON m.id = e.manager_id
WHERE m.personnel_number = 'E004' AND v.status = 'submitted';

-- 19. Утвержденные отпуска отдела разработки за последние 30 дней.
SELECT e.last_name, e.first_name, v.start_date, v.end_date
FROM hr_practice.vacations v
JOIN hr_practice.employees e ON e.id = v.employee_id
JOIN hr_practice.departments d ON d.id = e.department_id
WHERE d.name = 'Разработка' AND v.status = 'approved'
  AND v.start_date <= CURRENT_DATE AND v.end_date >= CURRENT_DATE - 29
ORDER BY v.start_date;

-- 20. Все резюме и связанные с ними встречи.
SELECT r.file_path, r.status AS "Статус резюме", i.scheduled_at,
       i.status AS "Статус встречи", i.assessment
FROM hr_practice.resumes r
LEFT JOIN hr_practice.interviews i ON i.resume_id = r.id
ORDER BY r.file_path, i.scheduled_at;

-- 21. Последний отдел и должность уволенных сотрудников.
SELECT e.last_name, e.dismissal_date, d.name AS "Отдел", p.name AS "Должность"
FROM hr_practice.employees e
JOIN hr_practice.departments d ON d.id = e.department_id
JOIN hr_practice.positions p ON p.id = e.position_id
WHERE e.status = 'dismissed';
