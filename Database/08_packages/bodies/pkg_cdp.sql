-- =====================================================================
-- Objeto: Package Body PKG_CDP
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_CDP" AS

    PROCEDURE CREAR(
        P_NUMERO       IN VARCHAR2,
        P_FECHA        IN DATE,
        P_VALOR        IN NUMBER,
        P_CONTRATO_ID  IN NUMBER,
        P_ID_OUT       OUT NUMBER
    ) IS
        V_EXISTE_CONTRATO NUMBER;
        V_EXISTE_NUMERO   NUMBER;
    BEGIN
        IF P_VALOR <= 0 THEN
            RAISE_APPLICATION_ERROR(-20200, 'El valor del CDP debe ser mayor que cero');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_CONTRATO
        FROM INFRA_CONTRATO
        WHERE ID_CONTRATO = P_CONTRATO_ID;

        IF V_EXISTE_CONTRATO = 0 THEN
            RAISE_APPLICATION_ERROR(-20201, 'El contrato asociado no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_NUMERO
        FROM INFRA_CDP
        WHERE NUMERO = P_NUMERO;

        IF V_EXISTE_NUMERO > 0 THEN
            RAISE_APPLICATION_ERROR(-20202, 'Ya existe un CDP con ese numero');
        END IF;

        SELECT SEQ_CDP.NEXTVAL
        INTO P_ID_OUT
        FROM DUAL;

        INSERT INTO INFRA_CDP(
            ID_CDP,
            NUMERO,
            FECHA,
            VALOR,
            CONTRATO_ID
        )
        VALUES(
            P_ID_OUT,
            P_NUMERO,
            P_FECHA,
            P_VALOR,
            P_CONTRATO_ID
        );
    END CREAR;

    PROCEDURE ACTUALIZAR(
        P_ID_CDP       IN NUMBER,
        P_NUMERO       IN VARCHAR2,
        P_FECHA        IN DATE,
        P_VALOR        IN NUMBER,
        P_CONTRATO_ID  IN NUMBER
    ) IS
        V_EXISTE_CDP      NUMBER;
        V_EXISTE_CONTRATO NUMBER;
        V_EXISTE_NUMERO   NUMBER;
    BEGIN
        IF P_VALOR <= 0 THEN
            RAISE_APPLICATION_ERROR(-20203, 'El valor del CDP debe ser mayor que cero');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_CDP
        FROM INFRA_CDP
        WHERE ID_CDP = P_ID_CDP;

        IF V_EXISTE_CDP = 0 THEN
            RAISE_APPLICATION_ERROR(-20204, 'El CDP no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_CONTRATO
        FROM INFRA_CONTRATO
        WHERE ID_CONTRATO = P_CONTRATO_ID;

        IF V_EXISTE_CONTRATO = 0 THEN
            RAISE_APPLICATION_ERROR(-20205, 'El contrato asociado no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_NUMERO
        FROM INFRA_CDP
        WHERE NUMERO = P_NUMERO
          AND ID_CDP <> P_ID_CDP;

        IF V_EXISTE_NUMERO > 0 THEN
            RAISE_APPLICATION_ERROR(-20206, 'Ya existe otro CDP con ese numero');
        END IF;

        UPDATE INFRA_CDP
        SET NUMERO      = P_NUMERO,
            FECHA       = P_FECHA,
            VALOR       = P_VALOR,
            CONTRATO_ID = P_CONTRATO_ID
        WHERE ID_CDP = P_ID_CDP;
    END ACTUALIZAR;

    PROCEDURE ELIMINAR(
        P_ID_CDP IN NUMBER
    ) IS
        V_EXISTE_CDP NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_EXISTE_CDP
        FROM INFRA_CDP
        WHERE ID_CDP = P_ID_CDP;

        IF V_EXISTE_CDP = 0 THEN
            RAISE_APPLICATION_ERROR(-20207, 'El CDP no existe');
        END IF;

        DELETE FROM INFRA_CDP
        WHERE ID_CDP = P_ID_CDP;
    END ELIMINAR;

    FUNCTION OBTENER(
        P_ID_CDP IN NUMBER
    ) RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT C.ID_CDP,
                   C.NUMERO,
                   C.FECHA,
                   C.VALOR,
                   C.CONTRATO_ID,
                   CT.NUMERO_CONTRATO
            FROM INFRA_CDP C
            LEFT JOIN INFRA_CONTRATO CT
              ON CT.ID_CONTRATO = C.CONTRATO_ID
            WHERE C.ID_CDP = P_ID_CDP;

        RETURN C;
    END OBTENER;

    FUNCTION LISTAR RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT C.ID_CDP,
                   C.NUMERO,
                   C.FECHA,
                   C.VALOR,
                   C.CONTRATO_ID,
                   CT.NUMERO_CONTRATO
            FROM INFRA_CDP C
            LEFT JOIN INFRA_CONTRATO CT
              ON CT.ID_CONTRATO = C.CONTRATO_ID
            ORDER BY C.ID_CDP;

        RETURN C;
    END LISTAR;

END PKG_CDP;
/
