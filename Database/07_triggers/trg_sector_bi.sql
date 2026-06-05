-- =====================================================================
-- Objeto: Trigger TRG_SECTOR_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_SECTOR_BI" 
BEFORE INSERT ON INFRA_SECTOR
FOR EACH ROW
BEGIN
    IF :NEW.ID_SECTOR IS NULL THEN
        SELECT SEQ_SECTOR.NEXTVAL
        INTO :NEW.ID_SECTOR
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_SECTOR_BI" ENABLE;
