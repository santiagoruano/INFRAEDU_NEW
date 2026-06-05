-- =====================================================================
-- Objeto: Trigger TRG_CONTRATO_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_CONTRATO_BI" 
BEFORE INSERT ON INFRA_CONTRATO
FOR EACH ROW
BEGIN
    IF :NEW.ID_CONTRATO IS NULL THEN
        SELECT SEQ_CONTRATO.NEXTVAL
        INTO :NEW.ID_CONTRATO
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_CONTRATO_BI" ENABLE;
