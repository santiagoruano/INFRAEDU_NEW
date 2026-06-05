-- =====================================================================
-- Objeto: Table MUNICIPIO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."MUNICIPIO" ADD CONSTRAINT "FK_MUN_DEP" FOREIGN KEY ("DEPARTAMENTO_ID")
	  REFERENCES "INFRAE"."INFRA_DEPARTAMENTO" ("ID_DEPARTAMENTO") ENABLE;
