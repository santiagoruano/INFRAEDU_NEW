prompt --application/pages/page_00012
begin
--   Manifest
--     PAGE: 00012
--   Manifest End
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>158726421981847908
,p_default_application_id=>172
,p_default_id_offset=>0
,p_default_owner=>'INFRAE'
);
wwv_flow_api.create_page(
 p_id=>12
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Beneficiarios'
,p_alias=>'BENEFICIARIOS'
,p_step_title=>'Beneficiarios'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN'
,p_last_upd_yyyymmddhh24miss=>'20260512163034'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(168519391254254471)
,p_plug_name=>'Report 1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    B.ID_BENEFICIARIO,',
'    P.NOMBRE_PROYECTO,',
'    E.NOMBRE_ETNIA,',
'    B.CANTIDAD',
'FROM INFRA_BENEFICIARIO B',
'JOIN INFRA_PROYECTO P',
'    ON B.PROYECTO_ID = P.ID_PROYECTO',
'JOIN INFRA_ETNIA E',
'    ON B.ETNIA_ID = E.ID_ETNIA'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Report 1'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(168519776568254472)
,p_name=>'Report 1'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'C'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_detail_link=>'f?p=&APP_ID.:38:&SESSION.::&DEBUG.:RP:P38_ID_BENEFICIARIO:\#ID_BENEFICIARIO#\'
,p_detail_link_text=>'<span aria-label="Edit"><span class="fa fa-edit" aria-hidden="true" title="Edit"></span></span>'
,p_owner=>'ADMIN_INFRAE'
,p_internal_uid=>168519776568254472
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168519812632254473)
,p_db_column_name=>'ID_BENEFICIARIO'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Beneficiario'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(168520204075254474)
,p_db_column_name=>'CANTIDAD'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Cantidad'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166475655339337615)
,p_db_column_name=>'NOMBRE_PROYECTO'
,p_display_order=>12
,p_column_identifier=>'E'
,p_column_label=>'Nombre Proyecto'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166475755454337616)
,p_db_column_name=>'NOMBRE_ETNIA'
,p_display_order=>22
,p_column_identifier=>'F'
,p_column_label=>'Nombre Etnia'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(168532477443319782)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1685325'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_BENEFICIARIO:CANTIDAD:NOMBRE_PROYECTO:NOMBRE_ETNIA'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(168523138694254481)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(168519391254254471)
,p_button_name=>'CREATE'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:38:&SESSION.::&DEBUG.:38'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(168522138749254480)
,p_name=>'Edit Report - Dialog Closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(168519391254254471)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(168522657956254480)
,p_event_id=>wwv_flow_api.id(168522138749254480)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(168519391254254471)
);
wwv_flow_api.component_end;
end;
/
