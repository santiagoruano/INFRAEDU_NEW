-- =====================================================================
-- Objeto: Table INFRA_SEDE
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_SEDE" ADD CONSTRAINT "FK_I_SEDE_INST" FOREIGN KEY ("INSTITUCION_ID")
	  REFERENCES "INFRAE"."INSTITUCION" ("ID_INSTITUCION") ENABLE;
