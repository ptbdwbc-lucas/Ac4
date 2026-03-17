-- QUESTÃO 1
SELECT 
    s.ID,
    s.name,
    s.dept_name,
    s.tot_cred,
    t.course_id,
    t.sec_id,
    t.semester,
    t.year,
    t.grade
FROM student s
INNER JOIN takes t
    ON s.ID = t.ID;


-- QUESTÃO 2
SELECT 
    s.ID,
    s.name,
    COUNT(t.course_id) AS [Quantidade de cursos]
FROM student s
INNER JOIN takes t
    ON s.ID = t.ID
WHERE s.dept_name = 'Civil Eng.'
GROUP BY s.ID, s.name
ORDER BY [Quantidade de cursos] DESC;


-- QUESTÃO 3
CREATE VIEW civil_eng_students AS
SELECT 
    s.ID,
    s.name,
    COUNT(t.course_id) AS [Quantidade de cursos]
FROM student s
INNER JOIN takes t
    ON s.ID = t.ID
WHERE s.dept_name = 'Civil Eng.'
GROUP BY s.ID, s.name;
