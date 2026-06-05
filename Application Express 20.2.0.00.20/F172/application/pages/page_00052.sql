prompt --application/pages/page_00052
begin
--   Manifest
--     PAGE: 00052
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
 p_id=>52
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Contratos del Proyecto'
,p_alias=>'CONTRATOS-DEL-PROYECTO'
,p_step_title=>'Contratos del Proyecto'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260528190400'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173358730036520214)
,p_plug_name=>'Contratos del Proyecto'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    P.BPIN,',
'    C.ID_CONTRATO,',
'    NULL AS GESTIONAR_CONTRATO,',
'    C.NUMERO_CONTRATO,',
'    C.PROCESO_PRECONTRACTUAL,',
'    C.PROCESO_CONTRATO,',
'    C.FECHA_FIRMA,',
'    C.FECHA_INICIO,',
'    C.FECHA_FIN,',
'    C.PLAZO_MESES,',
'    C.VALOR_INICIAL,',
'    C.VALOR_ANTICIPO,',
'    C.AVANCE_FISICO,',
'    PE.NOMBRE AS CONTRATISTA,',
'    C.OBSERVACIONES',
'FROM INFRA_CONTRATO C',
'JOIN INFRA_PROYECTO P',
'    ON P.ID_PROYECTO = C.PROYECTO_ID',
'LEFT JOIN INFRA_PERSONA PE',
'    ON PE.ID_PERSONA = C.CONTRATISTA_ID',
'WHERE C.PROYECTO_ID = :P52_ID_PROYECTO',
'ORDER BY C.ID_CONTRATO DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P52_ID_PROYECTO'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Contratos del Proyecto'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(173358856862520214)
,p_name=>'Contratos del Proyecto'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_owner=>'ADMIN_INFRAE'
,p_internal_uid=>173358856862520214
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173360083819520215)
,p_db_column_name=>'ID_CONTRATO'
,p_display_order=>10
,p_column_identifier=>'C'
,p_column_label=>'Id Contrato'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173359633544520214)
,p_db_column_name=>'BPIN'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Bpin'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173360442028520215)
,p_db_column_name=>'NUMERO_CONTRATO'
,p_display_order=>30
,p_column_identifier=>'D'
,p_column_label=>'Numero Contrato'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173360868424520215)
,p_db_column_name=>'PROCESO_PRECONTRACTUAL'
,p_display_order=>40
,p_column_identifier=>'E'
,p_column_label=>'Proceso Precontractual'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173361200060520215)
,p_db_column_name=>'PROCESO_CONTRATO'
,p_display_order=>50
,p_column_identifier=>'F'
,p_column_label=>'Proceso Contrato'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173361639084520215)
,p_db_column_name=>'FECHA_FIRMA'
,p_display_order=>60
,p_column_identifier=>'G'
,p_column_label=>'Fecha Firma'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173362033841520215)
,p_db_column_name=>'FECHA_INICIO'
,p_display_order=>70
,p_column_identifier=>'H'
,p_column_label=>'Fecha Inicio'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173362438082520216)
,p_db_column_name=>'FECHA_FIN'
,p_display_order=>80
,p_column_identifier=>'I'
,p_column_label=>'Fecha Fin'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173362830098520216)
,p_db_column_name=>'PLAZO_MESES'
,p_display_order=>90
,p_column_identifier=>'J'
,p_column_label=>'Plazo Meses'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173363214556520216)
,p_db_column_name=>'VALOR_INICIAL'
,p_display_order=>100
,p_column_identifier=>'K'
,p_column_label=>'Valor Inicial'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173363609125520216)
,p_db_column_name=>'VALOR_ANTICIPO'
,p_display_order=>110
,p_column_identifier=>'L'
,p_column_label=>'Valor Anticipo'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173364001217520216)
,p_db_column_name=>'AVANCE_FISICO'
,p_display_order=>120
,p_column_identifier=>'M'
,p_column_label=>'Avance Fisico'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173364486454520217)
,p_db_column_name=>'CONTRATISTA'
,p_display_order=>130
,p_column_identifier=>'N'
,p_column_label=>'Contratista'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173364833337520217)
,p_db_column_name=>'OBSERVACIONES'
,p_display_order=>140
,p_column_identifier=>'O'
,p_column_label=>'Observaciones'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173287092417466911)
,p_db_column_name=>'GESTIONAR_CONTRATO'
,p_display_order=>150
,p_column_identifier=>'P'
,p_column_label=>'Gestionar Contrato'
,p_column_link=>'f?p=&APP_ID.:53:&SESSION.::&DEBUG.:53:P53_ID_CONTRATO:#ID_CONTRATO#'
,p_column_linktext=>'<span class="fa fa-folder-open"></span> Gestionar'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(173368893911550480)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1733689'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'BPIN:ID_CONTRATO:NUMERO_CONTRATO:PROCESO_PRECONTRACTUAL:PROCESO_CONTRATO:FECHA_FIRMA:FECHA_INICIO:FECHA_FIN:PLAZO_MESES:VALOR_INICIAL:VALOR_ANTICIPO:AVANCE_FISICO:CONTRATISTA:OBSERVACIONES:GESTIONAR_CONTRATO'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173286871691466909)
,p_name=>'P52_ID_PROYECTO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(173358730036520214)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.component_end;
end;
/
