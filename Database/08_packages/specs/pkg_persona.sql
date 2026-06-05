-- =====================================================================
-- Objeto: Package PKG_PERSONA
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_PERSONA" AS

    PROCEDURE CREAR(
        P_NOMBRE           IN VARCHAR2,
        P_TIPO_DOCUMENTO   IN VARCHAR2,
        P_NUMERO_DOCUMENTO IN VARCHAR2,
        P_TIPO_PERSONA     IN VARCHAR2,
        P_TELEFONO         IN VARCHAR2,
        P_CORREO           IN VARCHAR2,
        P_DIRECCION        IN VARCHAR2,
        P_ID_OUT           OUT NUMBER
    );

    PROCEDURE ACTUALIZAR(
        P_ID_PERSONA       IN NUMBER,
        P_NOMBRE           IN VARCHAR2,
        P_TIPO_DOCUMENTO   IN VARCHAR2,
        P_NUMERO_DOCUMENTO IN VARCHAR2,
        P_TIPO_PERSONA     IN VARCHAR2,
        P_TELEFONO         IN VARCHAR2,
        P_CORREO           IN VARCHAR2,
        P_DIRECCION        IN VARCHAR2
    );

    PROCEDURE ELIMINAR(
        P_ID_PERSONA IN NUMBER
    );

    FUNCTION LISTAR RETURN SYS_REFCURSOR;
    FUNCTION OBTENER(P_ID_PERSONA IN NUMBER) RETURN SYS_REFCURSOR;

END PKG_PERSONA;
/
