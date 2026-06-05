prompt --application/pages/page_00053
begin
--   Manifest
--     PAGE: 00053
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
 p_id=>53
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Expediente Contractual'
,p_alias=>'EXPEDIENTE-CONTRACTUAL1'
,p_step_title=>'Expediente Contractual'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.alerta-contrato {',
'  padding: 12px 16px;',
'  border-radius: 8px;',
'  font-weight: 600;',
'  margin-bottom: 8px;',
'}',
'',
'.alerta-warning {',
'  background: #fff4d6;',
'  border-left: 5px solid #f5a623;',
'  color: #5f3b00;',
'}',
'',
'.alerta-contrato .fa {',
'  margin-right: 8px;',
'}',
'',
'.card-financiero{',
'    border-left:6px solid #1565c0;',
'}',
'',
'.card-presupuesto{',
'    border-left:6px solid #2e7d32;',
'}',
'',
'.card-pago{',
'    border-left:6px solid #ef6c00;',
'}',
'',
'.card-ejecucion{',
'    border-left:6px solid #6a1b9a;',
'}',
'',
'.card-estado{',
'    border-left:6px solid #455a64;',
'}',
'',
'@media print {',
'',
'    .no-print,',
'    .t-Header,',
'    .t-Footer,',
'    .t-Body-nav,',
'    .t-Body-side,',
'    .t-Body-actions,',
'    .a-DevToolbar,',
'    #apexDevToolbar,',
'    .a-IG-toolbar,',
'    .a-IRR-toolbar,',
'    button {',
'        display:none !important;',
'    }',
'',
'    body,',
'    html {',
'        background:white !important;',
'        margin:0 !important;',
'        padding:0 !important;',
'    }',
'',
'    .t-Region {',
'        border:none !important;',
'        box-shadow:none !important;',
'    }',
'',
'    @page {',
'        size: A4 landscape;',
'        margin: 10mm;',
'    }',
'}'))
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260603210457'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173287154996466912)
,p_plug_name=>unistr('Informaci\00F3n General')
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>4
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(173287431863466915)
,p_name=>'Resumen del Contrato'
,p_template=>wwv_flow_api.id(162649448272467307)
,p_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Form--noPadding'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_grid_column_span=>8
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    C.ID_CONTRATO,',
'    P.NOMBRE_PROYECTO,',
'    P.BPIN,',
'    C.NUMERO_CONTRATO,',
'    C.PROCESO_CONTRATO,',
'    C.PROCESO_PRECONTRACTUAL,',
'    PE.NOMBRE AS CONTRATISTA,',
'    C.FECHA_FIRMA,',
'    C.FECHA_INICIO,',
'    C.FECHA_FIN,',
'    C.PLAZO_MESES,',
'    C.VALOR_INICIAL,',
'',
'    NVL(C.VALOR_INICIAL,0)',
'    + NVL((',
'        SELECT SUM(A.VALOR)',
'        FROM INFRA_ADICION A',
'        WHERE A.CONTRATO_ID = C.ID_CONTRATO',
'    ),0) AS VALOR_TOTAL,',
'',
'    C.VALOR_ANTICIPO,',
'    C.AVANCE_FISICO,',
'    C.OBSERVACIONES',
'',
'FROM INFRA_CONTRATO C',
'LEFT JOIN INFRA_PROYECTO P',
'    ON P.ID_PROYECTO = C.PROYECTO_ID',
'LEFT JOIN INFRA_PERSONA PE',
'    ON PE.ID_PERSONA = C.CONTRATISTA_ID',
'',
'WHERE C.ID_CONTRATO = :P53_ID_CONTRATO'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P53_ID_CONTRATO'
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
 p_id=>wwv_flow_api.id(173391997814736825)
