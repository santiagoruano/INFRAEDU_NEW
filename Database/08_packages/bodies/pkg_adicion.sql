-- =====================================================================
-- Objeto: Package Body PKG_ADICION
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_ADICION" AS

    PROCEDURE CREAR(
        P_FECHA IN DATE,
        P_VALOR IN NUMBER,
        P_PLAZO IN NUMBER,
        P_CONTRATO_ID IN NUMBER,
        P_ID_OUT OUT NUMBER
    ) IS
    BEGIN
        SELECT SEQ_ADICION.NEXTVAL INTO P_ID_OUT FROM DUAL;

        INSERT INTO INFRA_ADICION(
            ID_ADICION,FECHA,VALOR,PLAZO,CONTRATO_ID
        )
        VALUES(P_ID_OUT,P_FECHA,P_VALOR,P_PLAZO,P_CONTRATO_ID);
    END;

END PKG_ADICION;
/
