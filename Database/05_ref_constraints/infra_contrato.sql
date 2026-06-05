-- =====================================================================
-- Objeto: Table INFRA_CONTRATO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_CONTRATO" ADD CONSTRAINT "FK_CONTRATO_PROYECTO" FOREIGN KEY ("PROYECTO_ID")
	  REFERENCES "INFRAE"."INFRA_PROYECTO" ("ID_PROYECTO") ENABLE;

  ALTER TABLE "INFRAE"."INFRA_CONTRATO" ADD CONSTRAINT "FK_CON_PERSONA" FOREIGN KEY ("CONTRATISTA_ID")
	  REFERENCES "INFRAE"."INFRA_PERSONA" ("ID_PERSONA") ENABLE;
