-- =====================================================================
-- Objeto: Table INFRA_PROYECTO_SEDE
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."INFRA_PROYECTO_SEDE" ADD CONSTRAINT "FK_I_PS_PROY" FOREIGN KEY ("PROYECTO_ID")
	  REFERENCES "INFRAE"."INFRA_PROYECTO" ("ID_PROYECTO") ENABLE;

  ALTER TABLE "INFRAE"."INFRA_PROYECTO_SEDE" ADD CONSTRAINT "FK_I_PS_SEDE" FOREIGN KEY ("SEDE_ID")
	  REFERENCES "INFRAE"."INFRA_SEDE" ("ID_SEDE") ENABLE;
