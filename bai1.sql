-- SELECT *
-- FROM courses
-- WHERE price = (
--     SELECT price
--     FROM courses
--     WHERE instructor_id = 5
-- );

-- Toán tử = chỉ so sánh với 1 giá trị duy nhất.
-- Khi Subquery trả về nhiều dòng, SQL không biết phải so sánh bằng với giá trị nào nên sinh lỗi:

-- Subquery returns more than 1 row

-- Ban đầu giảng viên instructor_id = 5 chỉ có 1 khóa học nên subquery trả về 1 giá trị => chạy bình thường.
-- Khi có thêm nhiều khóa học với nhiều mức giá khác nhau, subquery trả về nhiều dòng =>  bị lỗi.

SELECT *
FROM courses
WHERE price IN (
    SELECT price
    FROM courses
    WHERE instructor_id = 5
);