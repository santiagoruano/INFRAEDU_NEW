-- =====================================================================
-- Objeto: Package PKG_SEGUIMIENTO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_SEGUIMIENTO" AS

    PROCEDURE CREAR(
        P_FECHA IN DATE,
        P_SALDO IN NUMBER,
        P_POR_PAGAR IN NUMBER,
        P_CONTRATO_ID IN NUMBER,
        P_ID_OUT OUT NUMBER
    );

END PKG_SEGUIMIENTO;
/
