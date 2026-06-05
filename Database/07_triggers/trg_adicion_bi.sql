-- =====================================================================
-- Objeto: Trigger TRG_ADICION_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_ADICION_BI" 
BEFORE INSERT ON INFRA_ADICION
FOR EACH ROW
BEGIN
    IF :NEW.ID_ADICION IS NULL THEN
        SELECT SEQ_ADICION.NEXTVAL
        INTO :NEW.ID_ADICION
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_ADICION_BI" ENABLE;
