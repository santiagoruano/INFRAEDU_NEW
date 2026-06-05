-- =====================================================================
-- Objeto: Trigger TRG_APP_USUARIO_ROL
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_APP_USUARIO_ROL" 
BEFORE INSERT ON APP_USUARIO_ROL 
FOR EACH ROW 
BEGIN 
    IF :NEW.ID_USUARIO_ROL IS NULL THEN 
        SELECT SEQ_APP_USUARIO_ROL.NEXTVAL INTO :NEW.ID_USUARIO_ROL FROM DUAL; 
    END IF; 
END; 
/

  ALTER TRIGGER "INFRAE"."TRG_APP_USUARIO_ROL" ENABLE;
