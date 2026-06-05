-- =====================================================================
-- Objeto: Table APP_USUARIO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

ALTER TABLE "INFRAE"."APP_USUARIO" ADD CONSTRAINT "FK_USUARIO_ROL" FOREIGN KEY ("ID_ROL")
	  REFERENCES "INFRAE"."APP_ROL" ("ID_ROL") ENABLE;
