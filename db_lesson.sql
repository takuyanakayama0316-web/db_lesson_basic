-- Q1
CREATE TABLE departments (
    department_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (department_id)
);

-- Q2
ALTER TABLE people
ADD COLUMN department_id INT UNSIGNED AFTER email;

-- Q3
INSERT INTO departments (name)
VALUES
    ('営業'),
    ('開発'),
    ('経理'),
    ('人事'),
    ('情報システム');

INSERT INTO people (name, email, department_id, age, gender)
VALUES
    ('田中太郎', 'tanaka@example.com', 1, 25, 1),
    ('佐藤花子', 'sato@example.com', 1, 28, 2),
    ('鈴木一郎', 'suzuki@example.com', 1, 30, 1),
    ('高橋健太', 'takahashi@example.com', 2, 24, 1),
    ('伊藤美咲', 'ito@example.com', 2, 27, 2),
    ('渡辺翔', 'watanabe@example.com', 2, 32, 1),
    ('山本葵', 'yamamoto@example.com', 2, 26, 2),
    ('中村大輔', 'nakamura@example.com', 3, 35, 1),
    ('小林優子', 'kobayashi@example.com', 4, 29, 2),
    ('加藤直樹', 'kato@example.com', 5, 31, 1);

INSERT INTO reports (person_id, content)
VALUES
    (1, '今日はデータベースの学習をした'),
    (2, 'クライアント対応のための資料を作成しました'),
    (3, '今後のプロジェクト計画をチームで話し合いました'),
    (4, 'マーケティング施策の分析結果を共有しました'),
    (6, '開発中の新機能のテストを実施しました'),
    (6, '財務報告書の作成とレビューを行いました'),
    (7, '社内研修の準備を進めました'),
    (8, '新しいシステム導入について提案をまとめました'),
    (9, '社内ネットワークのメンテナンスを行いました'),
    (10, '人事評価制度の見直しについて議論しました');

-- Q4
UPDATE people
SET department_id = 1
WHERE department_id IS NULL;

-- Q5
SELECT name, age
FROM people
WHERE gender = 1
ORDER BY age DESC;

-- Q6
-- peopleテーブルから、department_idカラムの値が1であるレコードを取得し、
-- name、email、ageカラムのみを表示する。
-- 並び順はcreated_atカラムの昇順である。
SELECT
  `name`, `email`, `age`
FROM
  `people`
WHERE
  `department_id` = 1
ORDER BY
  `created_at`;

-- Q7
SELECT name
FROM people
WHERE (gender = 2 AND age BETWEEN 20 AND 29)
   OR (gender = 1 AND age BETWEEN 40 AND 49);

-- Q8
SELECT *
FROM people
WHERE department_id = 1
ORDER BY age ASC;

-- Q9
SELECT AVG(age) AS average_age
FROM people
WHERE department_id = 2 AND gender = 2;

-- Q10
SELECT
    people.name,
    departments.name,
    reports.content
FROM people
INNER JOIN reports
    ON people.person_id = reports.person_id
INNER JOIN departments
    ON people.department_id = departments.department_id;

-- Q11
SELECT p.name
FROM people p
LEFT OUTER JOIN reports r
    USING (person_id)
WHERE r.content IS NULL;
