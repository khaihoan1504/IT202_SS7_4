/* 1. NOT IN (1, 2, NULL) có nghĩ là khác 1, 2, NULL, nên 1, 2 bị bỏ qua 
gây nên lỗi truy vấn bên ngoài
2. Thêm WHERE và NOT IN để lọc NULL */
 SELECT * FROM Courses c
 WHERE NOT EXISTS (SELECT 1 FROM Enrollments e WHERE e.course_id = c.id)