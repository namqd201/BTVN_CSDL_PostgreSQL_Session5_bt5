
-- =================================================================
-- 1. ALIAS:
-- a, b, c. Liệt kê danh sách sinh viên cùng tên môn học và điểm
-- Dùng bí danh bảng (s, c, e) và bí danh cột
-- =================================================================
SELECT
    s.full_name AS "Tên sinh viên",
    c.course_name AS "Môn học",
    e.score AS "Điểm"
FROM
    students s
INNER JOIN
    enrollments e ON s.student_id = e.student_id
INNER JOIN
    courses c ON e.course_id = c.course_id;


-- =================================================================
-- 2. Aggregate Functions: Tính cho từng sinh viên:
-- i. Điểm trung bình, ii. Điểm cao nhất, iii. Điểm thấp nhất
-- =================================================================
SELECT
    s.full_name AS "Tên sinh viên",
    AVG(e.score) AS "Điểm trung bình",
    MAX(e.score) AS "Điểm cao nhất",
    MIN(e.score) AS "Điểm thấp nhất"
FROM
    students s
INNER JOIN
    enrollments e ON s.student_id = e.student_id
GROUP BY
    s.full_name
ORDER BY
    s.full_name;


-- =================================================================
-- 3. GROUP BY / HAVING:
-- Tìm ngành học (major) có điểm trung bình cao hơn 7.5
-- =================================================================
SELECT
    s.major AS "Ngành học",
    AVG(e.score) AS average_score
FROM
    students s
INNER JOIN
    enrollments e ON s.student_id = e.student_id
GROUP BY
    s.major
HAVING
    AVG(e.score) > 7.5
ORDER BY
    average_score DESC;


-- =================================================================
-- 4. JOIN:
-- Liệt kê tất cả sinh viên, môn học, số tín chỉ và điểm (JOIN 3 bảng)
-- =================================================================
SELECT
    s.full_name AS "Tên sinh viên",
    s.major AS "Ngành học",
    c.course_name AS "Môn học",
    c.credit AS "Số tín chỉ",
    e.score AS "Điểm"
FROM
    students s
INNER JOIN
    enrollments e ON s.student_id = e.student_id
INNER JOIN
    courses c ON e.course_id = c.course_id
ORDER BY
    s.full_name, c.course_name;


-- =================================================================
-- 5. Subquery:
-- Tìm sinh viên có điểm trung bình cao hơn điểm trung bình toàn trường
-- Gợi ý: dùng AVG(score) trong subquery
-- =================================================================
SELECT
    s.full_name AS "Tên sinh viên",
    AVG(e.score) AS average_student_score
FROM
    students s
INNER JOIN
    enrollments e ON s.student_id = e.student_id
GROUP BY
    s.full_name
HAVING
    AVG(e.score) > (
        -- Subquery: Tính điểm trung bình của TẤT CẢ các điểm (toàn trường)
        SELECT
            AVG(score)
        FROM
            enrollments
    )
ORDER BY
    average_student_score DESC;


-- =================================================================
-- 6. UNION và INTERSECT:
-- =================================================================

-- a. UNION: Danh sách sinh viên CÓ ĐIỂM >= 9 HOẶC ĐÃ HỌC ÍT NHẤT MỘT MÔN
SELECT
    full_name
FROM
    students s
WHERE
    s.student_id IN (SELECT student_id FROM enrollments WHERE score >= 9.0) -- Sinh viên có điểm >= 9
UNION
SELECT
    full_name
FROM
    students s
WHERE
    s.student_id IN (SELECT DISTINCT student_id FROM enrollments); -- Sinh viên đã học ít nhất 1 môn
    
    
-- b. INTERSECT: Danh sách sinh viên thỏa CẢ HAI điều kiện trên
SELECT
    full_name
FROM
    students s
WHERE
    s.student_id IN (SELECT student_id FROM enrollments WHERE score >= 9.0)
INTERSECT
SELECT
    full_name
FROM
    students s
WHERE
    s.student_id IN (SELECT DISTINCT student_id FROM enrollments);
    
-- Lưu ý: Vì một sinh viên có điểm >= 9 thì chắc chắn đã học ít nhất một môn,
-- nên truy vấn INTERSECT trên sẽ chỉ trả về danh sách sinh viên có điểm >= 9.
-- (Nếu muốn chính xác hơn, có thể dùng EXISTS cho điều kiện thứ hai)