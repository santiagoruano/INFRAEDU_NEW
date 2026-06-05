-- =====================================================================
-- Objeto: Function AUTENTICAR_USUARIO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE FUNCTION "INFRAE"."AUTENTICAR_USUARIO" (
    p_username IN VARCHAR2,
    p_password IN VARCHAR2
) RETURN BOOLEAN
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM APP_USUARIO
    WHERE UPPER(USUARIO) = UPPER(p_username)
      AND CLAVE = RAWTOHEX(DBMS_CRYPTO.HASH(UTL_RAW.CAST_TO_RAW(p_password), 2))
      AND ESTADO = 'ACTIVO';

    RETURN v_count > 0;
END;
/
