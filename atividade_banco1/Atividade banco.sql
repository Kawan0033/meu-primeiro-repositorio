-- Database: sistema_escolar

-- DROP DATABASE IF EXISTS sistema_escolar;

CREATE DATABASE sistema_escolar
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'Portuguese_Brazil.1252'
    LC_CTYPE = 'Portuguese_Brazil.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;

-- ----------------------------------------------------------------------------------------

-- TABELAS INDEPENDENTES
-- TABELA CURSO
create table if not exists curso(
	id_curso serial not null,
	nome_curso varchar(80) not null,
	carga_horaria int not null,
	constraint curso_pk primary key (id_curso),
	check (carga_horaria > 0),
	constraint nome_curso_unico unique (nome_curso),
	constraint id_curso_unico unique (id_curso)
)

-- TABELA PROFESSOR
create table if not exists professor(
	id_professor serial not null,
	nome varchar(80) not null,
	titulacao varchar(80) not null,
	constraint professor_pk primary key (id_professor),
	constraint nome_unico unique (nome)
)

insert into curso (nome_curso, carga_horaria) values
('Desenvolvimento de sistemas', 100),
('Edificações', 80),
('Massoterapia', 90)

insert into professor (nome, titulacao) values
('Adriano Gomes', 'Ciencia da computação'),
('Carlos André', 'Engrenharia civil'),
('Antonia Lima', 'Fisioterapia');

select * from curso
select * from professor

-- ----------------------------------------------------------------------------------------

-- TABELA DISCIPLINAS
create table if not exists disciplinas(
	id_disciplina serial not null,
	nome_disciplina varchar(80) not null,
	carga_horaria int not null,
	id_curso int not null,
	id_professor int not null,
	constraint ck_hora check (carga_horaria > 0),
	constraint disciplina_pk primary key (id_disciplina),
	-- CHAVE ESTRANGEIRA CURSO
	constraint disciplinha_fk_curso foreign key (id_curso)
	references curso (id_curso),
	-- CHAVE ESTRANGEIRA PROFESSOR
	constraint disciplinha_fk_professor foreign key (id_professor)
	references professor (id_professor)
)
select * from disciplinas
insert into disciplinas (nome_disciplina, carga_horaria, id_curso, id_professor) values
('Programação web', 20, 1, 1),
('lógica de programação', 50, 1, 1),
('Banco de Dados', 30, 1, 1),
('planejamento e controle de obras', 40, 2, 2),
('orçamento de obras', 40, 2, 2),
('anatomia', 90, 3, 3)

-- ----------------------------------------------------------------------------------------

-- TABELA ALUNOS
-- drop table alunos
create table if not exists alunos(
	id_aluno serial not null,
	nome varchar (80) not null,
	data_nascimento date not null,
	id_curso int not null,
	constraint alunos_pk primary key (id_aluno),
	constraint alunos_fk foreign key (id_curso)
	references curso (id_curso)
)

insert into alunos (nome, data_nascimento, id_curso) values
('Erick Cauã', '2009-04-19', 1),
('Pedro Oliva ', '2009-07-29', 1),
('André Ravi', '2010-08-15', 2),
('Lucas Lima', '2009-11-07', 2),
('Guilherme Moura', '2010-10-05', 3)

select * from alunos