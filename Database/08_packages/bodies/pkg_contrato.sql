-- =====================================================================
-- Objeto: Package Body PKG_CONTRATO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_CONTRATO" AS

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
    ) IS
        V_EXISTE NUMBER;
        V_FECHA_FIN DATE;
    BEGIN
        IF PKG_UTIL.EXISTE_PERSONA(P_CONTRATISTA_ID) = 0 THEN
            RAISE_APPLICATION_ERROR(-20021, 'El contratista no existe');
        END IF;

        IF P_VALOR_ANTICIPO > P_VALOR_INICIAL THEN
            RAISE_APPLICATION_ERROR(-20022, 'El anticipo no puede ser mayor al valor inicial');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE
        FROM INFRA_CONTRATO
        WHERE NUMERO_CONTRATO = P_NUMERO_CONTRATO;

        IF V_EXISTE > 0 THEN
            RAISE_APPLICATION_ERROR(-20023, 'El numero de contrato ya existe');
        END IF;

        V_FECHA_FIN := ADD_MONTHS(P_FECHA_INICIO, P_PLAZO_MESES);

        SELECT SEQ_CONTRATO.NEXTVAL
        INTO P_ID_OUT
        FROM DUAL;

        INSERT INTO INFRA_CONTRATO(
            ID_CONTRATO,
            NUMERO_CONTRATO,
            PROCESO_CONTRATO,
            FECHA_FIRMA,
            PLAZO_MESES,
            FECHA_INICIO,
            FECHA_TERMINACION,
            VALOR_INICIAL,
            VALOR_ANTICIPO,
            AVANCE_FISICO,
            OBSERVACIONES,
            CONTRATISTA_ID
        ) VALUES (
            P_ID_OUT,
            P_NUMERO_CONTRATO,
            P_PROCESO_CONTRATO,
            P_FECHA_FIRMA,
            P_PLAZO_MESES,
            P_FECHA_INICIO,
            V_FECHA_FIN,
            P_VALOR_INICIAL,
            P_VALOR_ANTICIPO,
            P_AVANCE_FISICO,
            P_OBSERVACIONES,
            P_CONTRATISTA_ID
        );
    END CREAR;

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
    ) IS
        V_EXISTE NUMBER;
        V_FECHA_FIN DATE;
    BEGIN
        IF PKG_UTIL.EXISTE_CONTRATO(P_ID_CONTRATO) = 0 THEN
            RAISE_APPLICATION_ERROR(-20024, 'El contrato no existe');
        END IF;

        IF PKG_UTIL.EXISTE_PERSONA(P_CONTRATISTA_ID) = 0 THEN
            RAISE_APPLICATION_ERROR(-20025, 'El contratista no existe');
        END IF;

        IF P_VALOR_ANTICIPO > P_VALOR_INICIAL THEN
            RAISE_APPLICATION_ERROR(-20026, 'El anticipo no puede ser mayor al valor inicial');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE
        FROM INFRA_CONTRATO
        WHERE NUMERO_CONTRATO = P_NUMERO_CONTRATO
          AND ID_CONTRATO <> P_ID_CONTRATO;

        IF V_EXISTE > 0 THEN
            RAISE_APPLICATION_ERROR(-20027, 'Otro contrato ya tiene ese numero');
        END IF;

        V_FECHA_FIN := ADD_MONTHS(P_FECHA_INICIO, P_PLAZO_MESES);

        UPDATE INFRA_CONTRATO
        SET NUMERO_CONTRATO   = P_NUMERO_CONTRATO,
            PROCESO_CONTRATO  = P_PROCESO_CONTRATO,
            FECHA_FIRMA       = P_FECHA_FIRMA,
            PLAZO_MESES       = P_PLAZO_MESES,
            FECHA_INICIO      = P_FECHA_INICIO,
            FECHA_TERMINACION = V_FECHA_FIN,
            VALOR_INICIAL     = P_VALOR_INICIAL,
            VALOR_ANTICIPO    = P_VALOR_ANTICIPO,
            AVANCE_FISICO     = P_AVANCE_FISICO,
            OBSERVACIONES     = P_OBSERVACIONES,
            CONTRATISTA_ID    = P_CONTRATISTA_ID
        WHERE ID_CONTRATO = P_ID_CONTRATO;
    END ACTUALIZAR;

    PROCEDURE ELIMINAR(
        P_ID_CONTRATO IN NUMBER
    ) IS
    BEGIN
        IF PKG_UTIL.EXISTE_CONTRATO(P_ID_CONTRATO) = 0 THEN
            RAISE_APPLICATION_ERROR(-20028, 'El contrato no existe');
        END IF;

        DELETE FROM INFRA_CONTRATO
        WHERE ID_CONTRATO = P_ID_CONTRATO;
    END ELIMINAR;

    FUNCTION OBTENER(
        P_ID_CONTRATO IN NUMBER
    ) RETURN SYS_REFCURSOR IS
        V_CURSOR SYS_REFCURSOR;
    BEGIN
        OPEN V_CURSOR FOR
            SELECT C.ID_CONTRATO,
                   C.NUMERO_CONTRATO,
                   C.PROCESO_CONTRATO,
                   C.FECHA_FIRMA,
                   C.PLAZO_MESES,
                   C.FECHA_INICIO,
                   C.FECHA_TERMINACION,
                   C.VALOR_INICIAL,
                   C.VALOR_ANTICIPO,
                   C.AVANCE_FISICO,
                   C.OBSERVACIONES,
                   C.CONTRATISTA_ID,
                   P.NOMBRE AS NOMBRE_CONTRATISTA
            FROM INFRA_CONTRATO C
            LEFT JOIN INFRA_PERSONA P
              ON P.ID_PERSONA = C.CONTRATISTA_ID
            WHERE C.ID_CONTRATO = P_ID_CONTRATO;

        RETURN V_CURSOR;
    END OBTENER;

    FUNCTION LISTAR RETURN SYS_REFCURSOR IS
        V_CURSOR SYS_REFCURSOR;
    BEGIN
        OPEN V_CURSOR FOR
            SELECT C.ID_CONTRATO,
                   C.NUMERO_CONTRATO,
                   C.PROCESO_CONTRATO,
                   C.FECHA_FIRMA,
                   C.FECHA_INICIO,
                   C.FECHA_TERMINACION,
                   C.VALOR_INICIAL,
                   C.VALOR_ANTICIPO,
                   C.AVANCE_FISICO,
                   P.NOMBRE AS NOMBRE_CONTRATISTA
            FROM INFRA_CONTRATO C
            LEFT JOIN INFRA_PERSONA P
              ON P.ID_PERSONA = C.CONTRATISTA_ID
            ORDER BY C.ID_CONTRATO DESC;

        RETURN V_CURSOR;
    END LISTAR;

END PKG_CONTRATO;
/
