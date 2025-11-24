-- Initialize data for boot3_initial_db
-- This script will create at least 120 users (>=100 required)
-- and 20 admin records linked to user_id 1..20.

USE boot3_initial_db;

-- Optional: clean existing data to avoid unique conflicts when re-running
DELETE
FROM `admin`;
DELETE
FROM `user`;

-- Insert 120 users using a derived numbers table (no CTE required)
INSERT INTO `user` (id,
                    username,
                    `account`,
                    avatar,
                    gender,
                    birth,
                    personal_status,
                    phone,
                    email,
                    login_date,
                    register_date,
                    is_deleted)
SELECT n                                                AS id,
       CONCAT('user', LPAD(n, 3, '0'))                  AS username,
       CONCAT('user', LPAD(n, 3, '0'))                  AS `account`,
       CONCAT('https://example.com/avatar/', n, '.png') AS avatar,
       (n % 2)                                          AS gender,
       DATE_ADD('1995-01-01', INTERVAL n DAY)           AS birth,
       CONCAT('测试用户', n)                            AS personal_status,
       CONCAT('1380000', LPAD(n, 4, '0'))               AS phone,
       CONCAT('user', LPAD(n, 3, '0'), '@example.com')  AS email,
       DATE_ADD(NOW(), INTERVAL -n DAY)                 AS login_date,
       DATE_ADD(NOW(), INTERVAL -(n + 30) DAY)          AS register_date,
       0                                                AS is_deleted
FROM (SELECT (ones.a + tens.a * 10 + hundreds.a * 100) + 1 AS n
      FROM (SELECT 0 a
            UNION ALL
            SELECT 1
            UNION ALL
            SELECT 2
            UNION ALL
            SELECT 3
            UNION ALL
            SELECT 4
            UNION ALL
            SELECT 5
            UNION ALL
            SELECT 6
            UNION ALL
            SELECT 7
            UNION ALL
            SELECT 8
            UNION ALL
            SELECT 9) ones
               CROSS JOIN (SELECT 0 a
                           UNION ALL
                           SELECT 1
                           UNION ALL
                           SELECT 2
                           UNION ALL
                           SELECT 3
                           UNION ALL
                           SELECT 4
                           UNION ALL
                           SELECT 5
                           UNION ALL
                           SELECT 6
                           UNION ALL
                           SELECT 7
                           UNION ALL
                           SELECT 8
                           UNION ALL
                           SELECT 9) tens
               CROSS JOIN (SELECT 0 a
                           UNION ALL
                           SELECT 1
                           UNION ALL
                           SELECT 2
                           UNION ALL
                           SELECT 3
                           UNION ALL
                           SELECT 4
                           UNION ALL
                           SELECT 5
                           UNION ALL
                           SELECT 6
                           UNION ALL
                           SELECT 7
                           UNION ALL
                           SELECT 8
                           UNION ALL
                           SELECT 9) hundreds) nums
WHERE n BETWEEN 1 AND 120;

-- Insert 20 admins mapped to user_id 1..20
INSERT INTO `admin` (user_id,
                     admin_name,
                     `authentication`,
                     is_deleted)
SELECT n                                        AS user_id,
       CONCAT('admin', LPAD(n, 3, '0'))         AS admin_name,
       '["USER:READ","USER:WRITE","ADMIN:ALL"]' AS `authentication`,
       0                                        AS is_deleted
FROM (SELECT (ones.a + tens.a * 10) + 1 AS n
      FROM (SELECT 0 a
            UNION ALL
            SELECT 1
            UNION ALL
            SELECT 2
            UNION ALL
            SELECT 3
            UNION ALL
            SELECT 4
            UNION ALL
            SELECT 5
            UNION ALL
            SELECT 6
            UNION ALL
            SELECT 7
            UNION ALL
            SELECT 8
            UNION ALL
            SELECT 9) ones
               CROSS JOIN (SELECT 0 a
                           UNION ALL
                           SELECT 1
                           UNION ALL
                           SELECT 2
                           UNION ALL
                           SELECT 3
                           UNION ALL
                           SELECT 4
                           UNION ALL
                           SELECT 5
                           UNION ALL
                           SELECT 6
                           UNION ALL
                           SELECT 7
                           UNION ALL
                           SELECT 8
                           UNION ALL
                           SELECT 9) tens) nums
WHERE n BETWEEN 1 AND 20;