,p_query_column_id=>1
,p_column_alias=>'ID_CONTRATO'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392025953736826)
,p_query_column_id=>2
,p_column_alias=>'NOMBRE_PROYECTO'
,p_column_display_sequence=>30
,p_column_heading=>'Proyecto'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392110651736827)
,p_query_column_id=>3
,p_column_alias=>'BPIN'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392214040736828)
,p_query_column_id=>4
,p_column_alias=>'NUMERO_CONTRATO'
,p_column_display_sequence=>40
,p_column_heading=>'Contrato'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392332356736829)
,p_query_column_id=>5
,p_column_alias=>'PROCESO_CONTRATO'
,p_column_display_sequence=>50
,p_column_heading=>'Tipo Contrato'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392409296736830)
,p_query_column_id=>6
,p_column_alias=>'PROCESO_PRECONTRACTUAL'
,p_column_display_sequence=>60
,p_column_heading=>'Proceso'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392517624736831)
,p_query_column_id=>7
,p_column_alias=>'CONTRATISTA'
,p_column_display_sequence=>70
,p_column_heading=>'Contratista'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392681395736832)
,p_query_column_id=>8
,p_column_alias=>'FECHA_FIRMA'
,p_column_display_sequence=>80
,p_column_heading=>'Fecha Firma'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392742944736833)
,p_query_column_id=>9
,p_column_alias=>'FECHA_INICIO'
,p_column_display_sequence=>90
,p_column_heading=>'Inicio'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392887147736834)
,p_query_column_id=>10
,p_column_alias=>'FECHA_FIN'
,p_column_display_sequence=>100
,p_column_heading=>'Fin'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173392941895736835)
,p_query_column_id=>11
,p_column_alias=>'PLAZO_MESES'
,p_column_display_sequence=>110
,p_column_heading=>'Plazo'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173393007522736836)
,p_query_column_id=>12
,p_column_alias=>'VALOR_INICIAL'
,p_column_display_sequence=>120
,p_column_heading=>'Valor Inicial'
,p_use_as_row_header=>'N'
,p_column_format=>'$999G999G999G999'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173393175723736837)
,p_query_column_id=>13
,p_column_alias=>'VALOR_TOTAL'
,p_column_display_sequence=>130
,p_column_heading=>'Valor Total'
,p_use_as_row_header=>'N'
,p_column_format=>'$999G999G999G999'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173393280263736838)
,p_query_column_id=>14
,p_column_alias=>'VALOR_ANTICIPO'
,p_column_display_sequence=>140
,p_column_heading=>'Valor Anticipo'
,p_use_as_row_header=>'N'
,p_column_format=>'$999G999G999G999'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173393387915736839)
,p_query_column_id=>15
,p_column_alias=>'AVANCE_FISICO'
,p_column_display_sequence=>150
,p_column_heading=>'Avance Fisico'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173393447345736840)
,p_query_column_id=>16
,p_column_alias=>'OBSERVACIONES'
,p_column_display_sequence=>160
,p_column_heading=>'Observaciones'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173289252043466933)
,p_plug_name=>'Indicadores del Contrato'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162649448272467307)
,p_plug_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>12
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH DATOS AS (',
'    SELECT',
'        C.ID_CONTRATO,',
'        NVL(C.VALOR_INICIAL,0) AS VALOR_INICIAL,',
'        NVL(C.AVANCE_FISICO,0) AS AVANCE_FISICO,',
'        C.FECHA_FIN,',
'',
'        NVL((',
'            SELECT SUM(A.VALOR)',
'            FROM INFRA_ADICION A',
'            WHERE A.CONTRATO_ID = C.ID_CONTRATO',
'        ),0) AS VALOR_ADICIONADO,',
'',
'        NVL((',
'            SELECT SUM(RP.VALOR)',
'            FROM INFRA_RP RP',
'            JOIN INFRA_CDP CDP',
'                ON CDP.ID_CDP = RP.CDP_ID',
'            WHERE CDP.CONTRATO_ID = C.ID_CONTRATO',
'        ),0) AS TOTAL_RP,',
'',
'        NVL((',
'            SELECT SUM(CE.VALOR)',
'            FROM INFRA_COMPROBANTE_EGRESO CE',
'            JOIN INFRA_RP RP',
'                ON RP.ID_RP = CE.RP_ID',
'            JOIN INFRA_CDP CDP',
'                ON CDP.ID_CDP = RP.CDP_ID',
'            WHERE CDP.CONTRATO_ID = C.ID_CONTRATO',
'        ),0) AS TOTAL_PAGADO',
'',
'    FROM INFRA_CONTRATO C',
'    WHERE C.ID_CONTRATO = :P53_ID_CONTRATO',
')',
'',
'SELECT ''Valor Inicial'' TITULO,',
'       TO_CHAR(VALOR_INICIAL,''$999G999G999G999'') VALOR,',
'       ''fa fa-money'' ICON_CLASS,',
'       ''card-financiero'' CARD_CLASS',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Valor Adicionado'',',
'       TO_CHAR(VALOR_ADICIONADO,''$999G999G999G999''),',
'       ''fa fa-plus-circle'',',
'       ''card-financiero''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Valor Total Contrato'',',
'       TO_CHAR(VALOR_INICIAL + VALOR_ADICIONADO,''$999G999G999G999''),',
'       ''fa fa-calculator'',',
'       ''card-financiero''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Total RP'',',
'       TO_CHAR(TOTAL_RP,''$999G999G999G999''),',
'       ''fa fa-file-text'',',
'       ''card-presupuesto''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Saldo por Comprometer'',',
'       TO_CHAR(',
'           (VALOR_INICIAL + VALOR_ADICIONADO) - TOTAL_RP,',
'           ''$999G999G999G999''',
'       ),',
'       ''fa fa-balance-scale'',',
'       ''card-presupuesto''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''% Comprometido'',',
'       ROUND(',
'           TOTAL_RP /',
'           NULLIF((VALOR_INICIAL + VALOR_ADICIONADO),0)',
'           * 100',
'       ) || ''%'',',
'       ''fa fa-percent'',',
'       ''card-presupuesto''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Pagado'',',
'       TO_CHAR(TOTAL_PAGADO,''$999G999G999G999''),',
'       ''fa fa-credit-card'',',
'       ''card-pago''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Saldo por Pagar'',',
'       TO_CHAR(',
'           TOTAL_RP - TOTAL_PAGADO,',
'           ''$999G999G999G999''',
'       ),',
'       ''fa fa-hourglass-half'',',
'       ''card-pago''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''% Pagado'',',
'       ROUND(',
'           TOTAL_PAGADO /',
'           NULLIF((VALOR_INICIAL + VALOR_ADICIONADO),0)',
'           * 100',
'       ) || ''%'',',
'       ''fa fa-line-chart'',',
'       ''card-pago''',
'FROM DATOS',
'',
'UNION ALL',
'',
unistr('SELECT ''Avance F\00EDsico'','),
'       ROUND(AVANCE_FISICO) || ''%'',',
'       ''fa fa-tasks'',',
'       ''card-ejecucion''',
'FROM DATOS',
'',
'UNION ALL',
'',
unistr('SELECT ''Balance Ejecuci\00F3n'','),
'       (',
'           ROUND(AVANCE_FISICO)',
'           -',
'           ROUND(',
'               TOTAL_PAGADO /',
'               NULLIF((VALOR_INICIAL + VALOR_ADICIONADO),0)',
'               * 100',
'           )',
'       ) || ''%'',',
'       ''fa fa-exchange'',',
'       ''card-ejecucion''',
'FROM DATOS',
'',
'UNION ALL',
'',
unistr('SELECT ''D\00EDas Restantes'','),
'       GREATEST(',
'           ROUND(FECHA_FIN - SYSDATE),',
'           0',
unistr('       ) || '' d\00EDas'','),
'       ''fa fa-calendar'',',
'       ''card-ejecucion''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Estado Financiero'',',
'       CASE',
'           WHEN TOTAL_RP = 0',
'                THEN ''Sin RP''',
'',
'           WHEN TOTAL_RP <',
'                (VALOR_INICIAL + VALOR_ADICIONADO)',
'                THEN ''Parcialmente Comprometido''',
'',
'           WHEN TOTAL_RP =',
'                (VALOR_INICIAL + VALOR_ADICIONADO)',
'                THEN ''Totalmente Comprometido''',
'',
'           ELSE ''Sobregirado''',
'       END,',
'       ''fa fa-bar-chart'',',
'       ''card-estado''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Estado de Pago'',',
'       CASE',
'           WHEN TOTAL_PAGADO = 0',
'                THEN ''Sin pagos''',
'',
'           WHEN TOTAL_PAGADO < TOTAL_RP',
'                THEN ''Pago parcial''',
'',
'           WHEN TOTAL_PAGADO = TOTAL_RP',
'                THEN ''Pagado completo''',
'',
'           ELSE ''Pagado supera RP''',
'       END,',
'       ''fa fa-check-circle'',',
'       ''card-estado''',
'FROM DATOS',
'',
'UNION ALL',
'',
'SELECT ''Estado de Plazo'',',
'       CASE',
'           WHEN FECHA_FIN IS NULL',
'                THEN ''Sin fecha fin''',
'',
'           WHEN FECHA_FIN < SYSDATE',
'                THEN ''Vencido''',
'',
'           WHEN FECHA_FIN >= SYSDATE',
'            AND FECHA_FIN <= SYSDATE + 30',
'                THEN ''Por vencer''',
'',
'           ELSE ''Vigente''',
'       END,',
'       ''fa fa-clock-o'',',
'       ''card-estado''',
'FROM DATOS;'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(173289314525466934)
,p_region_id=>wwv_flow_api.id(173289252043466933)
,p_layout_type=>'GRID'
,p_grid_column_count=>4
,p_title_adv_formatting=>false
,p_title_column_name=>'TITULO'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'VALOR'
,p_body_adv_formatting=>false
,p_body_column_name=>'VALOR'
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'STATIC_CLASS'
,p_icon_css_classes=>'#ICON_CLASS#'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173289581354466936)
,p_plug_name=>'RP del Contrato'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>100
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>12
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    RP.ID_RP,',
'    RP.NUMERO,',
'    RP.FECHA,',
'    RP.VALOR,',
'    RP.CDP_ID',
'FROM INFRA_RP RP',
'JOIN INFRA_CDP CDP',
'    ON CDP.ID_CDP = RP.CDP_ID',
'WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO'))
,p_plug_source_type=>'NATIVE_IG'
,p_ajax_items_to_submit=>'P53_ID_CONTRATO'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_cdp NUMBER;',
'    v_es_usuario NUMBER;',
'BEGIN',
'    SELECT COUNT(*)',
'    INTO v_cdp',
'    FROM INFRA_CDP',
'    WHERE CONTRATO_ID = :P53_ID_CONTRATO;',
'',
'    SELECT COUNT(*)',
'    INTO v_es_usuario',
'    FROM APP_USUARIO U',
'    JOIN APP_USUARIO_ROL UR',
'        ON UR.USUARIO_ID = U.ID_USUARIO',
'    JOIN APP_ROL R',
'        ON R.ID_ROL = UR.ROL_ID',
'    WHERE U.ESTADO = ''ACTIVO''',
'    AND R.NOMBRE_ROL = ''Usuario''',
'    AND (',
'        UPPER(U.CORREO) = UPPER(:APP_USER)',
'        OR UPPER(U.USUARIO) = UPPER(:APP_USER)',
'    );',
'',
'    RETURN v_cdp > 0 AND v_es_usuario = 0;',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'RP del Contrato'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173393630841736842)
,p_name=>'ID_RP'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_RP'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>true
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173393778105736843)
,p_name=>'NUMERO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NUMERO'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Numero'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attribute_05=>'BOTH'
,p_is_required=>true
,p_max_length=>30
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_readonly_condition_type=>'NEVER'
,p_readonly_for_each_row=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173393807691736844)
,p_name=>'FECHA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FECHA'
,p_data_type=>'DATE'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER'
,p_heading=>'Fecha'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>50
,p_value_alignment=>'CENTER'
,p_attribute_04=>'button'
,p_attribute_05=>'N'
,p_attribute_07=>'NONE'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_readonly_condition_type=>'NEVER'
,p_readonly_for_each_row=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173393981485736845)
,p_name=>'VALOR'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'VALOR'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Valor'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attribute_03=>'right'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_readonly_condition_type=>'NEVER'
,p_readonly_for_each_row=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173394118792736847)
,p_name=>'APEX$ROW_ACTION'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173394221042736848)
,p_name=>'APEX$ROW_SELECTOR'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attribute_01=>'Y'
,p_attribute_02=>'Y'
,p_attribute_03=>'N'
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(174257772257155941)
,p_name=>'CDP_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CDP_ID'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Cdp Id'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_is_required=>false
,p_lov_type=>'SQL_QUERY'
,p_lov_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    NUMERO || '' - $'' || TO_CHAR(VALOR,''FM999G999G999G999'') AS DISPLAY_VALUE,',
'    ID_CDP AS RETURN_VALUE',
'FROM INFRA_CDP',
'WHERE CONTRATO_ID = :P53_ID_CONTRATO',
'ORDER BY FECHA DESC'))
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_interactive_grid(
 p_id=>wwv_flow_api.id(173393539035736841)
,p_internal_uid=>173393539035736841
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_submit_checked_rows=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_add_button_label=>'Crear RP'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
);
wwv_flow_api.create_ig_report(
 p_id=>wwv_flow_api.id(173489748137567827)
,p_interactive_grid_id=>wwv_flow_api.id(173393539035736841)
,p_static_id=>'1734898'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_api.create_ig_report_view(
 p_id=>wwv_flow_api.id(173489951438567827)
,p_report_id=>wwv_flow_api.id(173489748137567827)
,p_view_type=>'GRID'
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173490491448567830)
,p_view_id=>wwv_flow_api.id(173489951438567827)
,p_display_seq=>1
,p_column_id=>wwv_flow_api.id(173393630841736842)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173491318219567833)
,p_view_id=>wwv_flow_api.id(173489951438567827)
,p_display_seq=>2
,p_column_id=>wwv_flow_api.id(173393778105736843)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173492268660567835)
,p_view_id=>wwv_flow_api.id(173489951438567827)
,p_display_seq=>3
,p_column_id=>wwv_flow_api.id(173393807691736844)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173493174745567837)
,p_view_id=>wwv_flow_api.id(173489951438567827)
,p_display_seq=>4
,p_column_id=>wwv_flow_api.id(173393981485736845)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173497327747571080)
,p_view_id=>wwv_flow_api.id(173489951438567827)
,p_display_seq=>0
,p_column_id=>wwv_flow_api.id(173394118792736847)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(174519742710850578)
,p_view_id=>wwv_flow_api.id(173489951438567827)
,p_display_seq=>6
,p_column_id=>wwv_flow_api.id(174257772257155941)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173290158471466942)
,p_plug_name=>'Adiciones'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>130
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>12
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    ID_ADICION,',
'    CONTRATO_ID,',
'    FECHA,',
'    VALOR,',
'    PLAZO,',
'    JUSTIFICACION,',
'    OBSERVACIONES',
'FROM INFRA_ADICION',
'WHERE CONTRATO_ID = :P53_ID_CONTRATO'))
,p_plug_source_type=>'NATIVE_IG'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_es_usuario NUMBER;',
'BEGIN',
'',
'    SELECT COUNT(*)',
'    INTO v_es_usuario',
'    FROM APP_USUARIO U',
'    JOIN APP_USUARIO_ROL UR',
'        ON UR.USUARIO_ID = U.ID_USUARIO',
'    JOIN APP_ROL R',
'        ON R.ID_ROL = UR.ROL_ID',
'    WHERE U.ESTADO = ''ACTIVO''',
'    AND R.NOMBRE_ROL = ''Usuario''',
'    AND (',
'        UPPER(U.CORREO) = UPPER(:APP_USER)',
'        OR UPPER(U.USUARIO) = UPPER(:APP_USER)',
'    );',
'',
'    RETURN v_es_usuario = 0;',
'',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Adiciones'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680334567760311)
,p_name=>'ID_ADICION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_ADICION'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>true
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680439466760312)
,p_name=>'FECHA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FECHA'
,p_data_type=>'DATE'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER'
,p_heading=>'Fecha'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>40
,p_value_alignment=>'CENTER'
,p_attribute_04=>'button'
,p_attribute_05=>'N'
,p_attribute_07=>'NONE'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680517324760313)
,p_name=>'VALOR'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'VALOR'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Valor'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>50
,p_value_alignment=>'RIGHT'
,p_attribute_03=>'right'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680607586760314)
,p_name=>'PLAZO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PLAZO'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Plazo'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attribute_03=>'right'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680735410760315)
,p_name=>'JUSTIFICACION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'JUSTIFICACION'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Justificacion'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attribute_01=>'Y'
,p_attribute_02=>'N'
,p_attribute_03=>'N'
,p_attribute_04=>'BOTH'
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680816622760316)
,p_name=>'OBSERVACIONES'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'OBSERVACIONES'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Observaciones'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attribute_01=>'Y'
,p_attribute_02=>'N'
,p_attribute_03=>'N'
,p_attribute_04=>'BOTH'
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>false
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680946460760317)
,p_name=>'CONTRATO_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CONTRATO_ID'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>90
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>false
,p_default_type=>'ITEM'
,p_default_expression=>'P53_ID_CONTRATO'
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173681066152760318)
,p_name=>'APEX$ROW_ACTION'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173681158608760319)
,p_name=>'APEX$ROW_SELECTOR'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attribute_01=>'Y'
,p_attribute_02=>'Y'
,p_attribute_03=>'N'
);
wwv_flow_api.component_end;
end;
/
begin
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>158726421981847908
,p_default_application_id=>172
,p_default_id_offset=>0
,p_default_owner=>'INFRAE'
);
wwv_flow_api.create_interactive_grid(
 p_id=>wwv_flow_api.id(173680244000760310)
,p_internal_uid=>173680244000760310
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_submit_checked_rows=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_add_button_label=>'Crear Adicion'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
);
wwv_flow_api.create_ig_report(
 p_id=>wwv_flow_api.id(173700751776919860)
,p_interactive_grid_id=>wwv_flow_api.id(173680244000760310)
,p_static_id=>'1737008'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_api.create_ig_report_view(
 p_id=>wwv_flow_api.id(173700976517919860)
,p_report_id=>wwv_flow_api.id(173700751776919860)
,p_view_type=>'GRID'
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173701429289919861)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>1
,p_column_id=>wwv_flow_api.id(173680334567760311)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173702366493919863)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>2
,p_column_id=>wwv_flow_api.id(173680439466760312)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173703234953919865)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>3
,p_column_id=>wwv_flow_api.id(173680517324760313)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173704178936919866)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>4
,p_column_id=>wwv_flow_api.id(173680607586760314)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173705045492919868)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>5
,p_column_id=>wwv_flow_api.id(173680735410760315)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173705986061919870)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>6
,p_column_id=>wwv_flow_api.id(173680816622760316)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173706870798919872)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>7
,p_column_id=>wwv_flow_api.id(173680946460760317)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173710709373921578)
,p_view_id=>wwv_flow_api.id(173700976517919860)
,p_display_seq=>0
,p_column_id=>wwv_flow_api.id(173681066152760318)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173290936322466950)
,p_plug_name=>'Seguimiento'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>140
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>12
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    ID_SEGUIMIENTO,',
'    FECHA_SEGUIMIENTO,',
'    SALDO_FINANCIERO,',
'    SALDO_POR_PAGAR,',
'    OBSERVACIONES',
'FROM INFRA_SEGUIMIENTO',
'WHERE CONTRATO_ID = :P53_ID_CONTRATO',
'ORDER BY FECHA_SEGUIMIENTO DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_es_usuario NUMBER;',
'BEGIN',
'',
'    SELECT COUNT(*)',
'    INTO v_es_usuario',
'    FROM APP_USUARIO U',
'    JOIN APP_USUARIO_ROL UR',
'        ON UR.USUARIO_ID = U.ID_USUARIO',
'    JOIN APP_ROL R',
'        ON R.ID_ROL = UR.ROL_ID',
'    WHERE U.ESTADO = ''ACTIVO''',
'    AND R.NOMBRE_ROL = ''Usuario''',
'    AND (',
'        UPPER(U.CORREO) = UPPER(:APP_USER)',
'        OR UPPER(U.USUARIO) = UPPER(:APP_USER)',
'    );',
'',
'    RETURN v_es_usuario = 0;',
'',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_document_header=>'APEX'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Seguimiento'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(173389507881736801)
,p_max_row_count=>'1000000'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF:RTF:EMAIL'
,p_owner=>'ADMIN_INFRAE'
,p_internal_uid=>173389507881736801
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173389614207736802)
,p_db_column_name=>'ID_SEGUIMIENTO'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Id Seguimiento'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173389787874736803)
,p_db_column_name=>'FECHA_SEGUIMIENTO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Fecha Seguimiento'
,p_column_type=>'DATE'
,p_column_alignment=>'CENTER'
,p_tz_dependent=>'N'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173389817275736804)
,p_db_column_name=>'SALDO_FINANCIERO'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Saldo Financiero'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173389928924736805)
,p_db_column_name=>'SALDO_POR_PAGAR'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Saldo Por Pagar'
,p_column_type=>'NUMBER'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173390044354736806)
,p_db_column_name=>'OBSERVACIONES'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Observaciones'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(173397983106738153)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1733980'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_SEGUIMIENTO:FECHA_SEGUIMIENTO:SALDO_FINANCIERO:SALDO_POR_PAGAR:OBSERVACIONES'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173394489313736850)
,p_plug_name=>'Pagos / Comprobantes'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>120
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    CE.ID_COMPROBANTE,',
'    CE.NUMERO,',
'    CE.FECHA,',
'    CE.VALOR,',
'    CE.RP_ID',
'FROM INFRA_COMPROBANTE_EGRESO CE',
'INNER JOIN INFRA_RP RP',
'    ON RP.ID_RP = CE.RP_ID',
'INNER JOIN INFRA_CDP CDP',
'    ON CDP.ID_CDP = RP.CDP_ID',
'WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO'))
,p_plug_source_type=>'NATIVE_IG'
,p_ajax_items_to_submit=>'P53_ID_CONTRATO'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_rp NUMBER;',
'    v_es_usuario NUMBER;',
'BEGIN',
'',
'    SELECT COUNT(*)',
'    INTO v_rp',
'    FROM INFRA_RP RP',
'    JOIN INFRA_CDP CDP',
'        ON CDP.ID_CDP = RP.CDP_ID',
'    WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO;',
'',
'    SELECT COUNT(*)',
'    INTO v_es_usuario',
'    FROM APP_USUARIO U',
'    JOIN APP_USUARIO_ROL UR',
'        ON UR.USUARIO_ID = U.ID_USUARIO',
'    JOIN APP_ROL R',
'        ON R.ID_ROL = UR.ROL_ID',
'    WHERE U.ESTADO = ''ACTIVO''',
'      AND UPPER(R.NOMBRE_ROL) = ''USUARIO''',
'      AND (',
'            UPPER(U.CORREO) = UPPER(:APP_USER)',
'         OR UPPER(U.USUARIO) = UPPER(:APP_USER)',
'      );',
'',
'    RETURN v_rp > 0',
'       AND v_es_usuario = 0;',
'',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Pagos / Comprobantes'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173679482551760302)
,p_name=>'ID_COMPROBANTE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_COMPROBANTE'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>true
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173679571697760303)
,p_name=>'NUMERO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NUMERO'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Numero'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attribute_05=>'BOTH'
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173679635704760304)
,p_name=>'FECHA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FECHA'
,p_data_type=>'DATE'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER'
,p_heading=>'Fecha'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>50
,p_value_alignment=>'CENTER'
,p_attribute_04=>'button'
,p_attribute_05=>'N'
,p_attribute_07=>'NONE'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173679768548760305)
,p_name=>'VALOR'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'VALOR'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Valor'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attribute_03=>'right'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173679811659760306)
,p_name=>'RP_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RP_ID'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Rp Id'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SQL_QUERY'
,p_lov_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    RP.NUMERO,',
'    RP.ID_RP',
'FROM INFRA_RP RP',
'JOIN INFRA_CDP CDP',
'    ON CDP.ID_CDP = RP.CDP_ID',
'WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO',
'ORDER BY RP.FECHA DESC'))
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'LOV'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173679906236760307)
,p_name=>'APEX$ROW_ACTION'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173680018973760308)
,p_name=>'APEX$ROW_SELECTOR'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attribute_01=>'Y'
,p_attribute_02=>'Y'
,p_attribute_03=>'N'
);
wwv_flow_api.create_interactive_grid(
 p_id=>wwv_flow_api.id(173679377807760301)
,p_internal_uid=>173679377807760301
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_submit_checked_rows=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_add_button_label=>'Registrar Pago'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
);
wwv_flow_api.create_ig_report(
 p_id=>wwv_flow_api.id(173685546813775411)
,p_interactive_grid_id=>wwv_flow_api.id(173679377807760301)
,p_static_id=>'1736856'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_api.create_ig_report_view(
 p_id=>wwv_flow_api.id(173685797706775411)
,p_report_id=>wwv_flow_api.id(173685546813775411)
,p_view_type=>'GRID'
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173686260019775414)
,p_view_id=>wwv_flow_api.id(173685797706775411)
,p_display_seq=>1
,p_column_id=>wwv_flow_api.id(173679482551760302)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173687186999775417)
,p_view_id=>wwv_flow_api.id(173685797706775411)
,p_display_seq=>2
,p_column_id=>wwv_flow_api.id(173679571697760303)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173688004947775418)
,p_view_id=>wwv_flow_api.id(173685797706775411)
,p_display_seq=>3
,p_column_id=>wwv_flow_api.id(173679635704760304)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173688901184775420)
,p_view_id=>wwv_flow_api.id(173685797706775411)
,p_display_seq=>4
,p_column_id=>wwv_flow_api.id(173679768548760305)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173689899733775422)
,p_view_id=>wwv_flow_api.id(173685797706775411)
,p_display_seq=>5
,p_column_id=>wwv_flow_api.id(173679811659760306)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173691651546777960)
,p_view_id=>wwv_flow_api.id(173685797706775411)
,p_display_seq=>0
,p_column_id=>wwv_flow_api.id(173679906236760307)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(173681589997760323)
,p_name=>'Alertas del Contrato'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    ''<div class="alerta-contrato alerta-warning">',
'        <span class="fa fa-exclamation-triangle"></span>',
'        '' || alerta || ''',
'     </div>'' AS alerta',
'FROM (',
'    SELECT ''Contrato vencido'' alerta',
'    FROM INFRA_CONTRATO',
'    WHERE ID_CONTRATO = :P53_ID_CONTRATO',
'    AND FECHA_FIN < SYSDATE',
'',
'    UNION ALL',
'',
unistr('    SELECT ''Contrato pr\00F3ximo a vencer'''),
'    FROM INFRA_CONTRATO',
'    WHERE ID_CONTRATO = :P53_ID_CONTRATO',
'    AND FECHA_FIN >= SYSDATE',
'    AND FECHA_FIN <= SYSDATE + 30',
'',
'    UNION ALL',
'',
'    SELECT ''Contrato sin CDP''',
'    FROM DUAL',
'    WHERE NOT EXISTS (',
'        SELECT 1',
'        FROM INFRA_CDP',
'        WHERE CONTRATO_ID = :P53_ID_CONTRATO',
'    )',
'',
'    UNION ALL',
'',
'    SELECT ''Contrato sin RP''',
'    FROM DUAL',
'    WHERE EXISTS (',
'        SELECT 1',
'        FROM INFRA_CDP',
'        WHERE CONTRATO_ID = :P53_ID_CONTRATO',
'    )',
'    AND NOT EXISTS (',
'        SELECT 1',
'        FROM INFRA_RP RP',
'        JOIN INFRA_CDP CDP',
'            ON CDP.ID_CDP = RP.CDP_ID',
'        WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO',
'    )',
'',
'    UNION ALL',
'',
'    SELECT ''Contrato con saldo pendiente por comprometer''',
'    FROM DUAL',
'    WHERE',
'        (',
'            NVL((',
'                SELECT VALOR_INICIAL',
'                FROM INFRA_CONTRATO',
'                WHERE ID_CONTRATO = :P53_ID_CONTRATO',
'            ),0)',
'            +',
'            NVL((',
'                SELECT SUM(VALOR)',
'                FROM INFRA_ADICION',
'                WHERE CONTRATO_ID = :P53_ID_CONTRATO',
'            ),0)',
'        )',
'        >',
'        NVL((',
'            SELECT SUM(RP.VALOR)',
'            FROM INFRA_RP RP',
'            JOIN INFRA_CDP CDP',
'                ON CDP.ID_CDP = RP.CDP_ID',
'            WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO',
'        ),0)',
'',
'    UNION ALL',
'',
'    SELECT ''Existen RP sin comprobantes de egreso''',
'    FROM DUAL',
'    WHERE EXISTS (',
'        SELECT 1',
'        FROM INFRA_RP RP',
'        JOIN INFRA_CDP CDP',
'            ON CDP.ID_CDP = RP.CDP_ID',
'        WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO',
'        AND NOT EXISTS (',
'            SELECT 1',
'            FROM INFRA_COMPROBANTE_EGRESO CE',
'            WHERE CE.RP_ID = RP.ID_RP',
'        )',
'    )',
')'))
,p_ajax_enabled=>'Y'
,p_query_row_template=>wwv_flow_api.id(162703560329467354)
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173681674884760324)
,p_query_column_id=>1
,p_column_alias=>'ALERTA'
,p_column_display_sequence=>10
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173682262811760330)
,p_plug_name=>'CDP del Contrato'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>80
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    ID_CDP,',
'    NUMERO,',
'    FECHA,',
'    VALOR,',
'    PROYECTO_ID,',
'    CONTRATO_ID',
'FROM INFRA_CDP',
'WHERE CONTRATO_ID = :P53_ID_CONTRATO'))
,p_plug_source_type=>'NATIVE_IG'
,p_ajax_items_to_submit=>'P53_ID_CONTRATO'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'FUNCTION_BODY'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_es_usuario NUMBER;',
'BEGIN',
'',
'    SELECT COUNT(*)',
'    INTO v_es_usuario',
'    FROM APP_USUARIO U',
'    JOIN APP_USUARIO_ROL UR',
'        ON UR.USUARIO_ID = U.ID_USUARIO',
'    JOIN APP_ROL R',
'        ON R.ID_ROL = UR.ROL_ID',
'    WHERE U.ESTADO = ''ACTIVO''',
'    AND R.NOMBRE_ROL = ''Usuario''',
'    AND (',
'        UPPER(U.CORREO) = UPPER(:APP_USER)',
'        OR UPPER(U.USUARIO) = UPPER(:APP_USER)',
'    );',
'',
'    RETURN v_es_usuario = 0;',
'',
'END;'))
,p_plug_display_when_cond2=>'PLSQL'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'CDP del Contrato'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173682452271760332)
,p_name=>'ID_CDP'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ID_CDP'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>30
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>true
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173682518543760333)
,p_name=>'NUMERO'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NUMERO'
,p_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Numero'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attribute_05=>'BOTH'
,p_is_required=>true
,p_max_length=>30
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_is_required=>false
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173682600006760334)
,p_name=>'FECHA'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FECHA'
,p_data_type=>'DATE'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER'
,p_heading=>'Fecha'
,p_heading_alignment=>'CENTER'
,p_display_sequence=>50
,p_value_alignment=>'CENTER'
,p_attribute_04=>'button'
,p_attribute_05=>'N'
,p_attribute_07=>'NONE'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173682753964760335)
,p_name=>'VALOR'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'VALOR'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Valor'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attribute_03=>'right'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_is_required=>false
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173682887089760336)
,p_name=>'PROYECTO_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PROYECTO_ID'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>70
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173682960933760337)
,p_name=>'CONTRATO_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CONTRATO_ID'
,p_data_type=>'NUMBER'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_display_sequence=>80
,p_attribute_01=>'Y'
,p_filter_is_required=>false
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_is_primary_key=>false
,p_default_type=>'ITEM'
,p_default_expression=>'P53_ID_CONTRATO'
,p_duplicate_value=>true
,p_include_in_export=>false
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173683074424760338)
,p_name=>'APEX$ROW_ACTION'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
);
wwv_flow_api.create_region_column(
 p_id=>wwv_flow_api.id(173683170826760339)
,p_name=>'APEX$ROW_SELECTOR'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attribute_01=>'Y'
,p_attribute_02=>'Y'
,p_attribute_03=>'N'
);
wwv_flow_api.create_interactive_grid(
 p_id=>wwv_flow_api.id(173682395164760331)
,p_internal_uid=>173682395164760331
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_submit_checked_rows=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_add_button_label=>'Crear CDP'
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
);
wwv_flow_api.create_ig_report(
 p_id=>wwv_flow_api.id(173809338950186865)
,p_interactive_grid_id=>wwv_flow_api.id(173682395164760331)
,p_static_id=>'1738094'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
);
wwv_flow_api.create_ig_report_view(
 p_id=>wwv_flow_api.id(173809500078186867)
,p_report_id=>wwv_flow_api.id(173809338950186865)
,p_view_type=>'GRID'
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173810085811186871)
,p_view_id=>wwv_flow_api.id(173809500078186867)
,p_display_seq=>1
,p_column_id=>wwv_flow_api.id(173682452271760332)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173810979730186875)
,p_view_id=>wwv_flow_api.id(173809500078186867)
,p_display_seq=>2
,p_column_id=>wwv_flow_api.id(173682518543760333)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173811875948186877)
,p_view_id=>wwv_flow_api.id(173809500078186867)
,p_display_seq=>3
,p_column_id=>wwv_flow_api.id(173682600006760334)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173812704650186884)
,p_view_id=>wwv_flow_api.id(173809500078186867)
,p_display_seq=>4
,p_column_id=>wwv_flow_api.id(173682753964760335)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173813634257186892)
,p_view_id=>wwv_flow_api.id(173809500078186867)
,p_display_seq=>5
,p_column_id=>wwv_flow_api.id(173682887089760336)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173814505535186894)
,p_view_id=>wwv_flow_api.id(173809500078186867)
,p_display_seq=>6
,p_column_id=>wwv_flow_api.id(173682960933760337)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_ig_report_column(
 p_id=>wwv_flow_api.id(173816437926190631)
,p_view_id=>wwv_flow_api.id(173809500078186867)
,p_display_seq=>0
,p_column_id=>wwv_flow_api.id(173683074424760338)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173683302345760341)
,p_plug_name=>'Aviso RP'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>90
,p_plug_display_point=>'BODY'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="alerta-contrato alerta-warning">',
'  <span class="fa fa-exclamation-triangle"></span>',
'  Primero debe registrar un CDP para poder crear RP.',
'</div>'))
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'FROM INFRA_CDP',
'WHERE CONTRATO_ID = :P53_ID_CONTRATO'))
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(173683411175760342)
,p_plug_name=>'Aviso Comprobantes'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>110
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="alerta-contrato alerta-warning">',
'  <span class="fa fa-exclamation-triangle"></span>',
'  Primero debe registrar un RP para poder crear comprobantes de egreso.',
'</div>'))
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'FROM INFRA_RP RP',
'JOIN INFRA_CDP CDP',
'    ON CDP.ID_CDP = RP.CDP_ID',
'WHERE CDP.CONTRATO_ID = :P53_ID_CONTRATO'))
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(175543854948306018)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(173287431863466915)
,p_button_name=>'BTN_GENERAR_PDF'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--success'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_image_alt=>'Generar Reporte PDF'
,p_button_position=>'BELOW_BOX'
,p_button_redirect_url=>'javascript:window.print();'
,p_button_css_classes=>'no-print'
);
wwv_flow_api.component_end;
end;
/
begin
wwv_flow_api.component_begin (
 p_version_yyyy_mm_dd=>'2020.10.01'
,p_release=>'20.2.0.00.20'
,p_default_workspace_id=>158726421981847908
,p_default_application_id=>172
,p_default_id_offset=>0
,p_default_owner=>'INFRAE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173287243263466913)
,p_name=>'P53_ID_CONTRATO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(173287154996466912)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174257947189155943)
,p_tabular_form_region_id=>wwv_flow_api.id(173289581354466936)
,p_validation_name=>'vald1'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_valor_cdp NUMBER;',
'    v_total_rp  NUMBER;',
'BEGIN',
'    SELECT VALOR',
'    INTO v_valor_cdp',
'    FROM INFRA_CDP',
'    WHERE ID_CDP = :CDP_ID;',
'',
'    SELECT NVL(SUM(VALOR),0)',
'    INTO v_total_rp',
'    FROM INFRA_RP',
'    WHERE CDP_ID = :CDP_ID',
'    AND ID_RP != NVL(:ID_RP,-1);',
'',
'    RETURN v_total_rp + NVL(:VALOR,0) <= v_valor_cdp;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El valor total de los RP no puede superar el valor del CDP seleccionado.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174258015906155944)
,p_tabular_form_region_id=>wwv_flow_api.id(173682262811760330)
,p_validation_name=>'val1'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN NVL(:VALOR,0) > 0;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El valor del CDP debe ser mayor a cero.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174258184380155945)
,p_tabular_form_region_id=>wwv_flow_api.id(173682262811760330)
,p_validation_name=>'val2'
,p_validation_sequence=>30
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_total_contrato NUMBER;',
'    v_total_cdp NUMBER;',
'BEGIN',
'    SELECT NVL(C.VALOR_INICIAL,0) + NVL((',
'        SELECT SUM(A.VALOR)',
'        FROM INFRA_ADICION A',
'        WHERE A.CONTRATO_ID = C.ID_CONTRATO',
'    ),0)',
'    INTO v_total_contrato',
'    FROM INFRA_CONTRATO C',
'    WHERE C.ID_CONTRATO = :P53_ID_CONTRATO;',
'',
'    SELECT NVL(SUM(VALOR),0)',
'    INTO v_total_cdp',
'    FROM INFRA_CDP',
'    WHERE CONTRATO_ID = :P53_ID_CONTRATO',
'    AND ID_CDP != NVL(:ID_CDP,-1);',
'',
'    RETURN v_total_cdp + NVL(:VALOR,0) <= v_total_contrato;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El total de CDP no puede superar el valor total del contrato.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174258313529155947)
,p_tabular_form_region_id=>wwv_flow_api.id(173289581354466936)
,p_validation_name=>'val-2'
,p_validation_sequence=>40
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN NVL(:VALOR,0) > 0;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El valor del RP debe ser mayor a cero.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174258586129155949)
,p_tabular_form_region_id=>wwv_flow_api.id(173289581354466936)
,p_validation_name=>'val-3'
,p_validation_sequence=>50
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN :CDP_ID IS NOT NULL;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Debe seleccionar un CDP para registrar el RP.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174258677806155950)
,p_tabular_form_region_id=>wwv_flow_api.id(173394489313736850)
,p_validation_name=>'Valid-1'
,p_validation_sequence=>60
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN :RP_ID IS NOT NULL;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Debe seleccionar un RP para registrar el comprobante.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(175542158778306001)
,p_tabular_form_region_id=>wwv_flow_api.id(173394489313736850)
,p_validation_name=>'Valid-2'
,p_validation_sequence=>70
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN NVL(:VALOR,0) > 0;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El valor del comprobante debe ser mayor a cero.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(175542267156306002)
,p_tabular_form_region_id=>wwv_flow_api.id(173394489313736850)
,p_validation_name=>'Valid-3'
,p_validation_sequence=>80
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_valor_rp NUMBER;',
'    v_total_pagado NUMBER;',
'BEGIN',
'    SELECT VALOR',
'    INTO v_valor_rp',
'    FROM INFRA_RP',
'    WHERE ID_RP = :RP_ID;',
'',
'    SELECT NVL(SUM(VALOR),0)',
'    INTO v_total_pagado',
'    FROM INFRA_COMPROBANTE_EGRESO',
'    WHERE RP_ID = :RP_ID',
'    AND ID_COMPROBANTE != NVL(:ID_COMPROBANTE,-1);',
'',
'    RETURN v_total_pagado + NVL(:VALOR,0) <= v_valor_rp;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El total de comprobantes no puede superar el valor del RP seleccionado.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(175542310815306003)
,p_tabular_form_region_id=>wwv_flow_api.id(173290158471466942)
,p_validation_name=>'valid1'
,p_validation_sequence=>90
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN NVL(:VALOR,0) > 0;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('El valor de la adici\00F3n debe ser mayor a cero.')
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(175542598038306005)
,p_tabular_form_region_id=>wwv_flow_api.id(173290158471466942)
,p_validation_name=>'valid2'
,p_validation_sequence=>100
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN NVL(:PLAZO,0) >= 0;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El plazo adicional no puede ser negativo.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(175542676767306006)
,p_tabular_form_region_id=>wwv_flow_api.id(173290158471466942)
,p_validation_name=>'valid3'
,p_validation_sequence=>110
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN LENGTH(TRIM(:JUSTIFICACION)) >= 10;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('Debe registrar una justificaci\00F3n v\00E1lida para la adici\00F3n.')
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173394386754736849)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(173289581354466936)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'RP del Contrato - Save Interactive Grid Data'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173680134714760309)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(173394489313736850)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Pagos / Comprobantes - Save Interactive Grid Data'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173681243208760320)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(173290158471466942)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Adiciones - Save Interactive Grid Data'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173683264003760340)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(173682262811760330)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'CDP del Contrato - Save Interactive Grid Data'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
