prompt --application/pages/page_00011
begin
--   Manifest
--     PAGE: 00011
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
 p_id=>11
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Expediente Contractual'
,p_alias=>'EXPEDIENTE-CONTRACTUAL'
,p_step_title=>'Expediente Contractual'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260514153045'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(161336367028572739)
,p_name=>unistr('Informaci\00F3n Contrato')
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    NUMERO_CONTRATO,',
'    PROCESO_CONTRATO,',
'    FECHA_FIRMA,',
'    FECHA_INICIO,',
'    FECHA_TERMINACION,',
'    VALOR_INICIAL,',
'    VALOR_ANTICIPO,',
'    AVANCE_FISICO,',
'    OBSERVACIONES',
'FROM INFRA_CONTRATO',
'WHERE ID_CONTRATO = :P11_ID_CONTRATO'))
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
 p_id=>wwv_flow_api.id(161336515119572741)
,p_query_column_id=>1
,p_column_alias=>'NUMERO_CONTRATO'
,p_column_display_sequence=>10
,p_column_heading=>'Numero Contrato'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161336636536572742)
,p_query_column_id=>2
,p_column_alias=>'PROCESO_CONTRATO'
,p_column_display_sequence=>20
,p_column_heading=>'Proceso Contrato'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161336758196572743)
,p_query_column_id=>3
,p_column_alias=>'FECHA_FIRMA'
,p_column_display_sequence=>30
,p_column_heading=>'Fecha Firma'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161336834997572744)
,p_query_column_id=>4
,p_column_alias=>'FECHA_INICIO'
,p_column_display_sequence=>40
,p_column_heading=>'Fecha Inicio'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161336999590572745)
,p_query_column_id=>5
,p_column_alias=>'FECHA_TERMINACION'
,p_column_display_sequence=>50
,p_column_heading=>'Fecha Terminacion'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161337067707572746)
,p_query_column_id=>6
,p_column_alias=>'VALOR_INICIAL'
,p_column_display_sequence=>60
,p_column_heading=>'Valor Inicial'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161337126019572747)
,p_query_column_id=>7
,p_column_alias=>'VALOR_ANTICIPO'
,p_column_display_sequence=>70
,p_column_heading=>'Valor Anticipo'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161337288695572748)
,p_query_column_id=>8
,p_column_alias=>'AVANCE_FISICO'
,p_column_display_sequence=>80
,p_column_heading=>'Avance Fisico'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(161337391801572749)
,p_query_column_id=>9
,p_column_alias=>'OBSERVACIONES'
,p_column_display_sequence=>90
,p_column_heading=>'Observaciones'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(161337474905572750)
,p_name=>'CDP Asociados'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    NUMERO,',
'    FECHA,',
'    VALOR',
'FROM INFRA_CDP',
'WHERE CONTRATO_ID = :P11_ID_CONTRATO'))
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
 p_id=>wwv_flow_api.id(166329927764130401)
,p_query_column_id=>1
,p_column_alias=>'NUMERO'
,p_column_display_sequence=>10
,p_column_heading=>'Numero'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166330083582130402)
,p_query_column_id=>2
,p_column_alias=>'FECHA'
,p_column_display_sequence=>20
,p_column_heading=>'Fecha'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166330140685130403)
,p_query_column_id=>3
,p_column_alias=>'VALOR'
,p_column_display_sequence=>30
,p_column_heading=>'Valor'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(166330289298130404)
,p_name=>'RP Asociados'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>50
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    R.NUMERO,',
'    R.FECHA,',
'    R.VALOR',
'FROM INFRA_RP R',
'JOIN INFRA_CDP C',
'ON R.CDP_ID = C.ID_CDP',
'WHERE C.CONTRATO_ID = :P11_ID_CONTRATO'))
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
 p_id=>wwv_flow_api.id(166330324692130405)
