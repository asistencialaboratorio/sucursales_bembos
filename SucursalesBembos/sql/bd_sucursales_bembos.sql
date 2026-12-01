-- base de datos del caso: sucursales de Bembos a nivel nacional
drop database if exists bd_sucursales_bembos;
create database bd_sucursales_bembos character set utf8mb4 collate utf8mb4_spanish_ci;
use bd_sucursales_bembos;

create table sucursal (
  idSucursal    int auto_increment primary key,
  nombre        varchar(60)  not null unique,
  region        varchar(30)  not null,
  provincia     varchar(50)  not null,
  distrito      varchar(50)  not null,
  direccion     varchar(150) not null,
  fechaRegistro datetime     not null,
  gerente       varchar(100) not null,
  dniGerente    char(8)      not null,
  estado        boolean      not null default true  -- true: abierto, false: cerrado
);
