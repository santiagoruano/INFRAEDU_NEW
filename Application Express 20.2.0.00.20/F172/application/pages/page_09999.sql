prompt --application/pages/page_09999
begin
--   Manifest
--     PAGE: 09999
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
 p_id=>9999
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'SECOP Infraestructura - Sign In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Centra el logo usando Flexbox */',
'.logo-login {',
'  display: flex;',
'  justify-content: center;',
'  margin-bottom: 1rem;',
'}',
'',
'/* Aplica estilo directamente a la imagen */',
'.logo-login img {',
'  width: 385px;',
'  height: auto;',
'  display: block;',
'}',
'/* 1. IMPORTAR FUENTE INSTITUCIONAL DEL LOGO */',
'@import url(''https://fonts.googleapis.com/css2?family=Montserrat:wght@700;800&display=swap'');',
'',
unistr('/* 2. CONTENEDOR PRINCIPAL DEL LOGO Y T\00CDTULO */'),
'.logo-login {',
'  display: flex !important;',
'  flex-direction: column !important;',
'  align-items: center !important;',
'  justify-content: center !important;',
'  text-align: center !important;',
'  margin-bottom: 2rem !important;',
'  width: 100% !important;',
'}',
'',
unistr('/* 3. CONFIGURACI\00D3N DE LA IMAGEN (LOGO) */'),
'.logo-login img {',
'  width: 385px !important;',
'  height: auto !important;',
'  display: block !important;',
'  order: 1 !important;',
'  margin: 0 auto !important;',
'}',
'',
unistr('/* 4. CONFIGURACI\00D3N DEL T\00CDTULO (DEBAJO Y CENTRADO) */'),
'.logo-login::after {',
'  content: "SED INFRAESTRUCTURA" !important;',
'  display: block !important;',
'  order: 2 !important;',
'  font-family: ''Montserrat'', sans-serif !important;',
'  font-size: 24px !important;',
'  font-weight: 800 !important;',
'  color: #1A1A1A !important;',
'  margin-top: 20px !important;',
'  letter-spacing: -0.5px !important;',
'  width: 100% !important;',
'  text-transform: uppercase !important;',
'}'))
,p_step_template=>wwv_flow_api.id(162626395868467290)
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260603183959'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162780640933467461)
,p_plug_name=>'SECOP Infraestructura'
,p_region_template_options=>'#DEFAULT#:t-Login-region--headerHidden'
,p_plug_template=>wwv_flow_api.id(162673326016467327)
,p_plug_display_sequence=>10
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'TEXT'
,p_attribute_03=>'Y'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(162785347106467469)
,p_plug_name=>'Language Selector'
,p_parent_plug_id=>wwv_flow_api.id(162780640933467461)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162646291661467305)
,p_plug_display_sequence=>20
,p_plug_display_point=>'BODY'
,p_plug_source=>'apex_lang.emit_language_selector_list;'
,p_plug_source_type=>'NATIVE_PLSQL'
,p_plug_query_num_rows=>15
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(162783455815467467)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_api.id(162780640933467461)
,p_button_name=>'LOGIN'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_is_hot=>'Y'
,p_button_image_alt=>unistr('Iniciar Sesi\00F3n')
,p_button_position=>'REGION_TEMPLATE_NEXT'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162781045997467462)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(162780640933467461)
,p_prompt=>'Usuario'
,p_placeholder=>'Username'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_field_template=>wwv_flow_api.id(162735758276467379)
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'N'
,p_attribute_02=>'N'
,p_attribute_04=>'TEXT'
,p_attribute_05=>'NONE'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162781427369467463)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(162780640933467461)
,p_prompt=>unistr('Contrase\00F1a')
,p_placeholder=>'Password'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_field_template=>wwv_flow_api.id(162735758276467379)
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(162782521878467465)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(162780640933467461)
,p_prompt=>'Remember username'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'LOGIN_REMEMBER_USERNAME'
,p_lov=>'.'||wwv_flow_api.id(162781738142467464)||'.'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>wwv_flow_api.id(162735758276467379)
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>',
'If you select this checkbox, the application will save your username in a persistent browser cookie named "LOGIN_USERNAME_COOKIE".',
'When you go to the login page the next time,',
'the username field will be automatically populated with this value.',
'</p>',
'<p>',
'If you deselect this checkbox and your username is already saved in the cookie,',
'the application will overwrite it with an empty value.',
'You can also use your browser''s developer tools to completely remove the cookie.',
'</p>'))
,p_attribute_01=>'1'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(175973851233034801)
,p_name=>'P9999_LOGO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(162780640933467461)
,p_item_default=>unistr('#APP_IMAGES#Logos-Gobernacio\00B4n-del-Cauca-horizontal.png')
,p_display_as=>'NATIVE_DISPLAY_IMAGE'
,p_field_template=>wwv_flow_api.id(162736035409467379)
,p_item_css_classes=>'logo-login'
,p_item_template_options=>'#DEFAULT#'
,p_attribute_01=>'URL'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(162784244914467468)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex_authentication.send_login_username_cookie (',
'    p_username => lower(:P9999_USERNAME),',
'    p_consent  => :P9999_REMEMBER = ''Y'' );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(162783842702467467)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Login'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'apex_authentication.login(',
'    p_username => :P9999_USERNAME,',
'    p_password => :P9999_PASSWORD );'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(162785010982467468)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_attribute_01=>'CLEAR_CACHE_CURRENT_PAGE'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(162784684620467468)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
);
wwv_flow_api.component_end;
end;
/
