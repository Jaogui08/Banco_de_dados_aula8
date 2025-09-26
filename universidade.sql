create database universidade;
use universidade;

create table aluno(
	id_aluno integer primary key auto_increment,
    nome varchar(250) not null,
    idade integer not null,
    cpf bigint unique not null
);

create table disciplina(
	id_disc integer primary key auto_increment,
    aluno_id integer not null,
    nome varchar(250) not null,
    descricao varchar(250),
    constraint aluno_disc foreign key (aluno_id) references aluno(id_aluno)
);