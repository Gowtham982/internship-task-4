CREATE DATABASE IF NOT EXISTS dc;
USE dc;

DROP TABLE IF EXISTS emp1;
DROP TABLE IF EXISTS dept2n;
DROP TABLE IF EXISTS salgrade;

CREATE TABLE dept2n (
  deptno INTEGER,
  dname  VARCHAR(14),
  loc    VARCHAR(13),
  CONSTRAINT pk_dept PRIMARY KEY (deptno)
);


CREATE TABLE emp1 (
  empno    INTEGER,
  ename    VARCHAR(10),
  job      VARCHAR(9),
  mgr      INTEGER,
  hiredate DATE,
  sal      DECIMAL(7,2),
  comm     DECIMAL(7,2),
  deptno   INTEGER,
  CONSTRAINT pk_emp1 PRIMARY KEY (empno),
  CONSTRAINT fk_emp1_deptno FOREIGN KEY (deptno) REFERENCES dept2n (deptno)
);

CREATE TABLE salgrade (
  grade INTEGER,
  losal INTEGER,
  hisal INTEGER,
  CONSTRAINT pk_salgrade PRIMARY KEY (grade)
);

INSERT INTO salgrade (grade, losal, hisal) VALUES
  (1,  700, 1200),
  (2, 1201, 1400),
  (3, 1401, 2000),
  (4, 2001, 3000),
  (5, 3001, 9999);

INSERT INTO dept2n VALUES
  (10, 'ACCOUNTING', 'NEW YORK'),
  (20, 'RESEARCH',   'DALLAS'),
  (30, 'SALES',      'CHICAGO'),
  (40, 'OPERATIONS', 'BOSTON');

INSERT INTO emp1 VALUES
  (7839, 'KING',   'PRESIDENT', NULL, '1981-11-17', 5000, NULL, 10),
  (7698, 'BLAKE',  'MANAGER',   7839, '1981-05-01', 2850, NULL, 30),
  (7782, 'CLARK',  'MANAGER',   7839, '1981-06-09', 2450, NULL, 10),
  (7566, 'JONES',  'MANAGER',   7839, '1981-04-02', 2975, NULL, 20),
  (7788, 'SCOTT',  'ANALYST',   7566, '1987-06-13', 3000, NULL, 20),
  (7902, 'FORD',   'ANALYST',   7566, '1981-12-03', 3000, NULL, 20),
  (7369, 'SMITH',  'CLERK',     7902, '1980-12-17',  800, NULL, 20),
  (7499, 'ALLEN',  'SALESMAN',  7698, '1981-02-20', 1600,  300, 30),
  (7521, 'WARD',   'SALESMAN',  7698, '1981-02-22', 1250,  500, 30),
  (7654, 'MARTIN', 'SALESMAN',  7698, '1981-09-28', 1250, 1400, 30),
  (7844, 'TURNER', 'SALESMAN',  7698, '1981-09-08', 1500,    0, 30),
  (7876, 'ADAMS',  'CLERK',     7788, '1987-06-13', 1100, NULL, 20),
  (7900, 'JAMES',  'CLERK',     7698, '1981-12-03',  950, NULL, 30),
  (7934, 'MILLER', 'CLERK',     7782, '1982-01-23', 1300, NULL, 10);
  
  
 
SELECT e.ename, e.job, e.sal
FROM emp e
JOIN dept d ON e.deptno = d.deptno
WHERE d.dname = 'SALES' AND e.sal > 1500
ORDER BY e.sal DESC;

SELECT d.dname, AVG(e.sal) AS avg_salary
FROM emp e
JOIN dept d ON e.deptno = d.deptno
GROUP BY d.dname;

SELECT e.ename, d.dname, e.sal
FROM emp e
INNER JOIN dept d ON e.deptno = d.deptno;

SELECT e.ename, d.dname
FROM emp e
LEFT JOIN dept d ON e.deptno = d.deptno;

SELECT e.ename, d.dname
FROM emp e
RIGHT JOIN dept d ON e.deptno = d.deptno;

SELECT ename, sal
FROM emp
WHERE sal > (SELECT AVG(sal) FROM emp);

SELECT ename, deptno
FROM emp
WHERE deptno = (
    SELECT deptno FROM emp WHERE ename = 'BLAKE'
);

SELECT deptno, SUM(sal) AS total_salary
FROM emp
GROUP BY deptno;

SELECT MAX(sal) AS highest_salary, MIN(sal) AS lowest_salary
FROM emp;

CREATE VIEW dept_salary_summary1 AS
SELECT d.dname, AVG(e.sal) AS avg_salary, COUNT(e.empno) AS emp_count
FROM emp e
JOIN dept d ON e.deptno = d.deptno
GROUP BY d.dname;


SELECT * FROM dept_salary_summary;


CREATE INDEX idx_emp_deptno ON emp(deptno);


CREATE INDEX idx_emp_sal ON emp(sal);





  

