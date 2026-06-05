-- =====================================================================
-- Objeto: Function APP_LOGIN
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE FUNCTION "INFRAE"."APP_LOGIN" (
    P_USERNAME IN VARCHAR2,
    P_PASSWORD IN VARCHAR2
) RETURN BOOLEAN
IS
    V_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_COUNT
    FROM APP_USUARIO
    WHERE UPPER(USUARIO) = UPPER(P_USERNAME)
      AND CLAVE = RAWTOHEX(DBMS_CRYPTO.HASH(UTL_RAW.CAST_TO_RAW(P_PASSWORD), 2))
      AND ESTADO = 'ACTIVO';

    IF V_COUNT > 0 THEN
        APEX_CUSTOM_AUTH.SET_USER(UPPER(P_USERNAME));
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
/
