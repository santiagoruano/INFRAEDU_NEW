-- =====================================================================
-- Objeto: Trigger TRG_PERSONA_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_PERSONA_BI" 
BEFORE INSERT ON INFRA_PERSONA
FOR EACH ROW
BEGIN
    IF :NEW.ID_PERSONA IS NULL THEN
        SELECT SEQ_PERSONA.NEXTVAL
        INTO :NEW.ID_PERSONA
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_PERSONA_BI" ENABLE;
