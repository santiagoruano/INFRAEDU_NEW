prompt --application/shared_components/security/authentications/login_secop
begin
--   Manifest
--     AUTHENTICATION: LOGIN_SECOP
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>158726421981847908
,p_default_application_id=>172
,p_default_id_offset=>0
,p_default_owner=>'INFRAE'
);
wwv_flow_api.create_authentication(
 p_id=>wwv_flow_api.id(163365095251520993)
,p_name=>'LOGIN_SECOP'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attribute_03=>'APP_LOGIN'
,p_attribute_05=>'N'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
);
wwv_flow_api.component_end;
end;
/
