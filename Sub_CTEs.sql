Create Database SubQueryTask;
Use SubQueryTask;

ALTER TABLE items
ADD CONSTRAINT FK_items_company
FOREIGN KEY (company_id) REFERENCES company(company_id);

ALTER TABLE employees
ADD CONSTRAINT FK_employees_departments
FOREIGN KEY (emp_dept) REFERENCES departments(dept_code);

SELECT * FROM company;      
SELECT * FROM items;        
SELECT * FROM departments;  
SELECT * FROM employees;   

---------------1

SELECT c.company_name,
(SELECT AVG(i.price) FROM items i
WHERE i.company_id = c.company_id) AS average_price
FROM company c;

SELECT c.company_name, AVG(i.price) AS average_price
FROM company c
JOIN items i ON c.company_id = i.company_id
GROUP BY c.company_id, c.company_name
HAVING AVG(i.price) > (SELECT AVG(price) FROM items);


SELECT item_id, item_name, price, company_id
FROM items
WHERE price > (SELECT AVG(price) FROM items);


SELECT emp_id, emp_fname, emp_lname, emp_dept AS dept_code
FROM employees
WHERE emp_dept IN (SELECT dept_code FROM departments
WHERE dept_budget > (SELECT AVG(dept_budget) FROM departments));

SELECT d.dept_code, d.dept_name
FROM departments d
WHERE (SELECT COUNT(*) FROM employees e
WHERE e.emp_dept = d.dept_code) > (SELECT COUNT(*) * 1.0 / (SELECT COUNT(*) FROM departments)
FROM employees);


SELECT i.item_id, i.item_name, i.price, i.company_id
FROM items i
WHERE i.price < (SELECT AVG(i2.price) FROM items i2
WHERE i2.company_id = i.company_id);




SELECT d.dept_code, d.dept_name, x.employee_count
FROM departments d
JOIN (SELECT emp_dept, COUNT(*) AS employee_count
  FROM employees
  GROUP BY emp_dept) x ON d.dept_code = x.emp_dept
WHERE x.employee_count = 1;



SELECT c.company_name, AVG(i.price) AS average_price
FROM company c
JOIN items i ON c.company_id = i.company_id
GROUP BY c.company_id, c.company_name
HAVING AVG(i.price) = (SELECT MIN(avg_price)
  FROM (SELECT AVG(price) AS avg_price
  FROM items
 GROUP BY company_id) t);


SELECT emp_id, emp_fname, emp_lname, emp_dept AS dept_code
FROM employees
WHERE emp_dept IN (SELECT dept_code FROM departments
WHERE dept_budget < (SELECT AVG(dept_budget) FROM departments));

-- Q1
WITH AvgPrice AS (SELECT AVG(price) AS avg_price FROM items)
SELECT i.item_id, i.item_name, i.price, i.company_id
FROM items i
CROSS JOIN AvgPrice a
WHERE i.price > a.avg_price;

-- Q2
WITH ItemCount AS (SELECT company_id, COUNT(*) AS item_count
FROM items
GROUP BY company_id)
SELECT c.company_name, ic.item_count
FROM company c
JOIN ItemCount ic ON c.company_id = ic.company_id;

-- Q3
WITH CompanyAvg AS (SELECT company_id, AVG(price) AS average_price
FROM items
GROUP BY company_id)
SELECT c.company_name, ca.average_price
FROM company c
JOIN CompanyAvg ca ON c.company_id = ca.company_id
WHERE ca.average_price > 2000;

-- Q4
WITH EmpDept AS (SELECT CONCAT(e.emp_fname, ' ', e.emp_lname) AS full_name, d.dept_name
FROM employees e
JOIN departments d ON e.emp_dept = d.dept_code)
SELECT full_name, dept_name FROM EmpDept;


-- Q5
WITH AvgBudget AS (SELECT AVG(dept_budget) AS avg_budget FROM departments)
SELECT d.dept_code, d.dept_name, d.dept_budget
FROM departments d
CROSS JOIN AvgBudget a
WHERE d.dept_budget > a.avg_budget;



-- Q6
WITH EmpCount AS (SELECT emp_dept, COUNT(*) AS employee_count
FROM employees
GROUP BY emp_dept)
SELECT d.dept_code, d.dept_name, ec.employee_count
FROM departments d
JOIN EmpCount ec ON d.dept_code = ec.emp_dept
WHERE ec.employee_count > 1;

-- Q7
WITH OverallAvg AS (SELECT AVG(price) AS overall_avg FROM items)
SELECT c.company_name, AVG(i.price) AS average_price
FROM company c
JOIN items i ON c.company_id = i.company_id
CROSS JOIN OverallAvg o
GROUP BY c.company_id, c.company_name, o.overall_avg
HAVING AVG(i.price) < o.overall_avg;