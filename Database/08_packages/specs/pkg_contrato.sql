-- =====================================================================
-- Objeto: Package PKG_CONTRATO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_CONTRATO" AS

    PROCEDURE CREAR(
        P_NUMERO_CONTRATO   IN VARCHAR2,
        P_PROCESO_CONTRATO  IN VARCHAR2,
        P_FECHA_FIRMA       IN DATE,
        P_PLAZO_MESES       IN NUMBER,
        P_FECHA_INICIO      IN DATE,
        P_VALOR_INICIAL     IN NUMBER,
        P_VALOR_ANTICIPO    IN NUMBER,
        P_AVANCE_FISICO     IN NUMBER,
        P_OBSERVACIONES     IN VARCHAR2,
        P_CONTRATISTA_ID    IN NUMBER,
        P_ID_OUT            OUT NUMBER
    );

    PROCEDURE ACTUALIZAR(
        P_ID_CONTRATO       IN NUMBER,
        P_NUMERO_CONTRATO   IN VARCHAR2,
        P_PROCESO_CONTRATO  IN VARCHAR2,
        P_FECHA_FIRMA       IN DATE,
        P_PLAZO_MESES       IN NUMBER,
        P_FECHA_INICIO      IN DATE,
        P_VALOR_INICIAL     IN NUMBER,
        P_VALOR_ANTICIPO    IN NUMBER,
        P_AVANCE_FISICO     IN NUMBER,
        P_OBSERVACIONES     IN VARCHAR2,
        P_CONTRATISTA_ID    IN NUMBER
    );

    PROCEDURE ELIMINAR(
        P_ID_CONTRATO IN NUMBER
    );

    FUNCTION OBTENER(
        P_ID_CONTRATO IN NUMBER
    ) RETURN SYS_REFCURSOR;

    FUNCTION LISTAR RETURN SYS_REFCURSOR;

END PKG_CONTRATO;
/
