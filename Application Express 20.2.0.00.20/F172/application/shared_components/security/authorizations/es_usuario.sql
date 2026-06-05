prompt --application/shared_components/security/authorizations/es_usuario
begin
--   Manifest
--     SECURITY SCHEME: ES_USUARIO
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>158726421981847908
,p_default_application_id=>172
,p_default_id_offset=>0
,p_default_owner=>'INFRAE'
);
wwv_flow_api.create_security_scheme(
 p_id=>wwv_flow_api.id(163387721805798523)
,p_name=>'ES_USUARIO'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_COUNT NUMBER;',
'BEGIN',
'    SELECT COUNT(*)',
'    INTO V_COUNT',
'    FROM APP_USUARIO U',
'    JOIN APP_USUARIO_ROL UR ON U.ID_USUARIO = UR.USUARIO_ID',
'    JOIN APP_ROL R ON UR.ROL_ID = R.ID_ROL',
'    WHERE UPPER(U.USUARIO) = UPPER(:APP_USER)',
'      AND UPPER(R.NOMBRE_ROL) = ''USUARIO''',
'      AND NOT EXISTS (',
'          SELECT 1',
'          FROM APP_USUARIO_ROL UR2',
'          JOIN APP_ROL R2 ON UR2.ROL_ID = R2.ID_ROL',
'          WHERE UR2.USUARIO_ID = U.ID_USUARIO',
'          AND UPPER(R2.NOMBRE_ROL) IN (''ADMINISTRADOR'',''SUPERADMINISTRADOR'')',
'      );',
'',
'    RETURN V_COUNT > 0;',
'END;'))
,p_error_message=>unistr('No tiene permisos para acceder a esta p\00E1gina.')
,p_caching=>'BY_USER_BY_SESSION'
);
wwv_flow_api.component_end;
end;
/
