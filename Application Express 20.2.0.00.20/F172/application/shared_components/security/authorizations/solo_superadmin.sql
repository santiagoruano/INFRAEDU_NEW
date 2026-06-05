prompt --application/shared_components/security/authorizations/solo_superadmin
begin
--   Manifest
--     SECURITY SCHEME: SOLO_SUPERADMIN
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
 p_id=>wwv_flow_api.id(169370459962698335)
,p_name=>'SOLO_SUPERADMIN'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attribute_01=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    V_COUNT NUMBER;',
'BEGIN',
'',
'    SELECT COUNT(*)',
'    INTO V_COUNT',
'    FROM APP_USUARIO U',
'    JOIN APP_USUARIO_ROL UR',
'        ON U.ID_USUARIO = UR.USUARIO_ID',
'    JOIN APP_ROL R',
'        ON UR.ROL_ID = R.ID_ROL',
'    WHERE UPPER(U.USUARIO) = UPPER(:APP_USER)',
'    AND UPPER(R.NOMBRE_ROL) = ''SUPERADMINISTRADOR'';',
'',
'    RETURN V_COUNT > 0;',
'',
'EXCEPTION',
'    WHEN OTHERS THEN',
'        RETURN FALSE;',
'END;'))
,p_error_message=>unistr('No tiene permisos para acceder a esta secci\00F3n.')
,p_caching=>'BY_USER_BY_SESSION'
);
wwv_flow_api.component_end;
end;
/
