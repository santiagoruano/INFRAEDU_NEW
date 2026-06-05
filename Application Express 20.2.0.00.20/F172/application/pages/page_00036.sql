prompt --application/pages/page_00036
begin
--   Manifest
--     PAGE: 00036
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
 p_id=>36
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Contratos'
,p_alias=>'CONTRATOS1'
,p_step_title=>'Contratos'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260603191224'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(163404373167269350)
,p_plug_name=>'Report 1'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>20
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    C.ID_CONTRATO,',
'    NULL AS EDITAR,',
'    C.PROYECTO_ID,',
'    PR.NOMBRE_PROYECTO,',
'    C.NUMERO_CONTRATO,',
'    C.PROCESO_PRECONTRACTUAL,',
'    C.PROCESO_CONTRATO,',
'    C.FECHA_FIRMA,',
'    C.PLAZO_MESES,',
'    C.FECHA_INICIO,',
'    C.FECHA_FIN,',
'    C.VALOR_INICIAL,',
'    C.VALOR_ANTICIPO,',
'    C.AVANCE_FISICO,',
'    C.OBSERVACIONES,',
'    P.NOMBRE AS CONTRATISTA',
'FROM INFRA_CONTRATO C',
'LEFT JOIN INFRA_PROYECTO PR',
'    ON PR.ID_PROYECTO = C.PROYECTO_ID',
'LEFT JOIN INFRA_PERSONA P',
'    ON P.ID_PERSONA = C.CONTRATISTA_ID',
'ORDER BY C.ID_CONTRATO DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Report 1'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(163404747042269350)
,p_name=>'Report 1'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF:RTF:EMAIL'
,p_owner=>'ADMIN_INFRAE'
,p_internal_uid=>163404747042269350
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163404873063269350)
,p_db_column_name=>'ID_CONTRATO'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Contrato'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163405265543269351)
,p_db_column_name=>'NUMERO_CONTRATO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Numero Contrato'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163405698705269351)
,p_db_column_name=>'PROCESO_CONTRATO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Proceso Contrato'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163406093891269352)
,p_db_column_name=>'FECHA_FIRMA'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Fecha Firma'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163406475701269353)
,p_db_column_name=>'PLAZO_MESES'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Plazo Meses'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163406842930269353)
,p_db_column_name=>'FECHA_INICIO'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Fecha Inicio'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_format_mask=>'DD/MM/YYYY'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163407619240269353)
,p_db_column_name=>'VALOR_INICIAL'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Valor Inicial'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163408066292269353)
,p_db_column_name=>'VALOR_ANTICIPO'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Valor Anticipo'
,p_column_type=>'NUMBER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163408456455269354)
,p_db_column_name=>'AVANCE_FISICO'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Avance Fisico'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(163408894368269354)
,p_db_column_name=>'OBSERVACIONES'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Observaciones'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(166475384016337612)
,p_db_column_name=>'CONTRATISTA'
,p_display_order=>21
,p_column_identifier=>'M'
,p_column_label=>'Contratista'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173286457227466905)
,p_db_column_name=>'FECHA_FIN'
,p_display_order=>31
,p_column_identifier=>'N'
,p_column_label=>'Fecha Fin'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173286550634466906)
,p_db_column_name=>'PROYECTO_ID'
,p_display_order=>41
,p_column_identifier=>'O'
,p_column_label=>'Proyecto Id'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173286690380466907)
,p_db_column_name=>'NOMBRE_PROYECTO'
,p_display_order=>51
,p_column_identifier=>'P'
,p_column_label=>'Nombre Proyecto'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173286717903466908)
,p_db_column_name=>'PROCESO_PRECONTRACTUAL'
,p_display_order=>61
,p_column_identifier=>'Q'
,p_column_label=>'Proceso Precontractual'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173390135042736807)
,p_db_column_name=>'EDITAR'
,p_display_order=>71
,p_column_identifier=>'R'
,p_column_label=>'Editar'
,p_column_link=>'f?p=&APP_ID.:51:&SESSION.::&DEBUG.:51:P51_ID_CONTRATO:#ID_CONTRATO#'
,p_column_linktext=>'<span class="fa fa-edit"></span>'
,p_column_link_attr=>'class="t-Button t-Button--small"'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(163415222667357588)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1634153'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_CONTRATO:NUMERO_CONTRATO:PROCESO_CONTRATO:FECHA_FIRMA:PLAZO_MESES:FECHA_INICIO:VALOR_INICIAL:VALOR_ANTICIPO:AVANCE_FISICO:OBSERVACIONES_ID:CONTRATISTA:FECHA_FIN:PROYECTO_ID:NOMBRE_PROYECTO:PROCESO_PRECONTRACTUAL:EDITAR'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(174257805831155942)
,p_plug_name=>'CONTRATOS'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(518484933924026442)
,p_name=>'Alertas Contratos'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    C.NUMERO_CONTRATO,',
'    PR.NOMBRE_PROYECTO,',
'    C.FECHA_FIN,',
'',
'    CASE',
'        WHEN C.FECHA_FIN < SYSDATE THEN',
'            ''<span style="color:#d9534f;font-weight:bold;"> VENCIDO</span>''',
'',
'        WHEN C.FECHA_FIN BETWEEN SYSDATE AND SYSDATE + 30 THEN',
'            ''<span style="color:#f0ad4e;font-weight:bold;"> POR VENCER</span>''',
'',
'        ELSE',
'            ''<span style="color:#5cb85c;font-weight:bold;"> VIGENTE</span>''',
'    END ESTADO_ALERTA',
'',
'FROM INFRA_CONTRATO C',
'LEFT JOIN INFRA_PROYECTO PR',
'    ON PR.ID_PROYECTO = C.PROYECTO_ID',
'',
'ORDER BY',
'    CASE',
'        WHEN C.FECHA_FIN < SYSDATE THEN 1',
'        WHEN C.FECHA_FIN BETWEEN SYSDATE AND SYSDATE + 30 THEN 2',
'        ELSE 3',
'    END,',
'    C.FECHA_FIN;'))
,p_ajax_enabled=>'Y'
,p_query_row_template=>wwv_flow_api.id(162703560329467354)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(176011533045431682)
,p_query_column_id=>1
,p_column_alias=>'NUMERO_CONTRATO'
,p_column_display_sequence=>10
,p_column_heading=>'Numero Contrato'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(176011959426431682)
,p_query_column_id=>2
,p_column_alias=>'NOMBRE_PROYECTO'
,p_column_display_sequence=>20
,p_column_heading=>'Nombre Proyecto'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(176012390462431682)
,p_query_column_id=>3
,p_column_alias=>'FECHA_FIN'
,p_column_display_sequence=>30
,p_column_heading=>'Fecha Fin'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(176012728826431682)
,p_query_column_id=>4
,p_column_alias=>'ESTADO_ALERTA'
,p_column_display_sequence=>40
,p_column_heading=>'Estado Alerta'
,p_use_as_row_header=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.component_end;
end;
/
