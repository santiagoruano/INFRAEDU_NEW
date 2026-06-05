-- =====================================================================
-- Objeto: Package Body PKG_RP
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_RP" AS

    PROCEDURE CREAR(
        P_NUMERO   IN VARCHAR2,
        P_FECHA    IN DATE,
        P_VALOR    IN NUMBER,
        P_CDP_ID   IN NUMBER,
        P_ID_OUT   OUT NUMBER
    ) IS
        V_EXISTE_CDP    NUMBER;
        V_EXISTE_NUMERO NUMBER;
    BEGIN
        IF P_VALOR <= 0 THEN
            RAISE_APPLICATION_ERROR(-20300, 'El valor del RP debe ser mayor que cero');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_CDP
        FROM INFRA_CDP
        WHERE ID_CDP = P_CDP_ID;

        IF V_EXISTE_CDP = 0 THEN
            RAISE_APPLICATION_ERROR(-20301, 'El CDP asociado no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_NUMERO
        FROM INFRA_RP
        WHERE NUMERO = P_NUMERO;

        IF V_EXISTE_NUMERO > 0 THEN
            RAISE_APPLICATION_ERROR(-20302, 'Ya existe un RP con ese numero');
        END IF;

        SELECT SEQ_RP.NEXTVAL
        INTO P_ID_OUT
        FROM DUAL;

        INSERT INTO INFRA_RP(
            ID_RP,
            NUMERO,
            FECHA,
            VALOR,
            CDP_ID
        )
        VALUES(
            P_ID_OUT,
            P_NUMERO,
            P_FECHA,
            P_VALOR,
            P_CDP_ID
        );
    END CREAR;

    PROCEDURE ACTUALIZAR(
        P_ID_RP    IN NUMBER,
        P_NUMERO   IN VARCHAR2,
        P_FECHA    IN DATE,
        P_VALOR    IN NUMBER,
        P_CDP_ID   IN NUMBER
    ) IS
        V_EXISTE_RP     NUMBER;
        V_EXISTE_CDP    NUMBER;
        V_EXISTE_NUMERO NUMBER;
    BEGIN
        IF P_VALOR <= 0 THEN
            RAISE_APPLICATION_ERROR(-20303, 'El valor del RP debe ser mayor que cero');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_RP
        FROM INFRA_RP
        WHERE ID_RP = P_ID_RP;

        IF V_EXISTE_RP = 0 THEN
            RAISE_APPLICATION_ERROR(-20304, 'El RP no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_CDP
        FROM INFRA_CDP
        WHERE ID_CDP = P_CDP_ID;

        IF V_EXISTE_CDP = 0 THEN
            RAISE_APPLICATION_ERROR(-20305, 'El CDP asociado no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_NUMERO
        FROM INFRA_RP
        WHERE NUMERO = P_NUMERO
          AND ID_RP <> P_ID_RP;

        IF V_EXISTE_NUMERO > 0 THEN
            RAISE_APPLICATION_ERROR(-20306, 'Ya existe otro RP con ese numero');
        END IF;

        UPDATE INFRA_RP
        SET NUMERO = P_NUMERO,
            FECHA  = P_FECHA,
            VALOR  = P_VALOR,
            CDP_ID = P_CDP_ID
        WHERE ID_RP = P_ID_RP;
    END ACTUALIZAR;

    PROCEDURE ELIMINAR(
        P_ID_RP IN NUMBER
    ) IS
        V_EXISTE_RP NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_EXISTE_RP
        FROM INFRA_RP
        WHERE ID_RP = P_ID_RP;

        IF V_EXISTE_RP = 0 THEN
            RAISE_APPLICATION_ERROR(-20307, 'El RP no existe');
        END IF;

        DELETE FROM INFRA_RP
        WHERE ID_RP = P_ID_RP;
    END ELIMINAR;

    FUNCTION OBTENER(
        P_ID_RP IN NUMBER
    ) RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT R.ID_RP,
                   R.NUMERO,
                   R.FECHA,
                   R.VALOR,
                   R.CDP_ID,
                   C.NUMERO AS NUMERO_CDP
            FROM INFRA_RP R
            LEFT JOIN INFRA_CDP C
              ON C.ID_CDP = R.CDP_ID
            WHERE R.ID_RP = P_ID_RP;

        RETURN C;
    END OBTENER;

    FUNCTION LISTAR RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT R.ID_RP,
                   R.NUMERO,
                   R.FECHA,
                   R.VALOR,
                   R.CDP_ID,
                   C.NUMERO AS NUMERO_CDP
            FROM INFRA_RP R
            LEFT JOIN INFRA_CDP C
              ON C.ID_CDP = R.CDP_ID
            ORDER BY R.ID_RP;

        RETURN C;
    END LISTAR;

END PKG_RP;
/
