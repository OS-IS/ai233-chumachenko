/* Фізична схема реляційної БД ПП SafeEngineer-Sleep-Respect
СКБД: PostgreSQL 16*/

-- Інженерні підрозділи
CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY,
    department_name VARCHAR(100) NOT NULL
);

-- Користувачі ПП: інженери, керівники підрозділів, фахівці з охорони праці
CREATE TABLE users (
    user_id INTEGER GENERATED ALWAYS AS IDENTITY,
    full_name VARCHAR(100) NOT NULL,
    email_addr VARCHAR(100) NOT NULL,
    mobile_num VARCHAR(13) NOT NULL,
    role_name VARCHAR(20) NOT NULL,
    department_id INTEGER NOT NULL
);

-- Нормативні документи з охорони праці
CREATE TABLE regulations (
    regulation_id INTEGER GENERATED ALWAYS AS IDENTITY,
    regulation_code VARCHAR(30) NOT NULL,
    regulation_name VARCHAR(300) NOT NULL,
    revision_date DATE NOT NULL,
    source_addr VARCHAR(300) NOT NULL
);

-- Види робіт
CREATE TABLE work_types (
    work_type_id INTEGER GENERATED ALWAYS AS IDENTITY,
    work_type_name VARCHAR(100) NOT NULL,
    regulation_id INTEGER NOT NULL
);

-- Пояснення правил безпеки праці
CREATE TABLE explanations (
    explanation_id INTEGER GENERATED ALWAYS AS IDENTITY,
    update_date DATE NOT NULL,
    work_type_id INTEGER NOT NULL,
    safety_officer_id INTEGER NOT NULL
);

-- Правила безпеки праці
CREATE TABLE safety_rules (
    safety_rule_id INTEGER GENERATED ALWAYS AS IDENTITY,
    rule_num SMALLINT NOT NULL,
    rule_text VARCHAR(500) NOT NULL,
    explanation_id INTEGER NOT NULL
);

-- Ілюстрації до пояснень правил
CREATE TABLE illustrations (
    illustration_id INTEGER GENERATED ALWAYS AS IDENTITY,
    caption_text VARCHAR(200) NOT NULL,
    file_addr VARCHAR(300) NOT NULL,
    explanation_id INTEGER NOT NULL
);

-- Тести на розуміння правил
CREATE TABLE understanding_tests (
    understanding_test_id INTEGER GENERATED ALWAYS AS IDENTITY,
    explanation_id INTEGER NOT NULL
);

-- Контрольні запитання
CREATE TABLE questions (
    question_id INTEGER GENERATED ALWAYS AS IDENTITY,
    question_text VARCHAR(500) NOT NULL,
    understanding_test_id INTEGER NOT NULL
);

-- Варіанти відповіді на контрольні запитання
CREATE TABLE answer_options (
    answer_option_id INTEGER GENERATED ALWAYS AS IDENTITY,
    option_text VARCHAR(300) NOT NULL,
    correct_status BOOLEAN NOT NULL,
    question_id INTEGER NOT NULL
);

-- Результати тестів на розуміння правил
CREATE TABLE test_results (
    test_result_id INTEGER GENERATED ALWAYS AS IDENTITY,
    correct_tally SMALLINT NOT NULL,
    question_tally SMALLINT NOT NULL,
    pass_date DATE NOT NULL,
    positive_status BOOLEAN NOT NULL,
    engineer_id INTEGER NOT NULL,
    understanding_test_id INTEGER NOT NULL
);

-- Варіанти відповіді, обрані інженером під час тесту
CREATE TABLE chosen_answers (
    test_result_id INTEGER NOT NULL,
    answer_option_id INTEGER NOT NULL
);

-- Інженерні задачі
CREATE TABLE engineering_tasks (
    engineering_task_id INTEGER GENERATED ALWAYS AS IDENTITY,
    task_name VARCHAR(200) NOT NULL,
    work_description VARCHAR(2000) NOT NULL,
    equipment_list VARCHAR(500),
    site_addr VARCHAR(300) NOT NULL,
    due_date DATE NOT NULL,
    task_status VARCHAR(20) NOT NULL,
    work_type_id INTEGER NOT NULL,
    engineer_id INTEGER NOT NULL,
    manager_id INTEGER NOT NULL
);

-- Записи про сон
CREATE TABLE sleep_records (
    sleep_record_id INTEGER GENERATED ALWAYS AS IDENTITY,
    sleep_start TIMESTAMP NOT NULL,
    sleep_duration SMALLINT NOT NULL,
    engineer_id INTEGER NOT NULL
);

