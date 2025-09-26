create database loja;
use loja;

create table cliente(
	idCliente integer primary key auto_increment,
    nome varchar(100),
    logradouro varchar(100),
    numero varchar(6),
    complemento varchar(45),
    bairro varchar(50),
    cep varchar(15),
    cidade varchar(60),
    uf varchar(2)
);

create table vendedor(
	idVendedor integer primary key auto_increment,
    nome varchar(100),
    salarioFixo double,
    faixaComissao char(1)
);

create table produto(
	idProduto integer primary key auto_increment,
    descricao varchar(100) not null,
    unidade integer not null,
    valorUnitario double not null
);

create table pedido(
	idPedido integer primary key auto_increment,
    idCliente integer,
    idVendedor integer,
    prazoEntrega integer,
    constraint aluno_cliente foreign key (idCliente) references cliente(idCliente),
    constraint aluno_vendedor foreign key (idVendedor) references vendedor(idVendedor)
);

create table itemPedido(
	idPedido integer,
    idProduto integer,
    quantidade integer,
    constraint itemped_pedido foreign key (idPedido) references pedido(idPedido),
    constraint itemped_produto foreign key (idProduto) references produto(idProduto)
);