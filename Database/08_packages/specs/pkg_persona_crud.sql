-- =====================================================================
-- Objeto: Package PKG_PERSONA_CRUD
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_PERSONA_CRUD" AS
    PROCEDURE INSERTAR(
        P_NOMBRE IN VARCHAR2,
        P_TIPO_DOC IN VARCHAR2,
        P_NUM_DOC IN VARCHAR2,
        P_TIPO_PERSONA IN VARCHAR2,
        P_TELEFONO IN VARCHAR2,
        P_CORREO IN VARCHAR2,
        P_ID_OUT OUT NUMBER
    );

    FUNCTION OBTENER(P_ID NUMBER) RETURN SYS_REFCURSOR;
END;
/
