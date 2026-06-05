prompt --application/pages/page_00009
begin
--   Manifest
--     PAGE: 00009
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
 p_id=>9
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Infra Proyecto'
,p_alias=>'INFRA-PROYECTO'
,p_page_mode=>'MODAL'
,p_step_title=>'Infra Proyecto'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_page_template_options=>'#DEFAULT#'
,p_dialog_chained=>'N'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260603143850'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162842257178467991)
,p_plug_name=>'Infra Proyecto'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162646291661467305)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ID_PROYECTO,',
'       NOMBRE_PROYECTO,',
'       ESTADO_PROYECTO,',
'       VIGENCIA_PROYECTO,',
'       MODALIDAD_PROYECTO,',
'       ALCANCE_PROYECTO,',
'       OBJETO_PROYECTO,',
'       VALOR_PROYECTO,',
'       OBSERVACIONES,',
'       SECTOR_ID,',
'       SECRETARIA_ID,',
'       BPIN,',
'       SEDE_ID,',
'       SUPERVISOR_ID,',
'       APOYO_SUPERVISION_ID,',
'       ETNIA,',
'       ID_ESTADO',
'  from INFRA_PROYECTO'))
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162850126822468220)
,p_plug_name=>'Buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162647224236467306)
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_attribute_01=>'N'
,p_attribute_02=>'TEXT'
,p_attribute_03=>'Y'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162850524998468221)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(162850126822468220)
,p_button_name=>'CANCEL'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_image_alt=>'Cancelar'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_warn_on_unsaved_changes=>null
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162852130876468223)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(162850126822468220)
,p_button_name=>'DELETE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_image_alt=>'Eliminar'
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_redirect_url=>'javascript:apex.confirm(htmldb_delete_message,''DELETE'');'
,p_button_execute_validations=>'N'
,p_button_condition=>'P9_ID_PROYECTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162852597481468223)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(162850126822468220)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Aplicar Cambios'
,p_button_position=>'REGION_TEMPLATE_NEXT'
,p_button_condition=>'P9_ID_PROYECTO'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162852955919468226)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(162850126822468220)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar'
,p_button_position=>'REGION_TEMPLATE_NEXT'
,p_button_condition=>'P9_ID_PROYECTO'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162842631771467992)
,p_name=>'P9_ID_PROYECTO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Id Proyecto'
,p_source=>'ID_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_label_alignment=>'RIGHT'
,p_field_template=>wwv_flow_api.id(162736372945467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162843086568468039)
,p_name=>'P9_NOMBRE_PROYECTO'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Nombre Proyecto'
,p_source=>'NOMBRE_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>200
,p_field_template=>wwv_flow_api.id(162736372945467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162843361464468063)
,p_name=>'P9_ID_ESTADO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Estado'
,p_source=>'ID_ESTADO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    NOMBRE_ESTADO AS display_value,',
'    ID_ESTADO AS return_value',
'FROM INFRA_ESTADO_PROYECTO',
'ORDER BY NOMBRE_ESTADO'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(162736372945467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162843794622468081)
,p_name=>'P9_VIGENCIA_PROYECTO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Vigencia Proyecto'
,p_source=>'VIGENCIA_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    TO_CHAR(2010 + LEVEL - 1) AS display_value,',
'    TO_CHAR(2010 + LEVEL - 1) AS return_value',
'FROM dual',
'CONNECT BY 2010 + LEVEL - 1 <= EXTRACT(YEAR FROM SYSDATE) + 1',
'ORDER BY 1 DESC'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162844111553468097)
,p_name=>'P9_MODALIDAD_PROYECTO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>160
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_source=>'MODALIDAD_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_display_when_type=>'NEVER'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162844516148468113)
,p_name=>'P9_ALCANCE_PROYECTO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>170
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Alcance Proyecto'
,p_source=>'ALCANCE_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>300
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162844949123468129)
,p_name=>'P9_OBJETO_PROYECTO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>180
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Objeto Proyecto'
,p_source=>'OBJETO_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>500
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_api.id(162736372945467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162845242168468145)
,p_name=>'P9_VALOR_PROYECTO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Valor Proyecto'
,p_format_mask=>'999G999G999G999'
,p_source=>'VALOR_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>wwv_flow_api.id(162736372945467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_03=>'right'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162845602149468171)
,p_name=>'P9_OBSERVACIONES'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>150
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Observaciones'
,p_source=>'OBSERVACIONES'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>500
,p_cHeight=>5
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
,p_attribute_02=>'N'
,p_attribute_03=>'N'
,p_attribute_04=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162846024648468195)
,p_name=>'P9_SECTOR_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Sector'
,p_source=>'SECTOR_ID'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'INFRA_SECTOR.NOMBRE_SECTOR'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_display_when_type=>'NEVER'
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162846426437468216)
,p_name=>'P9_SECRETARIA_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Secretaria'
,p_source=>'SECRETARIA_ID'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'INFRA_SECRETARIA.NOMBRE_SECRETARIA'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170383259597239546)
,p_name=>'P9_BPIN'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Bpin'
,p_source=>'BPIN'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>20
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170383391553239547)
,p_name=>'P9_SEDE_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>' Sede'
,p_source=>'SEDE_ID'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT nombre_sede AS display_value,',
'       id_sede AS return_value',
'FROM infra_sede',
'WHERE institucion_id = :P9_INSTITUCION_ID',
'ORDER BY nombre_sede'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P9_INSTITUCION_ID'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170383400659239548)
,p_name=>'P9_SUPERVISOR_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Supervisor '
,p_source=>'SUPERVISOR_ID'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    NOMBRE_SUPERVISOR,',
'    ID_SUPERVISOR',
'FROM INFRA_SUPERVISOR',
'WHERE TIPO_SUPERVISOR = ''SUPERVISOR''',
'ORDER BY NOMBRE_SUPERVISOR'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170383531101239549)
,p_name=>'P9_APOYO_SUPERVISION_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Apoyo Supervision '
,p_source=>'APOYO_SUPERVISION_ID'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    NOMBRE_SUPERVISOR,',
'    ID_SUPERVISOR',
'FROM INFRA_SUPERVISOR',
'WHERE TIPO_SUPERVISOR = ''APOYO SUPERVISION''',
'ORDER BY NOMBRE_SUPERVISOR'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170383601027239550)
,p_name=>'P9_ETNIA'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Etnia'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'BOTH'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(171541986541950424)
,p_name=>'P9_ID_MUNICIPIO'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Municipio'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT M.NOMBRE_MUNICIPIO,',
'       M.ID_MUNICIPIO',
'FROM MUNICIPIO M',
'JOIN INFRA_DEPARTAMENTO D',
'    ON M.DEPARTAMENTO_ID = D.ID_DEPARTAMENTO',
'WHERE D.NOMBRE_DEPARTAMENTO = ''CAUCA''',
'ORDER BY M.NOMBRE_MUNICIPIO'))
,p_lov_display_null=>'YES'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172831684864958524)
,p_name=>'P9_ESTADO_PROYECTO'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>190
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_item_source_plug_id=>wwv_flow_api.id(162842257178467991)
,p_source=>'ESTADO_PROYECTO'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(172832112522958529)
,p_name=>'P9_INSTITUCION_ID'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(162842257178467991)
,p_prompt=>'Institucion '
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT nombre_ie AS display_value,',
'       id_institucion AS return_value',
'FROM institucion',
'WHERE municipio_id = :P9_ID_MUNICIPIO',
'ORDER BY nombre_ie'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P9_ID_MUNICIPIO'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'POPUP'
,p_attribute_02=>'FIRST_ROWSET'
,p_attribute_03=>'N'
,p_attribute_04=>'N'
,p_attribute_05=>'N'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174255639302155920)
,p_validation_name=>'VAL1'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_count NUMBER;',
'BEGIN',
'    SELECT COUNT(*)',
'    INTO v_count',
'    FROM INFRA_PROYECTO',
'    WHERE BPIN = :P9_BPIN',
'    AND ID_PROYECTO != NVL(:P9_ID_PROYECTO,0);',
'',
'    RETURN v_count = 0;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Ya existe un formulario con este BPIN'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174255794896155921)
,p_validation_name=>'VAL2'
,p_validation_sequence=>20
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN NVL(:P9_VALOR_PROYECTO,0) > 0;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El valor del proyecto debe ser mayor a cero.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174255877619155922)
,p_validation_name=>'VAL3'
,p_validation_sequence=>30
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN :P9_VIGENCIA_PROYECTO >= EXTRACT(YEAR FROM SYSDATE);',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('La vigencia del proyecto no puede ser menor al a\00F1o actual.')
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174255907684155923)
,p_validation_name=>'VAL4'
,p_validation_sequence=>40
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN LENGTH(TRIM(:P9_NOMBRE_PROYECTO)) >= 10;',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'El nombre del proyecto debe tener al menos 10 caracteres.'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(174256137759155925)
,p_validation_name=>'VAL5'
,p_validation_sequence=>50
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    RETURN NVL(:PXX_SUPERVISOR_ID,-1) != NVL(:PXX_APOYO_SUPERVISION_ID,-1);',
'END;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>unistr('El supervisor y el apoyo a la supervisi\00F3n no pueden ser la misma persona.')
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_da_event(
 p_id=>wwv_flow_api.id(162850633686468221)
,p_name=>'Cancel Dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_api.id(162850524998468221)
,p_bind_type=>'bind'
,p_bind_event_type=>'click'
);
wwv_flow_api.create_page_da_action(
 p_id=>wwv_flow_api.id(162851442086468222)
,p_event_id=>wwv_flow_api.id(162850633686468221)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_action=>'NATIVE_DIALOG_CANCEL'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(162853648588468228)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(162842257178467991)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Infra Proyecto'
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(162854041219468229)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(162853293840468226)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(162842257178467991)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Infra Proyecto'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(172831731612958525)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar Nombre estado'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'    SELECT nombre_estado',
'    INTO :P9_ESTADO_PROYECTO',
'    FROM infra_estado_proyecto',
'    WHERE id_estado = :P9_ID_ESTADO;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
