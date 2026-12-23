CREATE DATABASE IF NOT EXISTS student_grade_system
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE student_grade_system;

DROP TABLE IF EXISTS account;
DROP TABLE IF EXISTS score;
DROP TABLE IF EXISTS student;

CREATE TABLE student (
    id         VARCHAR(32) NOT NULL COMMENT '学号',
    name       VARCHAR(50) NOT NULL COMMENT '姓名',
    class_name VARCHAR(50) NOT NULL DEFAULT '4A班' COMMENT '班级',
    created_at DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (id)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

CREATE TABLE score (
    student_id VARCHAR(32) NOT NULL COMMENT '学号',
    subject    VARCHAR(20) NOT NULL COMMENT '科目',
    score      DECIMAL(5, 2) NOT NULL COMMENT '成绩',
    updated_by VARCHAR(50) NOT NULL COMMENT '最近操作人',
    updated_at DATETIME    NOT NULL COMMENT '最近修改时间',
    PRIMARY KEY (student_id, subject),
    CONSTRAINT fk_score_student FOREIGN KEY (student_id)
        REFERENCES student (id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT chk_score_range CHECK (score >= 0 AND score <= 100)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

CREATE TABLE account (
    username     VARCHAR(32) NOT NULL COMMENT '登录账号',
    password     VARCHAR(64) NOT NULL COMMENT 'SHA-256 密码摘要',
    role         VARCHAR(16) NOT NULL COMMENT 'TEACHER / STUDENT',
    display_name VARCHAR(50) NOT NULL COMMENT '显示名称',
    student_id   VARCHAR(32) NULL COMMENT '学生账号关联的学号',
    PRIMARY KEY (username),
    CONSTRAINT fk_account_student FOREIGN KEY (student_id)
        REFERENCES student (id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci;

INSERT INTO student (id, name, class_name) VALUES
    ('A001', '张三', '4A班'),
    ('A002', '李四', '4A班'),
    ('A003', '王五', '4A班'),
    ('A004', '赵六', '4A班'),
    ('A005', '孙七', '4A班');

INSERT INTO score (student_id, subject, score, updated_by, updated_at) VALUES
    ('A001', '语文', 88.00, '系统初始化', NOW()),
    ('A001', '数学', 95.00, '系统初始化', NOW()),
    ('A001', '英语', 79.00, '系统初始化', NOW()),
    ('A002', '语文', 76.00, '系统初始化', NOW()),
    ('A002', '数学', 58.00, '系统初始化', NOW()),
    ('A002', '英语', 82.00, '系统初始化', NOW()),
    ('A003', '语文', 91.00, '系统初始化', NOW()),
    ('A003', '数学', 87.00, '系统初始化', NOW()),
    ('A003', '英语', 93.00, '系统初始化', NOW()),
    ('A004', '语文', 65.00, '系统初始化', NOW()),
    ('A004', '数学', 72.00, '系统初始化', NOW()),
    ('A004', '英语', 55.00, '系统初始化', NOW()),
    ('A005', '语文', 59.00, '系统初始化', NOW()),
    ('A005', '数学', 48.00, '系统初始化', NOW()),
    ('A005', '英语', 61.00, '系统初始化', NOW());

-- 教师账号：teacher / 123456
-- 学生账号：学号 / 123456（A001 ~ A005）
INSERT INTO account (username, password, role, display_name, student_id) VALUES
    ('teacher', SHA2('123456', 256), 'TEACHER', '李老师', NULL),
    ('A001', SHA2('123456', 256), 'STUDENT', '张三', 'A001'),
    ('A002', SHA2('123456', 256), 'STUDENT', '李四', 'A002'),
    ('A003', SHA2('123456', 256), 'STUDENT', '王五', 'A003'),
    ('A004', SHA2('123456', 256), 'STUDENT', '赵六', 'A004'),
    ('A005', SHA2('123456', 256), 'STUDENT', '孙七', 'A005');
