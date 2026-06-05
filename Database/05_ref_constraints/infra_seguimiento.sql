-- =====================================================================
-- Objeto: Table INFRA_SEGUIMIENTO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_SEGUIMIENTO" ADD CONSTRAINT "FK_SEG_CON" FOREIGN KEY ("CONTRATO_ID")
	  REFERENCES "INFRAE"."INFRA_CONTRATO" ("ID_CONTRATO") ENABLE;
