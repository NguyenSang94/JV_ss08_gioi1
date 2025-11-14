create table employees(
    emp_id serial primary key ,
    emp_name varchar(100),
    job_level int,
    salary numeric
);
--1.
CREATE OR REPLACE PROCEDURE adjust_salary(
    p_emp_id INT,
    OUT p_new_salary NUMERIC
)
    LANGUAGE plpgsql
AS $$
DECLARE
    v_level INT;
    v_salary NUMERIC;
BEGIN
    -- Lấy job_level và salary hiện tại của nhân viên
    SELECT job_level, salary
    INTO v_level, v_salary
    FROM employees
    WHERE emp_id = p_emp_id;

    -- Nếu không thấy nhân viên → báo lỗi
    IF v_salary IS NULL THEN
        RAISE EXCEPTION 'Nhân viên % không tồn tại', p_emp_id;
    END IF;

    -- Tính lương mới theo job_level
    IF v_level = 1 THEN
        p_new_salary := v_salary * 1.05;
    ELSIF v_level = 2 THEN
        p_new_salary := v_salary * 1.10;
    ELSIF v_level = 3 THEN
        p_new_salary := v_salary * 1.15;
    ELSE
        RAISE NOTICE 'job_level không hợp lệ, không điều chỉnh lương';
        p_new_salary := v_salary;
    END IF;

    -- Cập nhật vào bảng
    UPDATE employees
    SET salary = p_new_salary
    WHERE emp_id = p_emp_id;

END;
$$;

--2.
CALL adjust_salary(1, NULL);
