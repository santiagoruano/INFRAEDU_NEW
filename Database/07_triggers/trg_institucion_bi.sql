-- =====================================================================
-- Objeto: Trigger TRG_INSTITUCION_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_INSTITUCION_BI" 
BEFORE INSERT ON INSTITUCION
FOR EACH ROW
BEGIN
    IF :NEW.ID_INSTITUCION IS NULL THEN
        SELECT SEQ_INSTITUCION.NEXTVAL
        INTO :NEW.ID_INSTITUCION
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_INSTITUCION_BI" ENABLE;