-- Попередження про недосипання
CREATE TABLE sleep_warnings (
    sleep_warning_id INTEGER GENERATED ALWAYS AS IDENTITY,
    creation_time TIMESTAMP NOT NULL,
    sleep_duration SMALLINT NOT NULL,
    min_duration SMALLINT NOT NULL DEFAULT 360,
    engineering_task_id INTEGER NOT NULL
);

-- Описи результатів виконання інженерних задач
CREATE TABLE task_reports (
    task_report_id INTEGER GENERATED ALWAYS AS IDENTITY,
    report_text VARCHAR(2000) NOT NULL,
    completion_date DATE NOT NULL,
    engineering_task_id INTEGER NOT NULL
);

-- Фотографії результатів виконання інженерних задач
CREATE TABLE photos (
    photo_id INTEGER GENERATED ALWAYS AS IDENTITY,
    file_addr VARCHAR(300) NOT NULL,
    task_report_id INTEGER NOT NULL
);

/* Обмеження первинного ключа */

ALTER TABLE departments ADD CONSTRAINT departments_pk
PRIMARY KEY (department_id);

ALTER TABLE users ADD CONSTRAINT users_pk
PRIMARY KEY (user_id);

ALTER TABLE regulations ADD CONSTRAINT regulations_pk
PRIMARY KEY (regulation_id);

ALTER TABLE work_types ADD CONSTRAINT work_types_pk
PRIMARY KEY (work_type_id);

ALTER TABLE explanations ADD CONSTRAINT explanations_pk
PRIMARY KEY (explanation_id);

ALTER TABLE safety_rules ADD CONSTRAINT safety_rules_pk
PRIMARY KEY (safety_rule_id);

ALTER TABLE illustrations ADD CONSTRAINT illustrations_pk
PRIMARY KEY (illustration_id);

ALTER TABLE understanding_tests ADD CONSTRAINT understanding_tests_pk
PRIMARY KEY (understanding_test_id);

ALTER TABLE questions ADD CONSTRAINT questions_pk
PRIMARY KEY (question_id);

ALTER TABLE answer_options ADD CONSTRAINT answer_options_pk
PRIMARY KEY (answer_option_id);

ALTER TABLE test_results ADD CONSTRAINT test_results_pk
PRIMARY KEY (test_result_id);

ALTER TABLE chosen_answers ADD CONSTRAINT chosen_answers_pk
PRIMARY KEY (test_result_id, answer_option_id);

ALTER TABLE engineering_tasks ADD CONSTRAINT engineering_tasks_pk
PRIMARY KEY (engineering_task_id);

ALTER TABLE sleep_records ADD CONSTRAINT sleep_records_pk
PRIMARY KEY (sleep_record_id);

ALTER TABLE sleep_warnings ADD CONSTRAINT sleep_warnings_pk
PRIMARY KEY (sleep_warning_id);

ALTER TABLE task_reports ADD CONSTRAINT task_reports_pk
PRIMARY KEY (task_report_id);

ALTER TABLE photos ADD CONSTRAINT photos_pk
PRIMARY KEY (photo_id);

/* Обмеження потенційного ключа */

ALTER TABLE departments ADD CONSTRAINT departments_name_unique
UNIQUE (department_name);

ALTER TABLE users ADD CONSTRAINT users_email_unique
UNIQUE (email_addr);

ALTER TABLE regulations ADD CONSTRAINT regulations_code_unique
UNIQUE (regulation_code);

ALTER TABLE work_types ADD CONSTRAINT work_types_name_unique
UNIQUE (work_type_name);

-- Для одного виду робіт існує одне пояснення правил
ALTER TABLE explanations ADD CONSTRAINT explanations_work_type_unique
UNIQUE (work_type_id);

ALTER TABLE safety_rules ADD CONSTRAINT safety_rules_num_unique
UNIQUE (explanation_id, rule_num);

-- Для одного пояснення правил існує один тест
ALTER TABLE understanding_tests ADD CONSTRAINT understanding_tests_unique
UNIQUE (explanation_id);

-- Для однієї задачі існує один опис результату
ALTER TABLE task_reports ADD CONSTRAINT task_reports_task_unique
UNIQUE (engineering_task_id);

/* Обмеження зовнішнього ключа */

ALTER TABLE users ADD CONSTRAINT users_department_fk
FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE work_types ADD CONSTRAINT work_types_regulation_fk
FOREIGN KEY (regulation_id) REFERENCES regulations (regulation_id);

ALTER TABLE explanations ADD CONSTRAINT explanations_work_type_fk
FOREIGN KEY (work_type_id) REFERENCES work_types (work_type_id);

ALTER TABLE explanations ADD CONSTRAINT explanations_officer_fk
FOREIGN KEY (safety_officer_id) REFERENCES users (user_id);

ALTER TABLE safety_rules ADD CONSTRAINT safety_rules_explanation_fk
FOREIGN KEY (explanation_id) REFERENCES explanations (explanation_id);

