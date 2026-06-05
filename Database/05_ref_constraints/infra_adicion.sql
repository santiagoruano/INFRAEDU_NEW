-- =====================================================================
-- Objeto: Table INFRA_ADICION
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_ADICION" ADD CONSTRAINT "FK_I_ADI_CON" FOREIGN KEY ("CONTRATO_ID")
	  REFERENCES "INFRAE"."INFRA_CONTRATO" ("ID_CONTRATO") ENABLE;
