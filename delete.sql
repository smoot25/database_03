-- 3-4) 민혁 사원의 데이터 삭제
-- SET SQL_SAFE_UPDATES = 0;
-- DELETE FROM employees WHERE emp_name = '민혁';
-- SELECT * FROM employees;
-- SET SQL_SAFE_UPDATES = 1;

-- 3-5) 모든 직원을 position 별로 그룹화하여 각 직책의 평균 연봉 계산
-- SELECT emp_position, AVG(emp_salary) AS salary_average FROM employees GROUP BY emp_position;

-- 3-6) employees 테이블 삭제
-- DROP TABLE employees;