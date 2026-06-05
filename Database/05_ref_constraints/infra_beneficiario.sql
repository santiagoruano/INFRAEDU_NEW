-- =====================================================================
-- Objeto: Table INFRA_BENEFICIARIO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_BENEFICIARIO" ADD CONSTRAINT "FK_I_BEN_ETN" FOREIGN KEY ("ETNIA_ID")
	  REFERENCES "INFRAE"."INFRA_ETNIA" ("ID_ETNIA") ENABLE;

  ALTER TABLE "INFRAE"."INFRA_BENEFICIARIO" ADD CONSTRAINT "FK_I_BEN_PROY" FOREIGN KEY ("PROYECTO_ID")
	  REFERENCES "INFRAE"."INFRA_PROYECTO" ("ID_PROYECTO") ENABLE;
