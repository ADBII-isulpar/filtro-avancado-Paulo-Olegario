-- Paulo Cezar Batista Olegário
-- 1. Funcionários do departamento "Vendas" com salário > 2500
SELECT f.nome, ROUND(f.salario,2) AS salario
FROM Funcionario f
JOIN Departamento d ON f.id_depto = d.id_depto
WHERE d.nome_depto = 'Vendas'
  AND f.salario > 2500;

-- 2. Nome dos funcionários, departamento e projeto
SELECT f.nome AS funcionario,
       d.nome_depto AS departamento,
       p.nome_proj AS projeto
FROM Funcionario f
JOIN Departamento d ON f.id_depto = d.id_depto
JOIN Funcionario_Projeto fp ON f.id_func = fp.id_func
JOIN Projeto p ON fp.id_proj = p.id_proj;

-- 3. Salário médio de cada departamento
SELECT d.nome_depto,
       ROUND(AVG(f.salario),2) AS salario_medio
FROM Funcionario f
JOIN Departamento d ON f.id_depto = d.id_depto
GROUP BY d.nome_depto;

-- 4. Departamentos com salário médio > 5000
SELECT d.nome_depto,
       ROUND(AVG(f.salario),2) AS salario_medio
FROM Funcionario f
JOIN Departamento d ON f.id_depto = d.id_depto
GROUP BY d.nome_depto
HAVING AVG(f.salario) > 5000;

-- 5. Quantidade de funcionários em cada projeto
SELECT p.nome_proj,
       COUNT(fp.id_func) AS qtd_funcionarios
FROM Projeto p
LEFT JOIN Funcionario_Projeto fp ON p.id_proj = fp.id_proj
GROUP BY p.nome_proj;

-- 6. Funcionários com seus gerentes
SELECT f.nome AS funcionario,
       g.nome AS gerente,
       d.nome_depto AS departamento
FROM Funcionario f
LEFT JOIN Funcionario g ON f.id_gerente = g.id_func
JOIN Departamento d ON f.id_depto = d.id_depto;

-- 7. Funcionários que participam de mais de um projeto
SELECT f.nome AS funcionario,
       p.nome_proj AS projeto
FROM Funcionario f
JOIN Funcionario_Projeto fp ON f.id_func = fp.id_func
JOIN Projeto p ON fp.id_proj = p.id_proj
WHERE f.id_func IN (
    SELECT id_func
    FROM Funcionario_Projeto
    GROUP BY id_func
    HAVING COUNT(id_proj) > 1
);

-- 8. Projetos sem funcionários atribuídos
SELECT p.nome_proj
FROM Projeto p
LEFT JOIN Funcionario_Projeto fp ON p.id_proj = fp.id_proj
WHERE fp.id_func IS NULL;

-- 9. Departamentos com total de salários pagos
SELECT d.nome_depto,
       ROUND(SUM(f.salario),2) AS total_salarios
FROM Funcionario f
JOIN Departamento d ON f.id_depto = d.id_depto
GROUP BY d.nome_depto;

-- 10. Funcionários e quantidade de projetos
SELECT f.nome,
       COUNT(fp.id_proj) AS qtd_projetos
FROM Funcionario f
LEFT JOIN Funcionario_Projeto fp ON f.id_func = fp.id_func
GROUP BY f.nome;
