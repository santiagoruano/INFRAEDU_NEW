prompt --application/pages/page_00008
begin
--   Manifest
--     PAGE: 00008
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
 p_id=>8
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Banco de Proyectos'
,p_alias=>'PROYECTOS'
,p_step_title=>'Banco de Proyectos'
,p_autocomplete_on_off=>'OFF'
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
,p_last_upd_yyyymmddhh24miss=>'20260603190929'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162832849336467953)
,p_plug_name=>'Infra Proyectoes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162672710899467324)
,p_plug_display_sequence=>20
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'   APEX_ITEM.CHECKBOX2(',
'    p_idx   => 10,',
'    p_value => P.ID_PROYECTO',
') AS SELECCIONAR,',
'    P.ID_PROYECTO,',
'    NULL AS AGREGAR_CONTRATO,',
'    NULL AS VER_CONTRATOS,',
'    P.NOMBRE_PROYECTO,',
'    EP.NOMBRE_ESTADO AS ESTADO_PROYECTO,',
'    P.VIGENCIA_PROYECTO,',
'    P.VALOR_PROYECTO,',
'    P.BPIN,',
'    SEC.NOMBRE_SECRETARIA AS SECRETARIA,',
'    M.NOMBRE_MUNICIPIO AS MUNICIPIO,',
'    I.NOMBRE_IE AS INSTITUCION,',
'    SD.NOMBRE_SEDE AS SEDE,',
'    SUP.NOMBRE_SUPERVISOR AS SUPERVISOR,',
'    APO.NOMBRE_SUPERVISOR AS APOYO_SUPERVISION',
'FROM INFRA_PROYECTO P',
'LEFT JOIN INFRA_ESTADO_PROYECTO EP',
'    ON P.ID_ESTADO = EP.ID_ESTADO',
'LEFT JOIN INFRA_SECRETARIA SEC',
'    ON P.SECRETARIA_ID = SEC.ID_SECRETARIA',
'LEFT JOIN INFRA_SEDE SD',
'    ON P.SEDE_ID = SD.ID_SEDE',
'LEFT JOIN INSTITUCION I',
'    ON SD.INSTITUCION_ID = I.ID_INSTITUCION',
'LEFT JOIN MUNICIPIO M',
'    ON I.MUNICIPIO_ID = M.ID_MUNICIPIO',
'LEFT JOIN INFRA_SUPERVISOR SUP',
'    ON P.SUPERVISOR_ID = SUP.ID_SUPERVISOR',
'LEFT JOIN INFRA_SUPERVISOR APO',
'    ON P.APOYO_SUPERVISION_ID = APO.ID_SUPERVISOR'))
,p_plug_source_type=>'NATIVE_IR'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_prn_page_header=>'Proyectos'
);
wwv_flow_api.create_worksheet(
 p_id=>wwv_flow_api.id(162832976048467953)
,p_name=>'Proyectos'
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:EMAIL:XLSX:PDF:RTF'
,p_detail_link=>'f?p=&APP_ID.:9:&APP_SESSION.:::9:P9_ID_PROYECTO:\#ID_PROYECTO#\'
,p_detail_link_text=>'<span class="fa fa-edit" aria-hidden="true"></span>'
,p_owner=>'ADMIN_INFRAE'
,p_internal_uid=>162832976048467953
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162833346855467954)
,p_db_column_name=>'ID_PROYECTO'
,p_display_order=>20
,p_column_identifier=>'A'
,p_column_label=>'Id Proyecto'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(171540879780950413)
,p_db_column_name=>'BPIN'
,p_display_order=>30
,p_column_identifier=>'L'
,p_column_label=>'Bpin'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162833720767467954)
,p_db_column_name=>'NOMBRE_PROYECTO'
,p_display_order=>40
,p_column_identifier=>'B'
,p_column_label=>'Nombre Proyecto'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162834135049467955)
,p_db_column_name=>'ESTADO_PROYECTO'
,p_display_order=>50
,p_column_identifier=>'C'
,p_column_label=>'Estado Proyecto'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162834594696467955)
,p_db_column_name=>'VIGENCIA_PROYECTO'
,p_display_order=>60
,p_column_identifier=>'D'
,p_column_label=>'Vigencia Proyecto'
,p_column_type=>'NUMBER'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(162836116927467956)
,p_db_column_name=>'VALOR_PROYECTO'
,p_display_order=>70
,p_column_identifier=>'H'
,p_column_label=>'Valor Proyecto'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(171541544112950420)
,p_db_column_name=>'SECRETARIA'
,p_display_order=>80
,p_column_identifier=>'Q'
,p_column_label=>'Secretaria'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(171542419584950429)
,p_db_column_name=>'SUPERVISOR'
,p_display_order=>90
,p_column_identifier=>'X'
,p_column_label=>'Supervisor'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(171542638159950431)
,p_db_column_name=>'MUNICIPIO'
,p_display_order=>100
,p_column_identifier=>'Z'
,p_column_label=>'Municipio'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(171542740358950432)
,p_db_column_name=>'APOYO_SUPERVISION'
,p_display_order=>110
,p_column_identifier=>'AA'
,p_column_label=>'Apoyo Supervision'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(171542819278950433)
,p_db_column_name=>'INSTITUCION'
,p_display_order=>120
,p_column_identifier=>'AB'
,p_column_label=>'Institucion'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(172832235362958530)
,p_db_column_name=>'SEDE'
,p_display_order=>130
,p_column_identifier=>'AC'
,p_column_label=>'Sede'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(172832531343958533)
,p_db_column_name=>'AGREGAR_CONTRATO'
,p_display_order=>140
,p_column_identifier=>'AD'
,p_column_label=>'Agregar Contrato'
,p_column_link=>'f?p=&APP_ID.:51:&SESSION.::&DEBUG.:51:P51_PROYECTO_ID:#ID_PROYECTO#'
,p_column_linktext=>'<span class="fa fa-plus-circle"></span> Agregar Contrato'
,p_column_link_attr=>'class="t-Button t-Button--success t-Button--small"'
,p_column_type=>'STRING'
,p_security_scheme=>wwv_flow_api.id(163387367984794053)
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173286996898466910)
,p_db_column_name=>'VER_CONTRATOS'
,p_display_order=>150
,p_column_identifier=>'AE'
,p_column_label=>'Ver Contratos'
,p_column_link=>'f?p=&APP_ID.:52:&SESSION.::&DEBUG.:52:P52_ID_PROYECTO:#ID_PROYECTO#'
,p_column_linktext=>'<span class="fa fa-eye"></span> Ver Contratos'
,p_column_link_attr=>'class="t-Button t-Button--primary t-Button--small"'
,p_column_type=>'STRING'
);
wwv_flow_api.create_worksheet_column(
 p_id=>wwv_flow_api.id(173684148623760349)
,p_db_column_name=>'SELECCIONAR'
,p_display_order=>160
,p_column_identifier=>'AF'
,p_column_label=>'Seleccionar'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
);
wwv_flow_api.create_worksheet_rpt(
 p_id=>wwv_flow_api.id(163124019835470075)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'1631241'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SELECCIONAR:VER_CONTRATOS:AGREGAR_CONTRATO:NOMBRE_PROYECTO:BPIN:MUNICIPIO:INSTITUCION:ESTADO_PROYECTO:VIGENCIA_PROYECTO:VALOR_PROYECTO:SECRETARIA:SUPERVISOR:APOYO_SUPERVISION:SEDE:'
,p_sort_column_1=>'NOMBRE_PROYECTO'
,p_sort_direction_1=>'ASC'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162839702227467963)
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
 p_id=>wwv_flow_api.id(173923424054582201)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(162839702227467963)
