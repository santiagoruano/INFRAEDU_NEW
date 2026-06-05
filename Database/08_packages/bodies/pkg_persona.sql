-- =====================================================================
-- Objeto: Package Body PKG_PERSONA
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_PERSONA" AS

    PROCEDURE CREAR(
        P_NOMBRE           IN VARCHAR2,
        P_TIPO_DOCUMENTO   IN VARCHAR2,
        P_NUMERO_DOCUMENTO IN VARCHAR2,
        P_TIPO_PERSONA     IN VARCHAR2,
        P_TELEFONO         IN VARCHAR2,
        P_CORREO           IN VARCHAR2,
        P_DIRECCION        IN VARCHAR2,
        P_ID_OUT           OUT NUMBER
    ) IS
        V_EXISTE_DOC NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_EXISTE_DOC
        FROM INFRA_PERSONA
        WHERE NUMERO_DOCUMENTO = P_NUMERO_DOCUMENTO;

        IF V_EXISTE_DOC > 0 THEN
            RAISE_APPLICATION_ERROR(-20100, 'Ya existe una persona con ese numero de documento');
        END IF;

        SELECT SEQ_PERSONA.NEXTVAL
        INTO P_ID_OUT
        FROM DUAL;

        INSERT INTO INFRA_PERSONA(
            ID_PERSONA,
            NOMBRE,
            TIPO_DOCUMENTO,
            NUMERO_DOCUMENTO,
            TIPO_PERSONA,
            TELEFONO,
            CORREO,
            DIRECCION
        )
        VALUES(
            P_ID_OUT,
            P_NOMBRE,
            P_TIPO_DOCUMENTO,
            P_NUMERO_DOCUMENTO,
            P_TIPO_PERSONA,
            P_TELEFONO,
            P_CORREO,
            P_DIRECCION
        );
    END CREAR;

    PROCEDURE ACTUALIZAR(
        P_ID_PERSONA       IN NUMBER,
        P_NOMBRE           IN VARCHAR2,
        P_TIPO_DOCUMENTO   IN VARCHAR2,
        P_NUMERO_DOCUMENTO IN VARCHAR2,
        P_TIPO_PERSONA     IN VARCHAR2,
        P_TELEFONO         IN VARCHAR2,
        P_CORREO           IN VARCHAR2,
        P_DIRECCION        IN VARCHAR2
    ) IS
        V_EXISTE_DOC NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_EXISTE_DOC
        FROM INFRA_PERSONA
        WHERE NUMERO_DOCUMENTO = P_NUMERO_DOCUMENTO
          AND ID_PERSONA <> P_ID_PERSONA;

        IF V_EXISTE_DOC > 0 THEN
            RAISE_APPLICATION_ERROR(-20101, 'Ya existe otra persona con ese numero de documento');
        END IF;

        UPDATE INFRA_PERSONA
        SET NOMBRE           = P_NOMBRE,
            TIPO_DOCUMENTO   = P_TIPO_DOCUMENTO,
            NUMERO_DOCUMENTO = P_NUMERO_DOCUMENTO,
            TIPO_PERSONA     = P_TIPO_PERSONA,
            TELEFONO         = P_TELEFONO,
            CORREO           = P_CORREO,
            DIRECCION        = P_DIRECCION
        WHERE ID_PERSONA = P_ID_PERSONA;
    END ACTUALIZAR;

    PROCEDURE ELIMINAR(
        P_ID_PERSONA IN NUMBER
    ) IS
    BEGIN
        DELETE FROM INFRA_PERSONA
        WHERE ID_PERSONA = P_ID_PERSONA;
    END ELIMINAR;

    FUNCTION LISTAR RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT *
            FROM INFRA_PERSONA
            ORDER BY ID_PERSONA;

        RETURN C;
    END LISTAR;

    FUNCTION OBTENER(P_ID_PERSONA IN NUMBER) RETURN SYS_REFCURSOR IS
        C SYS_REFCURSOR;
    BEGIN
        OPEN C FOR
            SELECT *
            FROM INFRA_PERSONA
            WHERE ID_PERSONA = P_ID_PERSONA;

        RETURN C;
    END OBTENER;

END PKG_PERSONA;
/
