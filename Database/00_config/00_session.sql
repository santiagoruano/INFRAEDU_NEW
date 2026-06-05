-- Configuracion de sesion para despliegue Oracle/SQL*Plus
SET DEFINE OFF;
SET SQLBLANKLINES ON;
SET SERVEROUTPUT ON;
WHENEVER SQLERROR EXIT SQL.SQLCODE;

-- Ajustar si el despliegue requiere conectarse con otro esquema:
-- ALTER SESSION SET CURRENT_SCHEMA = INFRAE;
