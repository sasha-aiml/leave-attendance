-- =====================================================================
-- Sample data. Run AFTER the tables exist (after schema.sql or after the
-- first start of the Spring Boot app). Dates are relative to today so the
-- dashboard always shows current values.
-- =====================================================================
INSERT INTO departments (department_id, department_code, department_name, location, active) VALUES
 (1, 'IT',  'Information Technology', 'Bengaluru', TRUE),
 (2, 'HR',  'Human Resources',        'Bengaluru', TRUE),
 (3, 'FIN', 'Finance',                'Mumbai',    TRUE),
 (4, 'OPS', 'Operations',             'Chennai',   TRUE);

INSERT INTO employees (employee_id, employee_code, first_name, last_name, email, phone, designation, joining_date, department_id, status) VALUES
 (1, 'EMP001', 'Aarav',    'Sharma', 'aarav.sharma@example.com',   '9876543210', 'Software Engineer',  '2022-06-15', 1, 'ACTIVE'),
 (2, 'EMP002', 'Priya',    'Nair',   'priya.nair@example.com',     '9876543211', 'HR Executive',       '2021-03-01', 2, 'ACTIVE'),
 (3, 'EMP003', 'Rohan',    'Mehta',  'rohan.mehta@example.com',    '9876543212', 'Accountant',         '2020-09-10', 3, 'ACTIVE'),
 (4, 'EMP004', 'Sneha',    'Reddy',  'sneha.reddy@example.com',    '9876543213', 'Operations Manager', '2019-01-20', 4, 'ACTIVE'),
 (5, 'EMP005', 'Karthik',  'Iyer',   'karthik.iyer@example.com',   '9876543214', 'QA Engineer',        '2023-02-06', 1, 'ACTIVE'),
 (6, 'EMP006', 'Ananya',   'Das',    'ananya.das@example.com',     '9876543215', 'HR Manager',         '2018-07-23', 2, 'ACTIVE'),
 (7, 'EMP007', 'Vikram',   'Singh',  'vikram.singh@example.com',   '9876543216', 'Financial Analyst',  '2022-11-14', 3, 'ACTIVE'),
 (8, 'EMP008', 'Meera',    'Joshi',  'meera.joshi@example.com',    '9876543217', 'Support Executive',  '2021-08-02', 4, 'INACTIVE');

INSERT INTO leave_types (leave_type_id, leave_code, leave_name, annual_quota, description, active) VALUES
 (1, 'AL', 'Annual Leave', 18, 'Paid planned leave',            TRUE),
 (2, 'SL', 'Sick Leave',   12, 'Leave for illness or treatment', TRUE),
 (3, 'CL', 'Casual Leave',  8, 'Short leave for personal work', TRUE),
 (4, 'UL', 'Unpaid Leave',  0, 'Leave without pay',             TRUE);

INSERT INTO leave_requests (employee_id, leave_type_id, from_date, to_date, total_days, reason, status, reviewed_by, review_remarks, applied_date) VALUES
 (1, 1, CURRENT_DATE + 10, CURRENT_DATE + 12, 3, 'Family function',      'PENDING',   NULL,         NULL,                       CURRENT_DATE - 1),
 (2, 2, CURRENT_DATE - 20, CURRENT_DATE - 19, 2, 'Fever and rest',       'APPROVED',  'HR Manager', 'Get well soon',            CURRENT_DATE - 22),
 (3, 3, CURRENT_DATE + 5,  CURRENT_DATE + 5,  1, 'Personal work',         'REJECTED',  'HR Manager', 'Quarter-end workload',     CURRENT_DATE - 2),
 (5, 1, CURRENT_DATE + 20, CURRENT_DATE + 24, 5, 'Vacation',              'CANCELLED', 'HR Manager', 'Plans changed',          CURRENT_DATE - 5),
 (4, 3, CURRENT_DATE + 3,  CURRENT_DATE + 4,  2, 'Medical appointment',   'PENDING',   NULL,         NULL,                       CURRENT_DATE),
 (1, 1, CURRENT_DATE - 40, CURRENT_DATE - 38, 3, 'Wedding in the family', 'APPROVED',  'HR Manager', 'Approved',                 CURRENT_DATE - 45);

INSERT INTO attendance (employee_id, attendance_date, check_in, check_out, attendance_status, remarks) VALUES
 (1, CURRENT_DATE, '09:05:00', '18:10:00', 'PRESENT',  NULL),
 (2, CURRENT_DATE, '09:00:00', '18:00:00', 'PRESENT',  NULL),
 (3, CURRENT_DATE, '09:10:00', '13:30:00', 'HALF_DAY', 'Left early for appointment'),
 (4, CURRENT_DATE, NULL,       NULL,       'ABSENT',   'No information received'),
 (5, CURRENT_DATE, '09:20:00', '18:00:00', 'PRESENT',  NULL),
 (7, CURRENT_DATE, '09:02:00', '18:05:00', 'PRESENT',  NULL),
 (1, CURRENT_DATE - 1, '09:00:00', '18:00:00', 'PRESENT', NULL),
 (2, CURRENT_DATE - 1, '09:15:00', '18:20:00', 'PRESENT', NULL),
 (3, CURRENT_DATE - 1, '09:00:00', '18:00:00', 'PRESENT', NULL),
 (1, CURRENT_DATE - 2, '09:10:00', '18:05:00', 'PRESENT', NULL),
 (2, CURRENT_DATE - 2, '09:00:00', '18:00:00', 'PRESENT', NULL),
 (3, CURRENT_DATE - 2, NULL,       NULL,       'ABSENT',  'Unplanned absence');

SELECT setval(pg_get_serial_sequence('departments', 'department_id'), (SELECT MAX(department_id) FROM departments));
SELECT setval(pg_get_serial_sequence('employees', 'employee_id'), (SELECT MAX(employee_id) FROM employees));
SELECT setval(pg_get_serial_sequence('leave_types', 'leave_type_id'), (SELECT MAX(leave_type_id) FROM leave_types));
