-- =====================================================================
-- Objeto: Trigger TRG_APP_ROL
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_APP_ROL" 
BEFORE INSERT ON APP_ROL 
FOR EACH ROW 
BEGIN 
    IF :NEW.ID_ROL IS NULL THEN 
        SELECT SEQ_APP_ROL.NEXTVAL INTO :NEW.ID_ROL FROM DUAL; 
    END IF; 
END; 
/

  ALTER TRIGGER "INFRAE"."TRG_APP_ROL" ENABLE;
