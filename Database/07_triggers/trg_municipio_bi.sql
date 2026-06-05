-- =====================================================================
-- Objeto: Trigger TRG_MUNICIPIO_BI
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_MUNICIPIO_BI" 
BEFORE INSERT ON MUNICIPIO
FOR EACH ROW
BEGIN
    IF :NEW.ID_MUNICIPIO IS NULL THEN
        SELECT SEQ_MUNICIPIO.NEXTVAL
        INTO :NEW.ID_MUNICIPIO
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_MUNICIPIO_BI" ENABLE;
