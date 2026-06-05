-- =====================================================================
-- Objeto: Trigger TRG_RP_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_RP_BI" 
BEFORE INSERT ON INFRA_RP
FOR EACH ROW
BEGIN
    IF :NEW.ID_RP IS NULL THEN
        SELECT SEQ_RP.NEXTVAL
        INTO :NEW.ID_RP
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_RP_BI" ENABLE;
