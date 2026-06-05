-- =====================================================================
-- Objeto: Table INFRA_RP
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_RP" ADD CONSTRAINT "FK_RP_CDP" FOREIGN KEY ("CDP_ID")
	  REFERENCES "INFRAE"."INFRA_CDP" ("ID_CDP") ENABLE;

  ALTER TABLE "INFRAE"."INFRA_RP" ADD CONSTRAINT "FK_RP_CONTRATO" FOREIGN KEY ("CONTRATO_ID")
	  REFERENCES "INFRAE"."INFRA_CONTRATO" ("ID_CONTRATO") ENABLE;
