prompt --application/shared_components/security/authorizations/es_admin
begin
--   Manifest
--     SECURITY SCHEME: ES_ADMIN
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
 p_id=>wwv_flow_api.id(163387367984794053)
,p_name=>'ES_ADMIN'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_COUNT NUMBER;',
'BEGIN',
'    SELECT COUNT(*)',
'    INTO V_COUNT',
'    FROM APP_USUARIO U, APP_USUARIO_ROL UR, APP_ROL R',
'    WHERE U.ID_USUARIO = UR.USUARIO_ID',
'      AND UR.ROL_ID = R.ID_ROL',
'      AND UPPER(U.USUARIO) = UPPER(:APP_USER)',
'      AND R.NOMBRE_ROL IN (''Administrador'',''SuperAdministrador'');',
'',
'    RETURN V_COUNT > 0;',
'END;'))
,p_error_message=>'No tiene permisos de administrador.'
,p_caching=>'BY_USER_BY_SESSION'
);
wwv_flow_api.component_end;
end;
/
