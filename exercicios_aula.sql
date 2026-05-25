/* ----------------------------------------------- Exercícios Aula 19/05 ------------------------------------------------ */

-- Listar 5 funcionarios com maiores salários (salário, cargo, equipe)
SELECT 
func.salario,
ca.nome as cargo,
eq.titulo as equipe
FROM funcionario func
LEFT JOIN cargo ca on func.id_cargo = ca.id
LEFT JOIN equipe eq on func.id_equipe = eq.id
ORDER BY salario DESC
LIMIT 5;

-- Média salaria por cargo em ordem decrescente
SELECT 
ca.nome as cargo,
avg(func.salario) as media_salario
FROM funcionario func
LEFT JOIN cargo ca on func.id_cargo = ca.id
GROUP BY ca.nome
ORDER BY 2 DESC;

-- Equipes que não possuem funcionarios
SELECT DISTINCT 
eq.titulo as equipe
FROM equipe eq 
LEFT JOIN funcionario func on eq.id = func.id_equipe
WHERE func.id is null;

-- Funcionário sem equipes cadastradas
SELECT DISTINCT 
func.id as funcionario
FROM funcionario func 
LEFT JOIN equipe eq on eq.id = func.id_equipe
WHERE eq.id is null;

-- Crie uma consulta utilizando JOIN, GROUP BY, função de agregação, ORDER BY
SELECT 
ep.titulo as equipe,
sum(salario) as total_salario
FROM funcionario func
JOIN equipe ep on func.id_equipe = ep.id
GROUP BY ep.titulo 
ORDER BY 2 DESC;

-- Crie uma consulta utilizando função de string, alias, where
SELECT 
concat(logradouro, ' - ', numero, ' - ', bairro, ' - ', complemento) as endereco
FROM endereco
WHERE id_cidade = 3;

-- Crie uma consulta utiizando operação aritmética, operador lógico e order by
SELECT 
c.nome as cargo,
sum(func.salario) as salario
FROM funcionario func
JOIN cargo c on func.id_cargo = c.id
WHERE (c.id = '3' OR c.id = '1')
GROUP BY c.nome
ORDER BY 2 DESC;


/* ----------------------------------------------- Exercícios Aula 26/05 ------------------------------------------------ */


-- Consulta que mostra equipe, qtd funcionarios, media salarial, maior salario e menor saario (apenas equipes com media salaral acima da media geral), ordenar da maior media para a menor
SELECT 
e.titulo as equipe,
count(f.id) as qtd_funcionarios,
avg(f.salario) as media_salarial,
min(f.salario) as menor_salario,
max(f.salario) as maior_salario
FROM funcionario f 
JOIN equipe e on f.id_equipe = e.id
GROUP BY e.titulo
HAVING avg(f.salario) > (select avg(x.salario) from funcionario x)
ORDER BY 3 DESC
;

-- Contruir uma view (vw_clientes_formatado) -- nome do cliente em letras maiusculas, cidade, estado e endereço completo concatenado
CREATE VIEW vw_clientes_formatado 
AS 
(SELECT 
upper(c.nome) as cliente,
concat(ci.nome, ' - ', es.nome, ' - ', e.logradouro, ' - ', e.numero, ' - ', e.bairro, ' - ', e.complemento, ' - ', e.cep) as endereco
FROM cliente c 
JOIN endereco e on c.id_endereco = e.id
JOIN cidade ci on e.id_cidade = ci.id 
JOIN estado es on ci.id_estado = es.id
);
SELECT * FROM vw_clientes_formatado 
;

-- Mostrar nome do cliente, nome do cliente invertido, tamanho 
SELECT 
nome, reverse(nome), length(nome)
FROM cliente
ORDER BY 3 DESC
;

-- Criar view (vw_total_funcionarios_cargo) -- cargo, quantidade de funcionarios e media salarial
CREATE VIEW vw_total_funcionarios_cargo 
AS 
(SELECT 
c.nome as cargo,
count(f.id) as qtdFuncionaros,
avg(f.salario) as media_salarial
FROM funcionarIo f 
JOIN cargo c on f.id_cargo = c.id 
GROUP BY c.nome
)