prompt --application/shared_components/user_interface/lovs/app_rol_nombre_rol
begin
--   Manifest
--     APP_ROL.NOMBRE_ROL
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
 p_id=>wwv_flow_api.id(162820427167467843)
,p_lov_name=>'APP_ROL.NOMBRE_ROL'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'APP_ROL'
,p_return_column_name=>'ID_ROL'
,p_display_column_name=>'NOMBRE_ROL'
,p_default_sort_column_name=>'NOMBRE_ROL'
,p_default_sort_direction=>'ASC'
);
wwv_flow_api.component_end;
end;
/
