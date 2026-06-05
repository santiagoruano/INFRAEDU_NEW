-- =====================================================================
-- Objeto: Trigger TRG_SEDE_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_SEDE_BI" 
BEFORE INSERT ON INFRA_SEDE
FOR EACH ROW
BEGIN
    IF :NEW.ID_SEDE IS NULL THEN
        SELECT SEQ_SEDE.NEXTVAL
        INTO :NEW.ID_SEDE
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_SEDE_BI" ENABLE;
