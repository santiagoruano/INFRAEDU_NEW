-- =====================================================================
-- Objeto: Trigger TRG_CDP_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_CDP_BI" 
BEFORE INSERT ON INFRA_CDP
FOR EACH ROW
BEGIN
    IF :NEW.ID_CDP IS NULL THEN
        SELECT SEQ_CDP.NEXTVAL
        INTO :NEW.ID_CDP
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_CDP_BI" ENABLE;
