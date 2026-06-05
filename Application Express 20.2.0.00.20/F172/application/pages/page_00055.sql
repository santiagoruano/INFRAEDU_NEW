prompt --application/pages/page_00055
begin
--   Manifest
--     PAGE: 00055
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
 p_id=>55
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>unistr('Formulario Asignaci\00F3n Proyecto')
,p_alias=>unistr('FORMULARIO-ASIGNACI\00D3N-PROYECTO')
,p_step_title=>unistr('Formulario Asignaci\00F3n Proyecto')
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>'var htmldb_delete_message=''"DELETE_CONFIRM_MSG"'';'
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260513115902'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(163836468833045517)
,p_plug_name=>unistr('Formulario Asignaci\00F3n Proyecto')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>10
,p_plug_display_point=>'BODY'
,p_query_type=>'TABLE'
,p_query_table=>'INFRA_CONTRATO_PROYECTO_SEDE'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(163840017631045600)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_api.id(163836468833045517)
,p_button_name=>'SAVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'REGION_TEMPLATE_CHANGE'
,p_button_condition=>'P55_ID_CPS'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(163838861614045596)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(163836468833045517)
,p_button_name=>'CANCEL'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_image_alt=>'Cancel'
,p_button_position=>'REGION_TEMPLATE_CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:54:&SESSION.::&DEBUG.:::'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(163840498646045600)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(163836468833045517)
,p_button_name=>'CREATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'REGION_TEMPLATE_CREATE'
,p_button_condition=>'P55_ID_CPS'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(163839666645045600)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_api.id(163836468833045517)
,p_button_name=>'DELETE'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_image_alt=>'Delete'
,p_button_position=>'REGION_TEMPLATE_DELETE'
,p_button_redirect_url=>'javascript:apex.confirm(htmldb_delete_message,''DELETE'');'
,p_button_execute_validations=>'N'
,p_button_condition=>'P55_ID_CPS'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
);
wwv_flow_api.create_page_branch(
 p_id=>wwv_flow_api.id(163840757454045601)
,p_branch_action=>'f?p=&APP_ID.:54:&SESSION.::&DEBUG.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(163836877979045518)
,p_name=>'P55_ID_CPS'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(163836468833045517)
,p_item_source_plug_id=>wwv_flow_api.id(163836468833045517)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Id Cps'
,p_source=>'ID_CPS'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_HIDDEN'
,p_label_alignment=>'RIGHT'
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(163837134768045569)
,p_name=>'P55_CONTRATO_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(163836468833045517)
,p_item_source_plug_id=>wwv_flow_api.id(163836468833045517)
,p_prompt=>'Contrato '
,p_source=>'CONTRATO_ID'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT NUMERO_CONTRATO, ID_CONTRATO',
'FROM INFRA_CONTRATO',
'ORDER BY NUMERO_CONTRATO'))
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
 p_id=>wwv_flow_api.id(163837578463045595)
,p_name=>'P55_PROYECTO_SEDE_ID'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(163836468833045517)
,p_item_source_plug_id=>wwv_flow_api.id(163836468833045517)
,p_prompt=>'Proyecto Sede '
,p_source=>'PROYECTO_SEDE_ID'
,p_source_type=>'REGION_SOURCE_COLUMN'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ',
'    SUBSTR(P.NOMBRE_PROYECTO || '' - '' || S.NOMBRE_SEDE, 1, 200) AS DISPLAY_VALUE,',
'    PS.ID_PROY_SEDE AS RETURN_VALUE',
'FROM INFRA_PROYECTO_SEDE PS',
'JOIN INFRA_PROYECTO P',
'    ON PS.PROYECTO_ID = P.ID_PROYECTO',
'JOIN INFRA_SEDE S',
'    ON PS.SEDE_ID = S.ID_SEDE',
'ORDER BY P.NOMBRE_PROYECTO, S.NOMBRE_SEDE'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attribute_01=>'NONE'
,p_attribute_02=>'N'
);
wwv_flow_api.create_page_validation(
 p_id=>wwv_flow_api.id(161336246742572738)
,p_validation_name=>'Valid-1'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT 1',
'FROM INFRA_CONTRATO_PROYECTO_SEDE',
'WHERE CONTRATO_ID = :P55_CONTRATO_ID',
'AND PROYECTO_SEDE_ID = :P55_PROYECTO_SEDE_ID',
'AND ID_CPS != NVL(:P55_ID_CPS,0)'))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>unistr('Ese contrato ya est\00E1 asignado a ese proyecto-sede.')
,p_always_execute=>'Y'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(163841660839045601)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_api.id(163836468833045517)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>unistr('Process form Formulario Asignaci\00F3n Proyecto')
,p_attribute_01=>'REGION_SOURCE'
,p_attribute_05=>'Y'
,p_attribute_06=>'Y'
,p_attribute_08=>'Y'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(163841269746045601)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_api.id(163836468833045517)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>unistr('Initialize form Formulario Asignaci\00F3n Proyecto')
);
wwv_flow_api.component_end;
end;
/
