prompt --application/pages/page_00010
begin
--   Manifest
--     PAGE: 00010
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
 p_id=>10
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Dashboard'
,p_alias=>'DASHBOARD'
,p_step_title=>'Dashboard'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.dash-wrap{',
'    padding:20px;',
'}',
'',
'.dash-title h1{',
'    font-size:34px;',
'    color:#1565c0;',
'    margin-bottom:4px;',
'}',
'',
'.dash-title p{',
'    color:#666;',
'    font-size:16px;',
'    margin-bottom:25px;',
'}',
'',
'.dash-kpis{',
'    display:grid;',
'    grid-template-columns:repeat(auto-fit,minmax(260px,1fr));',
'    gap:22px;',
'}',
'',
'.dash-card{',
'    background:white;',
'    border-radius:18px;',
'    padding:28px;',
'    box-shadow:0 6px 18px rgba(0,0,0,.08);',
'    border-left:7px solid #1565c0;',
'}',
'',
'.dash-label{',
'    display:block;',
'    color:#666;',
'    font-size:15px;',
'    font-weight:600;',
'}',
'',
'.dash-value{',
'    display:block;',
'    margin-top:12px;',
'    font-size:32px;',
'    font-weight:800;',
'    color:#1565c0;',
'}',
'',
'.alert-card{',
'    border-left-color:#f5a623;',
'}'))
,p_page_template_options=>'#DEFAULT#'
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
,p_last_upd_yyyymmddhh24miss=>'20260603184319'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162876416761468256)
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
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(174253946421155903)
,p_plug_name=>'Dashboard Ejecutivo'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162649448272467307)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    ''Total Proyectos'' TITLE,',
'    COUNT(*) SUBTITLE,',
'    ''fa fa-diagram-project'' ICON_CLASS',
'FROM INFRA_PROYECTO',
'',
'UNION ALL',
'',
'SELECT',
'    ''Total Contratos'',',
'    COUNT(*),',
'    ''fa fa-briefcase''',
'FROM INFRA_CONTRATO',
'',
'UNION ALL',
'',
'SELECT',
'    ''Municipios'',',
'    COUNT(*),',
'    ''fa fa-map''',
'FROM MUNICIPIO',
'',
'UNION ALL',
'',
'SELECT',
'    ''Instituciones'',',
'    COUNT(*),',
'    ''fa fa-school''',
'FROM INSTITUCION',
'',
'UNION ALL',
'',
'SELECT',
unistr('    ''En Ejecuci\00F3n'','),
'    COUNT(*),',
'    ''fa fa-cogs''',
'FROM INFRA_PROYECTO P',
'JOIN INFRA_ESTADO_PROYECTO EP',
'    ON EP.ID_ESTADO = P.ID_ESTADO',
unistr('WHERE UPPER(EP.NOMBRE_ESTADO) = ''EN EJECUCI\00D3N'''),
'',
'UNION ALL',
'',
'SELECT',
'    ''Liquidado'',',
'    COUNT(*),',
'    ''fa fa-check-circle''',
'FROM INFRA_PROYECTO P',
'JOIN INFRA_ESTADO_PROYECTO EP',
'    ON EP.ID_ESTADO = P.ID_ESTADO',
'WHERE UPPER(EP.NOMBRE_ESTADO) = ''LIQUIDADO''',
'',
'UNION ALL',
'',
'SELECT',
unistr('    ''Planeaci\00F3n'','),
'    COUNT(*),',
'    ''fa fa-clock-o''',
'FROM INFRA_PROYECTO P',
'JOIN INFRA_ESTADO_PROYECTO EP',
'    ON EP.ID_ESTADO = P.ID_ESTADO',
unistr('WHERE UPPER(EP.NOMBRE_ESTADO) = ''PLANEACI\00D3N'''),
'',
'UNION ALL',
'',
'SELECT',
'    ''Suspendido'',',
'    COUNT(*),',
'    ''fa fa-pause-circle''',
'FROM INFRA_PROYECTO P',
'JOIN INFRA_ESTADO_PROYECTO EP',
'    ON EP.ID_ESTADO = P.ID_ESTADO',
'WHERE UPPER(EP.NOMBRE_ESTADO) = ''SUSPENDIDO''',
'',
'UNION ALL',
'',
'SELECT',
'    ''Terminado'',',
'    COUNT(*),',
'    ''fa fa-flag''',
'FROM INFRA_PROYECTO P',
'JOIN INFRA_ESTADO_PROYECTO EP',
'    ON EP.ID_ESTADO = P.ID_ESTADO',
'WHERE UPPER(EP.NOMBRE_ESTADO) = ''TERMINADO'';'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(174255304328155917)
,p_region_id=>wwv_flow_api.id(174253946421155903)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'TITLE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'SUBTITLE'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'STATIC_CLASS'
,p_icon_css_classes=>'#ICON_CLASS#'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(339723536945922576)
,p_plug_name=>unistr('Inversi\00F3n por Sector')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>50
,p_plug_new_grid_row=>false
,p_plug_display_point=>'BODY'
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(173246703601584948)
,p_region_id=>wwv_flow_api.id(339723536945922576)
,p_chart_type=>'bar'
,p_height=>'400'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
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
,p_show_label=>false
,p_show_row=>false
,p_show_start=>false
,p_show_end=>false
,p_show_progress=>false
,p_show_baseline=>false
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_show_gauge_value=>false
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(173248424872584948)
,p_chart_id=>wwv_flow_api.id(173246703601584948)
,p_seq=>10
,p_name=>unistr('Inversi\00F3n')
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    NVL(SEC.NOMBRE_SECTOR,''SIN SECTOR'') AS LABEL,',
'    SUM(NVL(P.VALOR_PROYECTO,0)) AS VALUE',
'FROM INFRA_PROYECTO P',
'LEFT JOIN INFRA_SECTOR SEC',
'    ON SEC.ID_SECTOR = P.SECTOR_ID',
'GROUP BY SEC.NOMBRE_SECTOR',
'ORDER BY VALUE DESC'))
,p_max_row_count=>20
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(173247238782584948)
,p_chart_id=>wwv_flow_api.id(173246703601584948)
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
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(173247878223584948)
,p_chart_id=>wwv_flow_api.id(173246703601584948)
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
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(339847007827552908)
,p_plug_name=>'Contratos por Proyecto'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>60
,p_plug_display_point=>'BODY'
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(175992499530246794)
,p_region_id=>wwv_flow_api.id(339847007827552908)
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
,p_show_label=>false
,p_show_row=>false
,p_show_start=>false
,p_show_end=>false
,p_show_progress=>false
,p_show_baseline=>false
,p_legend_rendered=>'off'
,p_show_gauge_value=>false
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(175994171917246796)
,p_chart_id=>wwv_flow_api.id(175992499530246794)
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    PR.NOMBRE_PROYECTO AS LABEL,',
'    COUNT(C.ID_CONTRATO) AS VALUE',
'FROM INFRA_PROYECTO PR',
'LEFT JOIN INFRA_CONTRATO C',
'    ON C.PROYECTO_ID = PR.ID_PROYECTO',
'GROUP BY PR.NOMBRE_PROYECTO',
'ORDER BY VALUE DESC'))
,p_max_row_count=>20
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(175993568911246795)
,p_chart_id=>wwv_flow_api.id(175992499530246794)
,p_axis=>'y'
,p_is_rendered=>'on'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(175992920105246795)
,p_chart_id=>wwv_flow_api.id(175992499530246794)
,p_axis=>'x'
,p_is_rendered=>'on'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(339852345989559821)
,p_plug_name=>'Distribucion Contratos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>70
,p_plug_display_point=>'BODY'
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(175995021150253699)
,p_region_id=>wwv_flow_api.id(339852345989559821)
,p_chart_type=>'pie'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_show_label=>true
,p_show_row=>true
,p_show_start=>true
,p_show_end=>true
,p_show_progress=>true
,p_show_baseline=>true
,p_legend_rendered=>'off'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_horizontal_grid=>'auto'
,p_vertical_grid=>'auto'
,p_gauge_orientation=>'circular'
,p_gauge_plot_area=>'on'
,p_show_gauge_value=>true
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(175995576194253699)
,p_chart_id=>wwv_flow_api.id(175995021150253699)
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    NUMERO_CONTRATO LABEL,',
'    VALOR_INICIAL VALUE',
'FROM INFRA_CONTRATO'))
,p_max_row_count=>20
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'LABEL'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(339855222535561282)
,p_plug_name=>'Avance Fisico Contratos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>80
,p_plug_new_grid_row=>false
,p_plug_display_point=>'BODY'
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(175996463234255159)
,p_region_id=>wwv_flow_api.id(339855222535561282)
,p_chart_type=>'bar'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_position=>'auto'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_show_label=>true
,p_show_row=>true
,p_show_start=>true
,p_show_end=>true
,p_show_progress=>true
,p_show_baseline=>true
,p_legend_rendered=>'off'
,p_legend_position=>'auto'
,p_overview_rendered=>'off'
,p_horizontal_grid=>'auto'
,p_vertical_grid=>'auto'
,p_gauge_orientation=>'circular'
,p_gauge_plot_area=>'on'
,p_show_gauge_value=>true
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(175998193989255160)
,p_chart_id=>wwv_flow_api.id(175996463234255159)
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    NUMERO_CONTRATO LABEL,',
'    AVANCE_FISICO VALUE',
'FROM INFRA_CONTRATO'))
,p_max_row_count=>20
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(175997562052255159)
,p_chart_id=>wwv_flow_api.id(175996463234255159)
,p_axis=>'y'
,p_is_rendered=>'on'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(175996983643255159)
,p_chart_id=>wwv_flow_api.id(175996463234255159)
,p_axis=>'x'
,p_is_rendered=>'on'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(342197106587399550)
,p_plug_name=>'Proyectos por Municipio'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>30
,p_plug_display_point=>'BODY'
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(173242760117582219)
,p_region_id=>wwv_flow_api.id(342197106587399550)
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
,p_show_label=>false
,p_show_row=>false
,p_show_start=>false
,p_show_end=>false
,p_show_progress=>false
,p_show_baseline=>false
,p_legend_rendered=>'off'
,p_show_gauge_value=>false
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(173244418228582220)
,p_chart_id=>wwv_flow_api.id(173242760117582219)
,p_seq=>10
,p_name=>'Proyectos'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    M.NOMBRE_MUNICIPIO AS LABEL,',
'    COUNT(P.ID_PROYECTO) AS VALUE',
'FROM INFRA_PROYECTO P',
'LEFT JOIN INFRA_SEDE S',
'    ON S.ID_SEDE = P.SEDE_ID',
'LEFT JOIN INSTITUCION I',
'    ON I.ID_INSTITUCION = S.INSTITUCION_ID',
'LEFT JOIN MUNICIPIO M',
'    ON M.ID_MUNICIPIO = I.MUNICIPIO_ID',
'GROUP BY M.NOMBRE_MUNICIPIO',
'ORDER BY VALUE DESC'))
,p_max_row_count=>20
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(173243823316582220)
,p_chart_id=>wwv_flow_api.id(173242760117582219)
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
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_jet_chart_axis(
 p_id=>wwv_flow_api.id(173243260288582219)
,p_chart_id=>wwv_flow_api.id(173242760117582219)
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
,p_zoom_order_seconds=>false
,p_zoom_order_minutes=>false
,p_zoom_order_hours=>false
,p_zoom_order_days=>false
,p_zoom_order_weeks=>false
,p_zoom_order_months=>false
,p_zoom_order_quarters=>false
,p_zoom_order_years=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(342201245295401313)
,p_plug_name=>'Estados de Proyectos'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>false
,p_plug_display_point=>'BODY'
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_jet_chart(
 p_id=>wwv_flow_api.id(173245329687583983)
,p_region_id=>wwv_flow_api.id(342201245295401313)
,p_chart_type=>'pie'
,p_height=>'400'
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hide_and_show_behavior=>'withRescale'
,p_hover_behavior=>'dim'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'none'
,p_fill_multi_series_gaps=>false
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>false
,p_show_value=>true
,p_show_label=>false
,p_show_row=>false
,p_show_start=>false
,p_show_end=>false
,p_show_progress=>false
,p_show_baseline=>false
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_show_gauge_value=>false
);
wwv_flow_api.create_jet_chart_series(
 p_id=>wwv_flow_api.id(173245864598583983)
,p_chart_id=>wwv_flow_api.id(173245329687583983)
,p_seq=>10
,p_name=>'Estados de proyecto '
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    EP.NOMBRE_ESTADO AS LABEL,',
'    COUNT(P.ID_PROYECTO) AS VALUE',
'FROM INFRA_ESTADO_PROYECTO EP',
'LEFT JOIN INFRA_PROYECTO P',
'    ON P.ID_ESTADO = EP.ID_ESTADO',
'GROUP BY EP.NOMBRE_ESTADO',
'ORDER BY EP.NOMBRE_ESTADO'))
,p_max_row_count=>20
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'LABEL'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(342473653560594761)
,p_name=>'Alertas Contratos'
,p_template=>wwv_flow_api.id(162674620437467328)
,p_display_sequence=>90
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
 p_id=>wwv_flow_api.id(175999069884257154)
,p_query_column_id=>1
,p_column_alias=>'NUMERO_CONTRATO'
,p_column_display_sequence=>10
,p_column_heading=>'Numero Contrato'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(175999458346257154)
,p_query_column_id=>2
,p_column_alias=>'NOMBRE_PROYECTO'
,p_column_display_sequence=>20
,p_column_heading=>'Nombre Proyecto'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(175999850778257158)
,p_query_column_id=>3
,p_column_alias=>'FECHA_FIN'
,p_column_display_sequence=>30
,p_column_heading=>'Fecha Fin'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(176000211095257158)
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
