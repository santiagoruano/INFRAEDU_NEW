-- =====================================================================
-- Objeto: Trigger TRG_ETNIA_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_ETNIA_BI" 
BEFORE INSERT ON INFRA_ETNIA
FOR EACH ROW
BEGIN
    IF :NEW.ID_ETNIA IS NULL THEN
        SELECT SEQ_ETNIA.NEXTVAL
        INTO :NEW.ID_ETNIA
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_ETNIA_BI" ENABLE;
