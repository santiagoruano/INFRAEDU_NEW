-- =====================================================================
-- Objeto: Package Body PKG_SEGUIMIENTO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_SEGUIMIENTO" AS

    PROCEDURE CREAR(
        P_FECHA IN DATE,
        P_SALDO IN NUMBER,
        P_POR_PAGAR IN NUMBER,
        P_CONTRATO_ID IN NUMBER,
        P_ID_OUT OUT NUMBER
    ) IS
    BEGIN
        SELECT SEQ_SEGUIMIENTO.NEXTVAL INTO P_ID_OUT FROM DUAL;

        INSERT INTO INFRA_SEGUIMIENTO(
            ID_SEGUIMIENTO,FECHA_SEGUIMIENTO,SALDO_FINANCIERO,
            SALDO_POR_PAGAR,CONTRATO_ID
        )
        VALUES(P_ID_OUT,P_FECHA,P_SALDO,P_POR_PAGAR,P_CONTRATO_ID);
    END;

END PKG_SEGUIMIENTO;
/
