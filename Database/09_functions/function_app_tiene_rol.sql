-- =====================================================================
-- Objeto: Function APP_TIENE_ROL
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE FUNCTION "INFRAE"."APP_TIENE_ROL" ( 
    P_USUARIO IN VARCHAR2, 
    P_ROL     IN VARCHAR2 
) RETURN BOOLEAN 
IS 
    V_COUNT NUMBER; 
BEGIN 
    SELECT COUNT(*) 
    INTO V_COUNT 
    FROM APP_USUARIO U 
    JOIN APP_USUARIO_ROL UR ON UR.USUARIO_ID = U.ID_USUARIO 
    JOIN APP_ROL R ON R.ID_ROL = UR.ROL_ID 
    WHERE UPPER(U.USUARIO) = UPPER(P_USUARIO) 
      AND R.NOMBRE_ROL = P_ROL 
      AND U.ESTADO = 'ACTIVO'; 
 
    RETURN V_COUNT > 0; 
END;
/
