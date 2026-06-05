-- =====================================================================
-- Objeto: Package Body PKG_PERSONA_CRUD
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_PERSONA_CRUD" AS

    PROCEDURE INSERTAR(
        P_NOMBRE IN VARCHAR2,
        P_TIPO_DOC IN VARCHAR2,
        P_NUM_DOC IN VARCHAR2,
        P_TIPO_PERSONA IN VARCHAR2,
        P_TELEFONO IN VARCHAR2,
        P_CORREO IN VARCHAR2,
        P_ID_OUT OUT NUMBER
    ) IS
    BEGIN
        SELECT SEQ_PERSONA.NEXTVAL INTO P_ID_OUT FROM DUAL;

        INSERT INTO INFRA_PERSONA(
            ID_PERSONA,NOMBRE,TIPO_DOCUMENTO,NUMERO_DOCUMENTO,
            TIPO_PERSONA,TELEFONO,CORREO
        )
        VALUES(
            P_ID_OUT,P_NOMBRE,P_TIPO_DOC,P_NUM_DOC,
            P_TIPO_PERSONA,P_TELEFONO,P_CORREO
        );
    END;

    FUNCTION OBTENER(P_ID NUMBER) RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR SELECT * FROM INFRA_PERSONA WHERE ID_PERSONA = P_ID;
        RETURN C;
    END;

END PKG_PERSONA_CRUD;
/
