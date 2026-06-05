-- =====================================================================
-- Objeto: Trigger TRG_PROY_SEDE_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_PROY_SEDE_BI" 
BEFORE INSERT ON INFRA_PROYECTO_SEDE
FOR EACH ROW
BEGIN
    IF :NEW.ID_PROY_SEDE IS NULL THEN
        SELECT SEQ_PROY_SEDE.NEXTVAL
        INTO :NEW.ID_PROY_SEDE
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_PROY_SEDE_BI" ENABLE;