,p_query_column_id=>1
,p_column_alias=>'NUMERO'
,p_column_display_sequence=>10
,p_column_heading=>'Numero'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166330424069130406)
,p_query_column_id=>2
,p_column_alias=>'FECHA'
,p_column_display_sequence=>20
,p_column_heading=>'Fecha'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166330586072130407)
,p_query_column_id=>3
,p_column_alias=>'VALOR'
,p_column_display_sequence=>30
,p_column_heading=>'Valor'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(166330666800130408)
,p_name=>'Comprobantes Asociados'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>60
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    CE.NUMERO,',
'    CE.FECHA,',
'    CE.VALOR',
'FROM INFRA_COMPROBANTE_EGRESO CE',
'JOIN INFRA_RP R',
'ON CE.RP_ID = R.ID_RP',
'JOIN INFRA_CDP C',
'ON R.CDP_ID = C.ID_CDP',
'WHERE C.CONTRATO_ID = :P11_ID_CONTRATO'))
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
 p_id=>wwv_flow_api.id(166330788093130409)
,p_query_column_id=>1
,p_column_alias=>'NUMERO'
,p_column_display_sequence=>10
,p_column_heading=>'Numero'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166330814765130410)
,p_query_column_id=>2
,p_column_alias=>'FECHA'
,p_column_display_sequence=>20
,p_column_heading=>'Fecha'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166330955438130411)
,p_query_column_id=>3
,p_column_alias=>'VALOR'
,p_column_display_sequence=>30
,p_column_heading=>'Valor'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(166331024905130412)
,p_name=>'Seguimiento Asociado'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>70
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    FECHA_SEGUIMIENTO,',
'    SALDO_FINANCIERO,',
'    SALDO_POR_PAGAR,',
'    OBSERVACIONES',
'FROM INFRA_SEGUIMIENTO',
'WHERE CONTRATO_ID = :P11_ID_CONTRATO'))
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
 p_id=>wwv_flow_api.id(166331183372130413)
,p_query_column_id=>1
,p_column_alias=>'FECHA_SEGUIMIENTO'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha Seguimiento'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166331291142130414)
,p_query_column_id=>2
,p_column_alias=>'SALDO_FINANCIERO'
,p_column_display_sequence=>20
,p_column_heading=>'Saldo Financiero'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166331313756130415)
,p_query_column_id=>3
,p_column_alias=>'SALDO_POR_PAGAR'
,p_column_display_sequence=>30
,p_column_heading=>'Saldo Por Pagar'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166331436542130416)
,p_query_column_id=>4
,p_column_alias=>'OBSERVACIONES'
,p_column_display_sequence=>40
,p_column_heading=>'Observaciones'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(166331509084130417)
,p_name=>'Adicion Asociada'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>80
,p_include_in_reg_disp_sel_yn=>'Y'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    FECHA,',
'    VALOR,',
'    PLAZO,',
'    JUSTIFICACION,',
'    OBSERVACIONES',
'FROM INFRA_ADICION',
'WHERE CONTRATO_ID = :P11_ID_CONTRATO'))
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
 p_id=>wwv_flow_api.id(166331638840130418)
