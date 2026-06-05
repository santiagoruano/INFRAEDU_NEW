-- =====================================================================
-- Objeto: Package Body PKG_BENEFICIARIO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_BENEFICIARIO" AS

    PROCEDURE CREAR(
        P_CANTIDAD IN NUMBER,
        P_ETNIA_ID IN NUMBER,
        P_PROYECTO_ID IN NUMBER,
        P_ID_OUT OUT NUMBER
    ) IS
    BEGIN
        SELECT SEQ_BENEFICIARIO.NEXTVAL INTO P_ID_OUT FROM DUAL;

        INSERT INTO INFRA_BENEFICIARIO(
            ID_BENEFICIARIO,CANTIDAD,ETNIA_ID,PROYECTO_ID
        )
        VALUES(P_ID_OUT,P_CANTIDAD,P_ETNIA_ID,P_PROYECTO_ID);
    END;

END PKG_BENEFICIARIO;
/
