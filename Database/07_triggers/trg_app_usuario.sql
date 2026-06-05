-- =====================================================================
-- Objeto: Trigger TRG_APP_USUARIO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_APP_USUARIO" 
BEFORE INSERT ON APP_USUARIO 
FOR EACH ROW 
BEGIN 
    IF :NEW.ID_USUARIO IS NULL THEN 
        SELECT SEQ_APP_USUARIO.NEXTVAL INTO :NEW.ID_USUARIO FROM DUAL; 
    END IF; 
END; 
/

  ALTER TRIGGER "INFRAE"."TRG_APP_USUARIO" ENABLE;
