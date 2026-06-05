-- =====================================================================
-- Objeto: Trigger TRG_SEGUIMIENTO_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_SEGUIMIENTO_BI" 
BEFORE INSERT ON INFRA_SEGUIMIENTO
FOR EACH ROW
BEGIN
    IF :NEW.ID_SEGUIMIENTO IS NULL THEN
        SELECT SEQ_SEGUIMIENTO.NEXTVAL
        INTO :NEW.ID_SEGUIMIENTO
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_SEGUIMIENTO_BI" ENABLE;
