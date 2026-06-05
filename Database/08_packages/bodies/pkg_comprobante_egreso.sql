-- =====================================================================
-- Objeto: Package Body PKG_COMPROBANTE_EGRESO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_COMPROBANTE_EGRESO" AS

    PROCEDURE CREAR(
        P_NUMERO   IN VARCHAR2,
        P_FECHA    IN DATE,
        P_VALOR    IN NUMBER,
        P_RP_ID    IN NUMBER,
        P_ID_OUT   OUT NUMBER
    ) IS
        V_EXISTE_RP     NUMBER;
        V_EXISTE_NUMERO NUMBER;
    BEGIN
        IF P_VALOR <= 0 THEN
            RAISE_APPLICATION_ERROR(-20400, 'El valor del comprobante debe ser mayor que cero');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_RP
        FROM INFRA_RP
        WHERE ID_RP = P_RP_ID;

        IF V_EXISTE_RP = 0 THEN
            RAISE_APPLICATION_ERROR(-20401, 'El RP asociado no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_NUMERO
        FROM INFRA_COMPROBANTE_EGRESO
        WHERE NUMERO = P_NUMERO;

        IF V_EXISTE_NUMERO > 0 THEN
            RAISE_APPLICATION_ERROR(-20402, 'Ya existe un comprobante con ese numero');
        END IF;

        SELECT SEQ_COMPROBANTE.NEXTVAL
        INTO P_ID_OUT
        FROM DUAL;

        INSERT INTO INFRA_COMPROBANTE_EGRESO(
            ID_COMPROBANTE,
            NUMERO,
            FECHA,
            VALOR,
            RP_ID
        )
        VALUES(
            P_ID_OUT,
            P_NUMERO,
            P_FECHA,
            P_VALOR,
            P_RP_ID
        );
    END CREAR;

    PROCEDURE ACTUALIZAR(
        P_ID_COMPROBANTE IN NUMBER,
        P_NUMERO         IN VARCHAR2,
        P_FECHA          IN DATE,
        P_VALOR          IN NUMBER,
        P_RP_ID          IN NUMBER
    ) IS
        V_EXISTE_COMPROBANTE NUMBER;
        V_EXISTE_RP          NUMBER;
        V_EXISTE_NUMERO      NUMBER;
    BEGIN
        IF P_VALOR <= 0 THEN
            RAISE_APPLICATION_ERROR(-20403, 'El valor del comprobante debe ser mayor que cero');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_COMPROBANTE
        FROM INFRA_COMPROBANTE_EGRESO
        WHERE ID_COMPROBANTE = P_ID_COMPROBANTE;

        IF V_EXISTE_COMPROBANTE = 0 THEN
            RAISE_APPLICATION_ERROR(-20404, 'El comprobante no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_RP
        FROM INFRA_RP
        WHERE ID_RP = P_RP_ID;

        IF V_EXISTE_RP = 0 THEN
            RAISE_APPLICATION_ERROR(-20405, 'El RP asociado no existe');
        END IF;

        SELECT COUNT(*)
        INTO V_EXISTE_NUMERO
        FROM INFRA_COMPROBANTE_EGRESO
        WHERE NUMERO = P_NUMERO
          AND ID_COMPROBANTE <> P_ID_COMPROBANTE;

        IF V_EXISTE_NUMERO > 0 THEN
            RAISE_APPLICATION_ERROR(-20406, 'Ya existe otro comprobante con ese numero');
        END IF;

        UPDATE INFRA_COMPROBANTE_EGRESO
        SET NUMERO = P_NUMERO,
            FECHA  = P_FECHA,
            VALOR  = P_VALOR,
            RP_ID  = P_RP_ID
        WHERE ID_COMPROBANTE = P_ID_COMPROBANTE;
    END ACTUALIZAR;

    PROCEDURE ELIMINAR(
        P_ID_COMPROBANTE IN NUMBER
    ) IS
        V_EXISTE_COMPROBANTE NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_EXISTE_COMPROBANTE
        FROM INFRA_COMPROBANTE_EGRESO
        WHERE ID_COMPROBANTE = P_ID_COMPROBANTE;

        IF V_EXISTE_COMPROBANTE = 0 THEN
            RAISE_APPLICATION_ERROR(-20407, 'El comprobante no existe');
        END IF;

        DELETE FROM INFRA_COMPROBANTE_EGRESO
        WHERE ID_COMPROBANTE = P_ID_COMPROBANTE;
    END ELIMINAR;

    FUNCTION OBTENER(
        P_ID_COMPROBANTE IN NUMBER
    ) RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT CE.ID_COMPROBANTE,
                   CE.NUMERO,
                   CE.FECHA,
                   CE.VALOR,
                   CE.RP_ID,
                   R.NUMERO AS NUMERO_RP
            FROM INFRA_COMPROBANTE_EGRESO CE
            LEFT JOIN INFRA_RP R
              ON R.ID_RP = CE.RP_ID
            WHERE CE.ID_COMPROBANTE = P_ID_COMPROBANTE;

        RETURN C;
    END OBTENER;

    FUNCTION LISTAR RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT CE.ID_COMPROBANTE,
                   CE.NUMERO,
                   CE.FECHA,
                   CE.VALOR,
                   CE.RP_ID,
                   R.NUMERO AS NUMERO_RP
            FROM INFRA_COMPROBANTE_EGRESO CE
            LEFT JOIN INFRA_RP R
              ON R.ID_RP = CE.RP_ID
            ORDER BY CE.ID_COMPROBANTE;

        RETURN C;
    END LISTAR;

END PKG_COMPROBANTE_EGRESO;
/