,p_button_name=>'BTN_REPORTE_PDF'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--success'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_image_alt=>'Generar Reporte '
,p_button_position=>'BELOW_BOX'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162838916783467962)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(162832849336467953)
,p_button_name=>'RESET_REPORT'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'t-Button--iconLeft'
,p_button_template_id=>wwv_flow_api.id(162737289724467379)
,p_button_image_alt=>'Actualizar'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:RR::'
,p_icon_css_classes=>'fa-undo-alt'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162841511174467965)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(162832849336467953)
,p_button_name=>'CREATE'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--warning'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Nuevo '
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&SESSION.::&DEBUG.:9'
,p_security_scheme=>wwv_flow_api.id(163387367984794053)
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(173923720241582204)
,p_branch_name=>'Go To Page 54'
,p_branch_action=>'f?p=&APP_ID.:54:&SESSION.::&DEBUG.::P54_PROYECTOS:&P8_PROYECTOS_SELECCIONADOS.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'BEFORE_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_api.id(173923424054582201)
,p_branch_sequence=>10
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173684286197760350)
,p_name=>'P8_PROYECTOS_SELECCIONADOS'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(162832849336467953)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(162840687857467964)
,p_name=>'Edit Report - Dialog Closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_api.id(162832849336467953)
,p_bind_type=>'bind'
,p_bind_event_type=>'apexafterclosedialog'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(162841121754467965)
,p_event_id=>wwv_flow_api.id(162840687857467964)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_api.id(162832849336467953)
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(173923531979582202)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar proyectos seleccionados'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    :P8_PROYECTOS_SELECCIONADOS := NULL;',
'',
'    FOR i IN 1 .. APEX_APPLICATION.G_F10.COUNT LOOP',
'        IF :P8_PROYECTOS_SELECCIONADOS IS NULL THEN',
'            :P8_PROYECTOS_SELECCIONADOS := APEX_APPLICATION.G_F10(i);',
'        ELSE',
'            :P8_PROYECTOS_SELECCIONADOS :=',
'                :P8_PROYECTOS_SELECCIONADOS || '':'' || APEX_APPLICATION.G_F10(i);',
'        END IF;',
'    END LOOP;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_api.id(173923424054582201)
);
wwv_flow_api.component_end;
end;
/
