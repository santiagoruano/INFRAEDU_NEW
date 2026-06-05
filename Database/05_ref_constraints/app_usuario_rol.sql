-- =====================================================================
-- Objeto: Table APP_USUARIO_ROL
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."APP_USUARIO_ROL" ADD CONSTRAINT "FK_APP_UR_ROL" FOREIGN KEY ("ROL_ID")
	  REFERENCES "INFRAE"."APP_ROL" ("ID_ROL") ENABLE;

  ALTER TABLE "INFRAE"."APP_USUARIO_ROL" ADD CONSTRAINT "FK_APP_UR_USUARIO" FOREIGN KEY ("USUARIO_ID")
	  REFERENCES "INFRAE"."APP_USUARIO" ("ID_USUARIO") ENABLE;
