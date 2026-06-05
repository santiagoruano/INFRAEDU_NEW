-- =====================================================================
-- Objeto: Trigger TRG_PROYECTO_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_PROYECTO_BI" 
BEFORE INSERT ON INFRA_PROYECTO
FOR EACH ROW
BEGIN
    IF :NEW.ID_PROYECTO IS NULL THEN
        SELECT SEQ_PROYECTO.NEXTVAL
        INTO :NEW.ID_PROYECTO
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_PROYECTO_BI" ENABLE;
