#Comnados do tipo DLL
create database gerenciar_vendas;
use gerenciar_vendas;

create table produtos(
	produto_id integer primary key auto_increment,
    nome varchar (50),
    preco decimal (10,2),
    estoque integer
);

create table vendas (
	venda_id integer primary key auto_increment,
    produto_id  integer,
    quantidade integer,
    data_venda date,
    foreign key (produto_id) references produtos (produto_id)
);

#Comandos do tipo DML
insert into produtos (nome, preco, estoque)
values ('notebook dell', 5000.00, 10);
#select * from produtos; #para mostrar a tabela

insert into produtos (nome, preco, estoque)
values ('monitor ultrapower 27', 3000.00, 15);

insert into produtos (nome, preco, estoque)
values ('carregador turbo 250V', 200.00, 88);

insert into produtos (nome, preco, estoque)
values ('kit meias nike', 70.00, 67);

insert into produtos (nome, preco, estoque)
values ('terço santa joana darc', 66.50, 10);
#select * from produtos;

insert into vendas (produto_id, quantidade, data_vendas)
values (2, 3, '2025-10-03');

insert into vendas (produto_id, quantidade, data_vendas)
values (3, 3, '2025-10-04');

insert into vendas (produto_id, quantidade, data_vendas)
values (4, 3, '2025-10-05');

insert into vendas (produto_id, quantidade, data_vendas)
values (5, 3, '2025-10-03');

insert into vendas (produto_id, quantidade, data_vendas)
values (6, 3, '2025-10-03');

#update
update produtos
set preco = 4900.00
where produto_id = 2; 

#select * from vendas;

update vendas
set quantidade = 4 
where venda_id = 3;

delete from produto
where produto_id = 1;

delete from vendas 
where venda_id - 3;
#select * from produtos;

select nome, preco from produtos;




#------------------------------------------------------atividade01-----------------------------------------------------------------------------------
create database loocacao;
use loocacao;

create table cliente (
	CodigoCliente integer primary key auto_increment,
    Nome varchar(45),
    Endereco varchar(45),
    Bairro varchar(45),
    Cidade varchar(45),
    uf varchar(2),
    Telefone varchar(45)
);

create table titulo (
	CodigoTitulo integer primary key auto_increment,
    Nome varchar (45),
    Tipo varchar (45),
    Locado integer
);

create table locacoes (
	CodigoLocacoes integer primary key auto_increment,
    CodigoCliente integer,
    CodigoTitulo integer,
    DataSaida date,
    DataRetorno date,
    foreign key (CodigoCliente) references cliente (CodigoCliente),
    foreign key (CodigoTitulo) references titulo (CodigoTitulo)
);

insert into cliente (nome, bairro, endereco, cidade, uf, telefone)
values ('Aria', 'Cambuí', 'Rua Maria Monteiro', 'Campinas', 'SP', '99999-9999');

insert into cliente (nome, endereco, bairro, cidade, uf, telefone)
values ('Hannah', 'Cambuí', 'Rua Doutor Emílio Ribas', 'Campinas', 'SP', '99999-9999');

insert into cliente (nome, endereco, bairro, cidade, uf, telefone)
values ('Alisson', 'Taquaral', 'Rua Adalberto Maia', 'Campinas', 'SP', '99999-9999');

insert into cliente (nome, endereco, bairro, cidade, uf, telefone)
values ('Spencer', 'Parque Taquaral', 'Rua Doutor Quintino de Paula Maudonnet', 'Campinas', 'SP', '99999-9999');

insert into cliente (nome, endereco, bairro, cidade, uf, telefone)
values ('Emily', 'Taquaral', 'Rua Amélia Bueno', 'Campinas', 'SP', '99999-9999');
select * from cliente;

insert into titulo (nome, tipo, locado)
value ('Maldosas', 'Terror', '10');

insert into titulo (nome, tipo, locado)
value ('Coraline', 'Ficção', '14');

insert into titulo (nome, tipo, locado)
value ('Gossip Girl', 'Drama', '10');

insert into titulo (nome, tipo, locado)
value ('O Galinho Chicken Little', 'Animação', '12');

insert into titulo (nome, tipo, locado)
value ('Harry Potter', 'Fantasia', '8');
select * from titulo;

insert into locacoes (CodigoCliente, CodigoTitulo, DataSaida, DataRetorno)
values (1, 2, '2025-10-01', '2025-10-05'); 

insert into locacoes (CodigoCliente, CodigoTitulo, DataSaida, DataRetorno)
values (2, 5, '2025-10-02', '2025-10-07'); 

insert into locacoes (CodigoCliente, CodigoTitulo, DataSaida, DataRetorno)
values (3, 1, '2025-10-03', '2025-10-08'); 

insert into locacoes (CodigoCliente, CodigoTitulo, DataSaida, DataRetorno)
values (4, 3, '2025-10-04', '2025-10-09');

INSERT INTO locacoes (CodigoCliente, CodigoTitulo, DataSaida, DataRetorno)
values (5, 4, '2025-10-05', '2025-10-10'); 
select * from locacoes;


delete from cliente 
where CodigoCliente = 5;
 
delete from cliente 
where Nome = 'Alisson';

delete from cliente
where Cidade = 'Campinas'; 


delete from titulo 
where CodigoTitulo = 4; 

delete from titulo
where Nome = 'Maldosas';
 
delete from titulo 
where Tipo = 'Drama';


delete from locacoes
where CodigoLocacoes = 1;

delete from locacoes
where CodigoCliente = 2; 

delete from locacoes 
where CodigoTitulo = 3; 


update cliente 
set Telefone = '11111-1111' 
where Nome = 'Aria';

update cliente 
set Bairro = 'Centro' 
WHERE CodigoCliente = 4;


update titulo 
set Locado = Locado - 1 
where Nome = 'Harry Potter'; 

update titulo 
set Tipo = 'Suspense' 
where Nome = 'Coraline'; 


update locacoes 
set DataRetorno = '2025-10-15' 
where CodigoLocacoes = 2; 

update locacoes 
set DataSaida = '2025-10-06' 
where CodigoCliente = 3; 




