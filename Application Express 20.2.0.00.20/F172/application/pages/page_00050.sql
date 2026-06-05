prompt --application/pages/page_00050
begin
--   Manifest
--     PAGE: 00050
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
 p_id=>50
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>'Detalle Proyecto'
,p_alias=>'DETALLE-PROYECTO'
,p_step_title=>'Detalle Proyecto'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260524212413'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(170380117504239515)
,p_plug_name=>unistr('Informaci\00F3n Proyecto')
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>wwv_flow_api.id(162649448272467307)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_grid_column_span=>12
,p_plug_display_point=>'BODY'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    P.NOMBRE_PROYECTO,',
'    M.NOMBRE_MUNICIPIO AS MUNICIPIO,',
'    I.NOMBRE_IE || '' - '' || S.NOMBRE_SEDE AS INSTITUCION,',
'    P.VIGENCIA_PROYECTO AS ANIO,',
'    NVL(C.NUMERO_CONTRATO, ''SIN CONTRATO'') AS NUMERO_CONTRATO,',
'    NVL(C.VALOR_TOTAL, NVL(C.VALOR_INICIAL, P.VALOR_PROYECTO)) AS VALOR,',
'    EP.NOMBRE_ESTADO AS ESTADO,',
'    NVL(C.AVANCE_FISICO,0) AS AVANCE_FISICO,',
'',
'    ROUND(',
'        NVL(SUM(CE.VALOR),0) /',
'        NULLIF(NVL(C.VALOR_TOTAL, NVL(C.VALOR_INICIAL, P.VALOR_PROYECTO)),0) * 100,',
'        0',
'    ) AS AVANCE_PRESUPUESTAL,',
'',
'    (',
'        SELECT LISTAGG(NUMERO, CHR(10)) WITHIN GROUP (ORDER BY FECHA)',
'        FROM INFRA_CDP',
'        WHERE PROYECTO_ID = P.ID_PROYECTO',
'    ) AS NUMERO_CDP,',
'',
'    (',
'        SELECT LISTAGG(''$ '' || TO_CHAR(VALOR, ''FM999G999G999G999''), CHR(10)) WITHIN GROUP (ORDER BY FECHA)',
'        FROM INFRA_CDP',
'        WHERE PROYECTO_ID = P.ID_PROYECTO',
'    ) AS VALOR_CDP,',
'',
'    (',
'        SELECT LISTAGG(TO_CHAR(FECHA, ''DD/MM/YYYY''), CHR(10)) WITHIN GROUP (ORDER BY FECHA)',
'        FROM INFRA_CDP',
'        WHERE PROYECTO_ID = P.ID_PROYECTO',
'    ) AS FECHA_CDP,',
'',
'    (',
'        SELECT LISTAGG(NUMERO, CHR(10)) WITHIN GROUP (ORDER BY FECHA)',
'        FROM INFRA_RP',
'        WHERE CONTRATO_ID = C.ID_CONTRATO',
'    ) AS NUMERO_RP,',
'',
'    (',
'        SELECT LISTAGG(''$ '' || TO_CHAR(VALOR, ''FM999G999G999G999''), CHR(10)) WITHIN GROUP (ORDER BY FECHA)',
'        FROM INFRA_RP',
'        WHERE CONTRATO_ID = C.ID_CONTRATO',
'    ) AS VALOR_RP,',
'',
'    (',
'        SELECT LISTAGG(TO_CHAR(FECHA, ''DD/MM/YYYY''), CHR(10)) WITHIN GROUP (ORDER BY FECHA)',
'        FROM INFRA_RP',
'        WHERE CONTRATO_ID = C.ID_CONTRATO',
'    ) AS FECHA_RP,',
'',
'    TO_CHAR(C.FECHA_FIRMA, ''DD/MM/YYYY'') AS FECHA_FIRMA,',
'    TO_CHAR(C.FECHA_INICIO, ''DD/MM/YYYY'') AS FECHA_INICIO',
'',
'FROM INFRA_PROYECTO P',
'LEFT JOIN INFRA_SEDE S',
'    ON P.SEDE_ID = S.ID_SEDE',
'LEFT JOIN INSTITUCION I',
'    ON S.INSTITUCION_ID = I.ID_INSTITUCION',
'LEFT JOIN MUNICIPIO M',
'    ON I.MUNICIPIO_ID = M.ID_MUNICIPIO',
'LEFT JOIN INFRA_ESTADO_PROYECTO EP',
'    ON P.ID_ESTADO = EP.ID_ESTADO',
'LEFT JOIN INFRA_CONTRATO C',
'    ON C.PROYECTO_ID = P.ID_PROYECTO',
'LEFT JOIN INFRA_RP RP',
'    ON C.ID_CONTRATO = RP.CONTRATO_ID',
'LEFT JOIN INFRA_COMPROBANTE_EGRESO CE',
'    ON RP.ID_RP = CE.RP_ID',
'WHERE P.ID_PROYECTO = TO_NUMBER(:P50_ID_PROYECTO)',
'AND (',
'    :P50_ID_CONTRATO IS NULL',
'    OR C.ID_CONTRATO = TO_NUMBER(:P50_ID_CONTRATO)',
')',
'GROUP BY',
'    P.ID_PROYECTO,',
'    P.NOMBRE_PROYECTO,',
'    M.NOMBRE_MUNICIPIO,',
'    I.NOMBRE_IE,',
'    S.NOMBRE_SEDE,',
'    P.VIGENCIA_PROYECTO,',
'    C.ID_CONTRATO,',
'    C.NUMERO_CONTRATO,',
'    C.VALOR_TOTAL,',
'    C.VALOR_INICIAL,',
'    P.VALOR_PROYECTO,',
'    EP.NOMBRE_ESTADO,',
'    C.AVANCE_FISICO,',
'    C.FECHA_FIRMA,',
'    C.FECHA_INICIO'))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_ajax_items_to_submit=>'P50_ID_PROYECTO,P50_ID_CONTRATO'
,p_plug_query_num_rows_type=>'SCROLL'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_show_total_row_count=>false
);
wwv_flow_api.create_card(
 p_id=>wwv_flow_api.id(170380256915239516)
,p_region_id=>wwv_flow_api.id(170380117504239515)
,p_layout_type=>'GRID'
,p_title_adv_formatting=>false
,p_title_column_name=>'NOMBRE_PROYECTO'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'NUMERO_CONTRATO'
,p_body_adv_formatting=>true
,p_body_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div style="padding:10px;">',
'',
'  <div style="display:grid;grid-template-columns:repeat(5,minmax(120px,1fr));gap:20px;margin-bottom:25px;">',
'    <div><div style="color:#666;font-size:12px;">Municipio</div><div style="font-weight:600;font-size:18px;">&MUNICIPIO.</div></div>',
unistr('    <div><div style="color:#666;font-size:12px;">Instituci\00F3n</div><div style="font-weight:600;font-size:16px;">&INSTITUCION.</div></div>'),
unistr('    <div><div style="color:#666;font-size:12px;">A\00F1o</div><div style="font-weight:600;font-size:18px;">&ANIO.</div></div>'),
'    <div><div style="color:#666;font-size:12px;">Contrato</div><div style="font-weight:600;font-size:18px;">&NUMERO_CONTRATO.</div></div>',
'    <div>',
'      <div style="color:#666;font-size:12px;">Estado</div>',
'      <div style="display:inline-block;padding:6px 12px;border-radius:20px;background:#dbeafe;color:#2563eb;font-weight:600;">',
'        &ESTADO.',
'      </div>',
'    </div>',
'  </div>',
'',
'  <div style="font-size:14px;color:#666;margin-bottom:5px;">Valor Contrato</div>',
'  <div style="font-size:32px;font-weight:700;color:#1d4ed8;margin-bottom:30px;">$ &VALOR.</div>',
'',
'  <div style="display:grid;grid-template-columns:1fr 1fr;gap:30px;margin-bottom:30px;">',
'    <div>',
unistr('      <div style="font-weight:600;margin-bottom:10px;">Avance F\00EDsico</div>'),
'      <progress value="&AVANCE_FISICO." max="100" style="width:100%;height:18px;"></progress>',
'      <div style="margin-top:8px;font-weight:700;font-size:18px;">&AVANCE_FISICO.%</div>',
'    </div>',
'',
'    <div>',
'      <div style="font-weight:600;margin-bottom:10px;">Avance Presupuestal</div>',
'      <progress value="&AVANCE_PRESUPUESTAL." max="100" style="width:100%;height:18px;"></progress>',
'      <div style="margin-top:8px;font-weight:700;font-size:18px;">&AVANCE_PRESUPUESTAL.%</div>',
'    </div>',
'  </div>',
'',
'  <hr style="margin:25px 0;">',
'',
'  <h3>Certificado de Disponibilidad Presupuestal (CDP)</h3>',
'  <div style="background:#eef5ff;padding:16px;border-radius:12px;display:grid;grid-template-columns:1fr 1fr 1fr;gap:16px;margin-bottom:20px;">',
'    <div style="white-space:pre-line;"><br><b>&NUMERO_CDP.</b></div>',
'    <div style="white-space:pre-line;"><br><b>&VALOR_CDP.</b></div>',
'    <div style="white-space:pre-line;"><br><b>&FECHA_CDP.</b></div>',
'  </div>',
'',
'  <h3>Registro Presupuestal (RP)</h3>',
'  <div style="background:#edfdf3;padding:16px;border-radius:12px;display:grid;grid-template-columns:1fr 1fr 1fr;gap:16px;margin-bottom:20px;">',
'    <div style="white-space:pre-line;"><br><b>&NUMERO_RP.</b></div>',
'    <div style="white-space:pre-line;"><br><b>&VALOR_RP.</b></div>',
'    <div style="white-space:pre-line;"><br><b>&FECHA_RP.</b></div>',
'  </div>',
'',
'  <h3>Fechas Importantes</h3>',
'  <div style="display:grid;grid-template-columns:1fr 1fr;gap:20px;">',
unistr('    <div><small>Fecha Suscripci\00F3n Contrato</small><br><b>&FECHA_FIRMA.</b></div>'),
'    <div><small>Fecha Acta Inicio</small><br><b>&FECHA_INICIO.</b></div>',
'  </div>',
'',
'</div>'))
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(170380301426239517)
,p_plug_name=>'New'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>40
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_plug_display_condition_type=>'NEVER'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170380422389239518)
,p_name=>'P50_ID_PROYECTO'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_api.id(170380301426239517)
,p_use_cache_before_default=>'NO'
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(170383070187239544)
,p_name=>'P50_ID_CONTRATO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(170380301426239517)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.component_end;
end;
/
