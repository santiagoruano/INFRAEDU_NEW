-- =====================================================================
-- Objeto: Table INSTITUCION
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INSTITUCION" ADD CONSTRAINT "FK_I_INST_MUN" FOREIGN KEY ("MUNICIPIO_ID")
	  REFERENCES "INFRAE"."MUNICIPIO" ("ID_MUNICIPIO") ENABLE;
