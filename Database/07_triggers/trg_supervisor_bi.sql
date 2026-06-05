-- =====================================================================
-- Objeto: Trigger TRG_SUPERVISOR_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_SUPERVISOR_BI" 
BEFORE INSERT ON INFRA_SUPERVISOR
FOR EACH ROW
BEGIN
    IF :NEW.ID_SUPERVISOR IS NULL THEN
        SELECT SEQ_SUPERVISOR.NEXTVAL
        INTO :NEW.ID_SUPERVISOR
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_SUPERVISOR_BI" ENABLE;
