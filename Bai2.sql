SELECT SUM(temp_table.total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS temp_table;

-- Vì SQL cần một cái tên cụ thể để tham chiếu. Nếu không có tên, câu lệnh bên ngoài sẽ không biết phải gọi dữ liệu từ đâu 