ALTER TABLE illustrations ADD CONSTRAINT illustrations_explanation_fk
FOREIGN KEY (explanation_id) REFERENCES explanations (explanation_id);

ALTER TABLE understanding_tests ADD CONSTRAINT understanding_tests_expl_fk
FOREIGN KEY (explanation_id) REFERENCES explanations (explanation_id);

ALTER TABLE questions ADD CONSTRAINT questions_test_fk
FOREIGN KEY (understanding_test_id)
REFERENCES understanding_tests (understanding_test_id);

ALTER TABLE answer_options ADD CONSTRAINT answer_options_question_fk
FOREIGN KEY (question_id) REFERENCES questions (question_id);

ALTER TABLE test_results ADD CONSTRAINT test_results_engineer_fk
FOREIGN KEY (engineer_id) REFERENCES users (user_id);

ALTER TABLE test_results ADD CONSTRAINT test_results_test_fk
FOREIGN KEY (understanding_test_id)
REFERENCES understanding_tests (understanding_test_id);

ALTER TABLE chosen_answers ADD CONSTRAINT chosen_answers_result_fk
FOREIGN KEY (test_result_id) REFERENCES test_results (test_result_id);

ALTER TABLE chosen_answers ADD CONSTRAINT chosen_answers_option_fk
FOREIGN KEY (answer_option_id) REFERENCES answer_options (answer_option_id);

ALTER TABLE engineering_tasks ADD CONSTRAINT engineering_tasks_work_type_fk
FOREIGN KEY (work_type_id) REFERENCES work_types (work_type_id);

ALTER TABLE engineering_tasks ADD CONSTRAINT engineering_tasks_engineer_fk
FOREIGN KEY (engineer_id) REFERENCES users (user_id);

ALTER TABLE engineering_tasks ADD CONSTRAINT engineering_tasks_manager_fk
FOREIGN KEY (manager_id) REFERENCES users (user_id);

ALTER TABLE sleep_records ADD CONSTRAINT sleep_records_engineer_fk
FOREIGN KEY (engineer_id) REFERENCES users (user_id);

ALTER TABLE sleep_warnings ADD CONSTRAINT sleep_warnings_task_fk
FOREIGN KEY (engineering_task_id)
REFERENCES engineering_tasks (engineering_task_id);

ALTER TABLE task_reports ADD CONSTRAINT task_reports_task_fk
FOREIGN KEY (engineering_task_id)
REFERENCES engineering_tasks (engineering_task_id);

ALTER TABLE photos ADD CONSTRAINT photos_report_fk
FOREIGN KEY (task_report_id) REFERENCES task_reports (task_report_id);

/* Обмеження змісту атрибутів */

-- E-mail
ALTER TABLE users ADD CONSTRAINT users_email_template
CHECK (email_addr ~ '^[a-z0-9][a-z0-9._-]*@[a-z0-9][a-z0-9.-]*\.[a-z]{2,}$');

-- Номер мобільного телефону у форматі +380XXXXXXXXX
ALTER TABLE users ADD CONSTRAINT users_mobile_template
CHECK (mobile_num ~ '^\+380[0-9]{9}$');

-- Позначення НПАОП, наприклад, НПАОП 0.00-1.15-07
ALTER TABLE regulations ADD CONSTRAINT regulations_code_template
CHECK (
    regulation_code ~ '^НПАОП [0-9]{1,2}\.[0-9]{2}-[0-9]\.[0-9]{2}-[0-9]{2}$'
);

-- URL-адреса тексту документа на захищеному сайті
ALTER TABLE regulations ADD CONSTRAINT regulations_source_template
CHECK (source_addr ~ '^https://[a-z0-9.-]+\.[a-z]{2,}(/.*)?$');

ALTER TABLE users ADD CONSTRAINT users_role_range
CHECK (role_name IN ('engineer', 'manager', 'safety_officer'));

ALTER TABLE safety_rules ADD CONSTRAINT safety_rules_num_range
CHECK (rule_num BETWEEN 1 AND 10);

ALTER TABLE test_results ADD CONSTRAINT test_results_tally_range
CHECK (correct_tally BETWEEN 0 AND question_tally);

ALTER TABLE engineering_tasks ADD CONSTRAINT engineering_tasks_status_range
CHECK (task_status IN ('assigned', 'in_progress', 'postponed', 'completed'));

ALTER TABLE sleep_records ADD CONSTRAINT sleep_records_duration_range
CHECK (sleep_duration BETWEEN 0 AND 1440);

ALTER TABLE sleep_warnings ADD CONSTRAINT sleep_warnings_duration_range
CHECK (sleep_duration BETWEEN 0 AND 1440 AND sleep_duration < min_duration);
