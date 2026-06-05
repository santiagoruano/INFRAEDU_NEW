-- =====================================================================
-- Objeto: Trigger TRG_ESTADO_PROYECTO_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_ESTADO_PROYECTO_BI" 
BEFORE INSERT ON INFRA_ESTADO_PROYECTO
FOR EACH ROW
BEGIN
    IF :NEW.ID_ESTADO IS NULL THEN
        SELECT SEQ_ESTADO_PROYECTO.NEXTVAL
        INTO :NEW.ID_ESTADO
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_ESTADO_PROYECTO_BI" ENABLE;
