prompt --application/shared_components/user_interface/lovs/app_usuario_nombre_completo
begin
--   Manifest
--     APP_USUARIO.NOMBRE_COMPLETO
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>158726421981847908
,p_default_application_id=>172
,p_default_id_offset=>0
,p_default_owner=>'INFRAE'
);
wwv_flow_api.create_list_of_values(
 p_id=>wwv_flow_api.id(162821036236467845)
,p_lov_name=>'APP_USUARIO.NOMBRE_COMPLETO'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'APP_USUARIO'
,p_return_column_name=>'ID_USUARIO'
,p_display_column_name=>'NOMBRE_COMPLETO'
,p_default_sort_column_name=>'NOMBRE_COMPLETO'
,p_default_sort_direction=>'ASC'
);
wwv_flow_api.component_end;
end;
/
