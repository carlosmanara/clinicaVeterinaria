Insert INTO cliente(id_cliente, nome, telefone)
Values(4, 'Paulo Henrique', '(19) 22222-9999');
select * FROM cliente;

select nome, telefone from cliente;
select id_cliente, nome from cliente;

Insert into pet(id_pet, nome, especie, idade, cliente_id)
Values(5, 'Mico', 'gato', 6, 1);
select * from pet;

insert into veterinario(id_veterinario, nome, crmv)
values (4, 'Gisele', 'SP44444');
select *from veterinario;

insert into consulta(id_consulta, data, tipo_servico, veterinario_id, pet_id)
values (3, '2025-10-04', 'V10', 2, 3);
select *from consulta;

insert into medicamento(id_medicamento, nome, quantidade, validade, consulta_id)
values (2, 'Paracetamol', '1', '2027-10-10', 2);
select *from medicamento;


insert into medicamento_consulta(consulta_id, medicamento_id, dose_aplicada)
values (3, 1, '4 gotas a cada 8 horas');

select *from medicamento_consulta;

update medicamento_consulta
SET dose_aplicada = '3 comprimidos por dia'
where consulta_id = 2;


--JOIN--

Select
    c.id_cliente,
    c.nome AS nome_cliente,
    p.id_pet,
    p.nome AS nome_pet,
    p.especie,
    p.idade
FROM cliente c
INNER JOIN pet p ON p.id_pet = c.id_cliente;

Select
    c.id_consulta,
    c.data AS data_consulta,
    p.nome AS nome_animal,
    p.especie AS raca, 
    cli.nome AS nome_cliente,
    cli.telefone AS telefone_cliente,
    v.nome AS veterinario
FROM consulta c
JOIN pet p
    ON p.id_pet = c.pet_id
JOIN cliente cli
    ON cli.id_cliente = p.cliente_id
JOIN veterinario v
    ON v.id_veterinario = c.veterinario_id;
    

-- filtrar pela espécie --

Select
    p.nome AS nome_animal,
    p.especie,
    c.data AS data_consulta
FROM consulta c
JOIN pet p
ON p.id_pet = c.pet_id
WHERE p.especie = 'cachorro';


-- Group BY --

Select
    v.nome AS Veterinario,
    COUNT(c.id_consulta) AS Total_Consultas
FROM consulta c
JOIN veterinario v
ON v.id_veterinario = c.veterinario_id
GROUP BY v.nome;


Select
    cli.nome AS clientes,
    COUNT(p.id_pet) AS total_pets
FROM cliente cli
LEFT JOIN pet p
ON p.cliente_id = cli.id_cliente
GROUP BY cli.nome;


-- HAVING --

Select
    v.nome AS veterinarios,
    COUNT(c.id_consulta) AS total_consulta
FROM consulta c
JOIN veterinario v
on v.id_veterinario = c.veterinario_id
GROUP BY v.nome
HAVING COUNT(c.id_consulta) > 1;

Select * FROM cliente;

Select DISTINCT nome
from cliente;