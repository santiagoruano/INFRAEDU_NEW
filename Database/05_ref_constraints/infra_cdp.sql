-- =====================================================================
-- Objeto: Table INFRA_CDP
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_CDP" ADD CONSTRAINT "FK_CDP_CONTRATO" FOREIGN KEY ("CONTRATO_ID")
	  REFERENCES "INFRAE"."INFRA_CONTRATO" ("ID_CONTRATO") ENABLE;

  ALTER TABLE "INFRAE"."INFRA_CDP" ADD CONSTRAINT "FK_CDP_PROYECTO" FOREIGN KEY ("PROYECTO_ID")
	  REFERENCES "INFRAE"."INFRA_PROYECTO" ("ID_PROYECTO") ENABLE;
