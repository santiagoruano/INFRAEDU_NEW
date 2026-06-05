-- =====================================================================
-- Objeto: Package PKG_PROYECTO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_PROYECTO" AS

    PROCEDURE CREAR(
        P_NOMBRE_PROYECTO     IN VARCHAR2,
        P_ESTADO_PROYECTO     IN VARCHAR2,
        P_VIGENCIA_PROYECTO   IN NUMBER,
        P_MODALIDAD_PROYECTO  IN VARCHAR2,
        P_ALCANCE_PROYECTO    IN VARCHAR2,
        P_OBJETO_PROYECTO     IN VARCHAR2,
        P_VALOR_PROYECTO      IN NUMBER,
        P_OBSERVACIONES       IN VARCHAR2,
        P_SECTOR_ID           IN NUMBER,
        P_SECRETARIA_ID       IN NUMBER,
        P_ID_OUT              OUT NUMBER
    );

    PROCEDURE ACTUALIZAR(
        P_ID_PROYECTO         IN NUMBER,
        P_NOMBRE_PROYECTO     IN VARCHAR2,
        P_ESTADO_PROYECTO     IN VARCHAR2,
        P_VIGENCIA_PROYECTO   IN NUMBER,
        P_MODALIDAD_PROYECTO  IN VARCHAR2,
        P_ALCANCE_PROYECTO    IN VARCHAR2,
        P_OBJETO_PROYECTO     IN VARCHAR2,
        P_VALOR_PROYECTO      IN NUMBER,
        P_OBSERVACIONES       IN VARCHAR2,
        P_SECTOR_ID           IN NUMBER,
        P_SECRETARIA_ID       IN NUMBER
    );

    PROCEDURE ELIMINAR(
        P_ID_PROYECTO IN NUMBER
    );

    FUNCTION OBTENER(
        P_ID_PROYECTO IN NUMBER
    ) RETURN SYS_REFCURSOR;

    FUNCTION LISTAR RETURN SYS_REFCURSOR;

END PKG_PROYECTO;
/
