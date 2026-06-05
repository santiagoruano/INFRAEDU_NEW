-- =====================================================================
-- Objeto: Trigger TRG_APP_USUARIO_CLAVE
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE TRIGGER "INFRAE"."TRG_APP_USUARIO_CLAVE" 
BEFORE INSERT OR UPDATE ON APP_USUARIO
FOR EACH ROW
BEGIN
    IF :NEW.CLAVE IS NOT NULL THEN

        IF LENGTH(:NEW.CLAVE) < 40 THEN

            :NEW.CLAVE :=
                RAWTOHEX(
                    DBMS_CRYPTO.HASH(
                        UTL_RAW.CAST_TO_RAW(:NEW.CLAVE),
                        2
                    )
                );

        END IF;

    END IF;
END;
/

  ALTER TRIGGER "INFRAE"."TRG_APP_USUARIO_CLAVE" ENABLE;
