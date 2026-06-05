prompt --application/pages/page_00004
begin
--   Manifest
--     PAGE: 00004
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
 p_id=>4
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Usuario'
,p_alias=>'USUARIO'
,p_step_title=>'Usuario'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_api.id(163386581120757376)
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.<p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260603151036'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162801534006467630)
,p_plug_name=>'App Usuarioes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    U.ID_USUARIO,',
'    U.NOMBRE_COMPLETO,',
'    U.USUARIO,',
'    U.CORREO,',
'    U.CLAVE,',
'    U.ESTADO,',
'    U.FECHA_CREACION,',
'    R.NOMBRE_ROL',
'FROM APP_USUARIO U',
'LEFT JOIN APP_USUARIO_ROL UR',
'    ON U.ID_USUARIO = UR.USUARIO_ID',
'LEFT JOIN APP_ROL R',
'    ON UR.ROL_ID = R.ID_ROL'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Usuario'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(162801644560467630)
,p_name=>'Usuario'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_detail_link=>'f?p=&APP_ID.:5:&APP_SESSION.:::5:P5_ID_USUARIO:\#ID_USUARIO#\'
,p_detail_link_text=>'<span class="fa fa-edit" aria-hidden="true"></span>'
,p_owner=>'ADMIN_INFRAE'
,p_internal_uid=>162801644560467630
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162802073806467631)
,p_db_column_name=>'ID_USUARIO'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Usuario'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162802430612467632)
,p_db_column_name=>'NOMBRE_COMPLETO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Nombre Completo'
,p_column_link=>'f?p=&APP_ID.:6:&SESSION.:::6,RR:IR_USUARIO_ID:\#NOMBRE_COMPLETO#\'
,p_column_linktext=>'#NOMBRE_COMPLETO#'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162802837423467632)
,p_db_column_name=>'USUARIO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Usuario'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162803298344467632)
,p_db_column_name=>'CORREO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Correo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162803667048467633)
,p_db_column_name=>'CLAVE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Clave'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162804001438467633)
,p_db_column_name=>'ESTADO'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162804425704467633)
,p_db_column_name=>'FECHA_CREACION'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Fecha Creacion'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166478449956337643)
,p_db_column_name=>'NOMBRE_ROL'
,p_display_order=>17
,p_column_identifier=>'H'
,p_column_label=>'Nombre Rol'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(163104061068470063)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1631041'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'NOMBRE_COMPLETO:USUARIO:CORREO:CLAVE:ESTADO:FECHA_CREACION:NOMBRE_ROL'
,p_sort_column_1=>'NOMBRE_COMPLETO'
,p_sort_direction_1=>'ASC'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162805680525467635)
,p_plug_name=>'Breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162684017153467338)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_menu_id=>wwv_flow_api.id(162619619481467282)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>wwv_flow_api.id(162738545375467380)
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162804883052467635)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(162801534006467630)
,p_button_name=>'RESET_REPORT'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>wwv_flow_api.id(162737289724467379)
,p_button_image_alt=>'Actualizar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162807487748467637)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(162801534006467630)
,p_button_name=>'CREATE'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Nuevo'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:5:&SESSION.::&DEBUG.:5'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(162806596908467636)
,p_name=>'Edit Report - Dialog Closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(162801534006467630)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(162807026723467637)
,p_event_id=>wwv_flow_api.id(162806596908467636)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(162801534006467630)
);
wwv_flow_api.component_end;
end;
/
