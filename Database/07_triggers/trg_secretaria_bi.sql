-- =====================================================================
-- Objeto: Trigger TRG_SECRETARIA_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_SECRETARIA_BI" 
BEFORE INSERT ON INFRA_SECRETARIA
FOR EACH ROW
BEGIN
    IF :NEW.ID_SECRETARIA IS NULL THEN
        SELECT SEQ_SECRETARIA.NEXTVAL
        INTO :NEW.ID_SECRETARIA
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_SECRETARIA_BI" ENABLE;
