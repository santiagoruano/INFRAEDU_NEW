-- =====================================================================
-- Objeto: Table INFRA_COMPROBANTE_EGRESO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_COMPROBANTE_EGRESO" ADD CONSTRAINT "FK_CE_RP" FOREIGN KEY ("RP_ID")
	  REFERENCES "INFRAE"."INFRA_RP" ("ID_RP") ENABLE;
