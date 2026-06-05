-- =====================================================================
-- Objeto: Trigger TRG_BENEFICIARIO_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_BENEFICIARIO_BI" 
BEFORE INSERT ON INFRA_BENEFICIARIO
FOR EACH ROW
BEGIN
    IF :NEW.ID_BENEFICIARIO IS NULL THEN
        SELECT SEQ_BENEFICIARIO.NEXTVAL
        INTO :NEW.ID_BENEFICIARIO
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_BENEFICIARIO_BI" ENABLE;
