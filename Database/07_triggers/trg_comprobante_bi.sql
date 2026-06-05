-- =====================================================================
-- Objeto: Trigger TRG_COMPROBANTE_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_COMPROBANTE_BI" 
BEFORE INSERT ON INFRA_COMPROBANTE_EGRESO
FOR EACH ROW
BEGIN
    IF :NEW.ID_COMPROBANTE IS NULL THEN
        SELECT SEQ_COMPROBANTE.NEXTVAL
        INTO :NEW.ID_COMPROBANTE
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_COMPROBANTE_BI" ENABLE;
