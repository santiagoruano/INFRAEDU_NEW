-- =====================================================================
-- Objeto: Trigger BI_INFRA_ADICION
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."BI_INFRA_ADICION" 
BEFORE INSERT ON INFRA_ADICION
FOR EACH ROW
BEGIN
    IF :NEW.ID_ADICION IS NULL THEN
        SELECT SEQ_INFRA_ADICION.NEXTVAL
        INTO :NEW.ID_ADICION
        FROM DUAL;
    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."BI_INFRA_ADICION" ENABLE;