,p_query_column_id=>1
,p_column_alias=>'FECHA'
,p_column_display_sequence=>10
,p_column_heading=>'Fecha'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166331751822130419)
,p_query_column_id=>2
,p_column_alias=>'VALOR'
,p_column_display_sequence=>20
,p_column_heading=>'Valor'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166331810311130420)
,p_query_column_id=>3
,p_column_alias=>'PLAZO'
,p_column_display_sequence=>30
,p_column_heading=>'Plazo'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166331956673130421)
,p_query_column_id=>4
,p_column_alias=>'JUSTIFICACION'
,p_column_display_sequence=>40
,p_column_heading=>'Justificacion'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(166332048956130422)
,p_query_column_id=>5
,p_column_alias=>'OBSERVACIONES'
,p_column_display_sequence=>50
,p_column_heading=>'Observaciones'
,p_use_as_row_header=>'N'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(166332123667130423)
,p_plug_name=>'Resumen Financiero'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162649448272467307)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    ''Valor Contrato'' TITLE,',
'    TO_CHAR(VALOR_INICIAL,''$999G999G999'') SUBTITLE,',
'    ''fa fa-money'' ICON_CLASS',
'FROM INFRA_CONTRATO',
'WHERE ID_CONTRATO = :P11_ID_CONTRATO',
'',
'UNION ALL',
'',
'SELECT ',
'    ''Anticipo'',',
'    TO_CHAR(VALOR_ANTICIPO,''$999G999G999''),',
'    ''fa fa-bank''',
'FROM INFRA_CONTRATO',
'WHERE ID_CONTRATO = :P11_ID_CONTRATO',
'',
'UNION ALL',
'',
'SELECT ',
unistr('    ''Avance F\00EDsico'','),
'    AVANCE_FISICO || ''%'',',
'    ''fa fa-line-chart''',
'FROM INFRA_CONTRATO',
'WHERE ID_CONTRATO = :P11_ID_CONTRATO'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(166332216825130424)
,p_region_id=>wwv_flow_api.id(166332123667130423)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'TITLE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'SUBTITLE'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'DYNAMIC_CLASS'
,p_icon_class_column_name=>'ICON_CLASS'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(166332343935130425)
,p_plug_name=>'Estado del Contrato'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162649448272467307)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    CASE',
'        WHEN FECHA_TERMINACION < SYSDATE THEN ''VENCIDO''',
'        WHEN FECHA_TERMINACION <= SYSDATE + 30 THEN ''POR VENCER''',
'        ELSE ''VIGENTE''',
'    END ESTADO,',
'',
'    CASE',
'        WHEN FECHA_TERMINACION < SYSDATE THEN ',
'            ''fa fa-times-circle text-danger''',
'        WHEN FECHA_TERMINACION <= SYSDATE + 30 THEN',
'            ''fa fa-exclamation-triangle text-warning''',
'        ELSE',
'            ''fa fa-check-circle text-success''',
'    END ICON_CLASS,',
'',
'    TO_CHAR(FECHA_TERMINACION,''DD/MM/YYYY'') FECHA_FIN',
'',
'FROM INFRA_CONTRATO',
'WHERE ID_CONTRATO = :P11_ID_CONTRATO'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(166332458337130426)
,p_region_id=>wwv_flow_api.id(166332343935130425)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'ESTADO'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'FECHA_FIN'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'DYNAMIC_CLASS'
,p_icon_class_column_name=>'ICON_CLASS'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(166333951723130441)
,p_plug_name=>'Grafica Financiera'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>90
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(166334013668130442)
,p_region_id=>wwv_flow_api.id(166333951723130441)
,p_chart_type=>'bar'
,p_height=>'400'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(166334126755130443)
,p_chart_id=>wwv_flow_api.id(166334013668130442)
,p_seq=>10
,p_name=>'seris1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Contrato'' LABEL,',
'       VALOR_INICIAL VALUE',
'FROM INFRA_CONTRATO',
'WHERE ID_CONTRATO = :P11_ID_CONTRATO',
'',
'UNION ALL',
'',
'SELECT ''Anticipo'',',
'       VALOR_ANTICIPO',
'FROM INFRA_CONTRATO',
'WHERE ID_CONTRATO = :P11_ID_CONTRATO',
'',
'UNION ALL',
'',
'SELECT ''Adiciones'',',
'       NVL(SUM(VALOR),0)',
'FROM INFRA_ADICION',
'WHERE CONTRATO_ID = :P11_ID_CONTRATO'))
,p_ajax_items_to_submit=>'P11_ID_CONTRATO'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(166334393649130445)
,p_chart_id=>wwv_flow_api.id(166334013668130442)
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(166334271426130444)
,p_chart_id=>wwv_flow_api.id(166334013668130442)
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'off'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(161336497492572740)
,p_name=>'P11_ID_CONTRATO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(161336367028572739)
,p_item_default=>'1'
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.component_end;
end;
/
