prompt --application/pages/page_00054
begin
--   Manifest
--     PAGE: 00054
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
 p_id=>54
,p_user_interface_id=>wwv_flow_api.id(162759832881467401)
,p_name=>unistr('Asignaci\00F3n Proyecto a Contrato')
,p_alias=>unistr('ASIGNACI\00D3N-PROYECTO-A-CONTRATO')
,p_step_title=>unistr('Asignaci\00F3n Proyecto a Contrato')
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.reporte-completo{',
'    padding:20px;',
'    background:#f7f7f7;',
'}',
'',
'.reporte-header{',
'    display:flex;',
'    align-items:center;',
'    gap:25px;',
'    padding:25px;',
'    background:white;',
'    border-radius:18px;',
'    margin-bottom:25px;',
'    border-bottom:4px solid #1565c0;',
'}',
'',
'.reporte-titulo h1{',
'    font-size:36px;',
'    color:#1565c0;',
'    margin:8px 0 0 0;',
'}',
'',
'.reporte-titulo h2{',
'    margin:0;',
'    font-size:22px;',
'}',
'',
'.reporte-titulo h3{',
'    margin:4px 0;',
'    color:#666;',
'    font-size:20px;',
'}',
'',
'.fecha-reporte{',
'    color:#666;',
'    font-size:14px;',
'    margin-top:8px;',
'}',
'',
'.kpi-container{',
'    display:flex;',
'    gap:20px;',
'    flex-wrap:wrap;',
'    margin-bottom:25px;',
'}',
'',
'.kpi-card{',
'    background:white;',
'    border-radius:18px;',
'    padding:28px;',
'    min-width:260px;',
'    box-shadow:0 6px 18px rgba(0,0,0,.08);',
'    border-left:7px solid #1565c0;',
'}',
'',
'.kpi-title{',
'    display:block;',
'    color:#666;',
'    font-size:15px;',
'    font-weight:600;',
'}',
'',
'.kpi-value{',
'    display:block;',
'    margin-top:12px;',
'    font-size:34px;',
'    font-weight:bold;',
'    color:#1565c0;',
'}',
'',
'.avance-box{',
'    background:white;',
'    border-radius:18px;',
'    padding:28px;',
'    margin-bottom:25px;',
'    box-shadow:0 4px 14px rgba(0,0,0,.08);',
'}',
'',
'.avance-title{',
'    font-size:22px;',
'    font-weight:700;',
'    margin-bottom:20px;',
'}',
'',
'.avance-bar{',
'    width:100%;',
'    background:#dfe3e8;',
'    border-radius:30px;',
'    overflow:hidden;',
'    height:38px;',
'}',
'',
'.avance-fill{',
'    background:#1565c0;',
'    height:38px;',
'    color:white;',
'    font-weight:bold;',
'    text-align:center;',
'    line-height:38px;',
'}',
'',
'.resumen-box{',
'    background:white;',
'    border-radius:18px;',
'    padding:28px;',
'    margin-bottom:25px;',
'    border-left:7px solid #1565c0;',
'    box-shadow:0 4px 14px rgba(0,0,0,.08);',
'}',
'',
'.resumen-box h2{',
'    margin-top:0;',
'    color:#111;',
'}',
'',
'.resumen-box p{',
'    font-size:16px;',
'    line-height:1.6;',
'}',
'',
'.section-title{',
'    font-size:28px;',
'    font-weight:bold;',
'    color:#1565c0;',
'    margin-top:35px;',
'    margin-bottom:18px;',
'    border-bottom:3px solid #1565c0;',
'    padding-bottom:10px;',
'}',
'',
'.info-grid{',
'    display:grid;',
'    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));',
'    gap:20px;',
'    margin-bottom:25px;',
'}',
'',
'.info-card{',
'    background:white;',
'    border-radius:16px;',
'    padding:24px;',
'    box-shadow:0 4px 14px rgba(0,0,0,.08);',
'    border-top:5px solid #1565c0;',
'}',
'',
'.info-label{',
'    display:block;',
'    color:#666;',
'    font-size:15px;',
'    margin-bottom:12px;',
'}',
'',
'.info-value{',
'    display:block;',
'    font-size:22px;',
'    font-weight:700;',
'    color:#111;',
'}',
'',
'.footer-report{',
'    margin-top:50px;',
'    text-align:center;',
'    color:#666;',
'    font-size:13px;',
'}',
'',
'@media print {',
'',
'    /* OCULTAR TODO APEX */',
'',
'    .t-Header,',
'    .t-Footer,',
'    .t-Body-nav,',
'    .t-Body-side,',
'    .t-Body-actions,',
'    .a-DevToolbar,',
'    #apexDevToolbar,',
'    .t-ButtonRegion,',
'    .apex-rds,',
'    .t-BreadcrumbRegion,',
'    .no-print,',
'    button {',
'        display:none !important;',
'    }',
'',
'    /* FONDO */',
'',
'    body,',
'    html{',
'        background:white !important;',
'        margin:0 !important;',
'        padding:0 !important;',
'    }',
'',
unistr('    /* REGI\00D3N PRINCIPAL */'),
'',
'    .reporte-completo{',
'        width:100% !important;',
'        max-width:100% !important;',
'        margin:0 auto !important;',
'        padding:20px !important;',
'        background:white !important;',
'    }',
'',
'    /* CONTENEDOR APEX */',
'',
'    .t-Body-main,',
'    .t-Body-content,',
'    .t-Region{',
'        width:100% !important;',
'        margin:0 !important;',
'        padding:0 !important;',
'        border:none !important;',
'        box-shadow:none !important;',
'        background:white !important;',
'    }',
'',
'    /* HEADER */',
'',
'    .reporte-header{',
'        display:flex !important;',
'        align-items:center !important;',
'        justify-content:flex-start !important;',
'        width:100% !important;',
'        gap:30px !important;',
'        margin-bottom:30px !important;',
'        page-break-inside:avoid;',
'    }',
'',
'    /* TITULO */',
'',
'    .reporte-titulo h1{',
'        font-size:42px !important;',
'        line-height:1.2 !important;',
'    }',
'',
'    /* KPI */',
'',
'    .kpi-container{',
'        display:grid !important;',
'        grid-template-columns:1fr 1fr !important;',
'        gap:20px !important;',
'        width:100% !important;',
'    }',
'',
'    .kpi-card{',
'        width:100% !important;',
'        box-sizing:border-box !important;',
'        break-inside:avoid;',
'    }',
'',
'    /* INFO GRID */',
'',
'    .info-grid{',
'        display:grid !important;',
'        grid-template-columns:1fr 1fr !important;',
'        gap:20px !important;',
'    }',
'',
'    .info-card{',
'        width:100% !important;',
'        box-sizing:border-box !important;',
'        break-inside:avoid;',
'    }',
'',
'    /* BARRA */',
'',
'    .avance-box,',
'    .resumen-box{',
'        width:100% !important;',
'        box-sizing:border-box !important;',
'    }',
'',
'    /* FOOTER */',
'',
'    .footer-report{',
'        margin-top:40px !important;',
'        text-align:center !important;',
'    }',
'',
'}',
''))
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_last_updated_by=>'ADMIN_INFRAE'
,p_last_upd_yyyymmddhh24miss=>'20260603152030'
);
wwv_flow_api.create_report_region(
 p_id=>wwv_flow_api.id(173931337707673267)
,p_name=>'Reporte Proyecto Seleccionado'
,p_template=>wwv_flow_api.id(162672710899467324)
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_display_point=>'BODY'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT',
'    P.ID_PROYECTO,',
'    P.NOMBRE_PROYECTO,',
'    P.BPIN,',
'    P.VIGENCIA_PROYECTO,',
'    M.NOMBRE_MUNICIPIO,',
'    I.NOMBRE_IE AS INSTITUCION_EDUCATIVA,',
'    S.NOMBRE_SEDE,',
'    P.VALOR_PROYECTO,',
'',
'    NVL(FIN.VALOR_COMPROMETIDO,0) AS VALOR_COMPROMETIDO,',
'    NVL(FIN.VALOR_PAGADO,0) AS VALOR_PAGADO,',
'    NVL(FIN.AVANCE_FISICO,0) AS AVANCE_FISICO,',
'',
'    ROUND(',
'        NVL(FIN.VALOR_PAGADO,0) /',
'        NULLIF(NVL(FIN.VALOR_COMPROMETIDO,0),0) * 100,',
'        0',
'    ) AS AVANCE_PRESUPUESTAL,',
'',
'    SUP.NOMBRE_SUPERVISOR AS SUPERVISOR,',
'    APO.NOMBRE_SUPERVISOR AS APOYO_SUPERVISION',
'',
'FROM INFRA_PROYECTO P',
'',
'LEFT JOIN INFRA_SEDE S',
'    ON S.ID_SEDE = P.SEDE_ID',
'',
'LEFT JOIN INSTITUCION I',
'    ON I.ID_INSTITUCION = S.INSTITUCION_ID',
'',
'LEFT JOIN MUNICIPIO M',
'    ON M.ID_MUNICIPIO = I.MUNICIPIO_ID',
'',
'LEFT JOIN INFRA_SUPERVISOR SUP',
'    ON SUP.ID_SUPERVISOR = P.SUPERVISOR_ID',
'',
'LEFT JOIN INFRA_SUPERVISOR APO',
'    ON APO.ID_SUPERVISOR = P.APOYO_SUPERVISION_ID',
'',
'LEFT JOIN (',
'    SELECT',
'        C.PROYECTO_ID,',
'        SUM(NVL(RP.VALOR,0)) AS VALOR_COMPROMETIDO,',
'        SUM(NVL(CE.VALOR,0)) AS VALOR_PAGADO,',
'        MAX(NVL(C.AVANCE_FISICO,0)) AS AVANCE_FISICO',
'    FROM INFRA_CONTRATO C',
'    LEFT JOIN INFRA_RP RP',
'        ON RP.CONTRATO_ID = C.ID_CONTRATO',
'    LEFT JOIN INFRA_COMPROBANTE_EGRESO CE',
'        ON CE.RP_ID = RP.ID_RP',
'    GROUP BY C.PROYECTO_ID',
') FIN',
'    ON FIN.PROYECTO_ID = P.ID_PROYECTO',
'',
'WHERE INSTR(',
'    '':'' || :P54_PROYECTOS || '':'',',
'    '':'' || P.ID_PROYECTO || '':''',
') > 0',
'',
'ORDER BY',
'    M.NOMBRE_MUNICIPIO,',
'    P.NOMBRE_PROYECTO'))
,p_display_condition_type=>'NEVER'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P54_IE'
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
 p_id=>wwv_flow_api.id(173925439976582221)
,p_query_column_id=>1
,p_column_alias=>'ID_PROYECTO'
,p_column_display_sequence=>10
,p_column_heading=>'Id Proyecto'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173925518770582222)
,p_query_column_id=>2
,p_column_alias=>'NOMBRE_PROYECTO'
,p_column_display_sequence=>20
,p_column_heading=>'Nombre Proyecto'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173925671251582223)
,p_query_column_id=>3
,p_column_alias=>'BPIN'
,p_column_display_sequence=>30
,p_column_heading=>'Bpin'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173925722315582224)
,p_query_column_id=>4
,p_column_alias=>'VIGENCIA_PROYECTO'
,p_column_display_sequence=>40
,p_column_heading=>'Vigencia Proyecto'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173925819204582225)
,p_query_column_id=>5
,p_column_alias=>'NOMBRE_MUNICIPIO'
,p_column_display_sequence=>50
,p_column_heading=>'Nombre Municipio'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173925941693582226)
,p_query_column_id=>6
,p_column_alias=>'INSTITUCION_EDUCATIVA'
,p_column_display_sequence=>60
,p_column_heading=>'Institucion Educativa'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926054493582227)
,p_query_column_id=>7
,p_column_alias=>'NOMBRE_SEDE'
,p_column_display_sequence=>70
,p_column_heading=>'Nombre Sede'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926137172582228)
,p_query_column_id=>8
,p_column_alias=>'VALOR_PROYECTO'
,p_column_display_sequence=>80
,p_column_heading=>'Valor Proyecto'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926294758582229)
,p_query_column_id=>9
,p_column_alias=>'VALOR_COMPROMETIDO'
,p_column_display_sequence=>90
,p_column_heading=>'Valor Comprometido'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926382210582230)
,p_query_column_id=>10
,p_column_alias=>'VALOR_PAGADO'
,p_column_display_sequence=>100
,p_column_heading=>'Valor Pagado'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926434872582231)
,p_query_column_id=>11
,p_column_alias=>'AVANCE_FISICO'
,p_column_display_sequence=>110
,p_column_heading=>'Avance Fisico'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926566887582232)
,p_query_column_id=>12
,p_column_alias=>'AVANCE_PRESUPUESTAL'
,p_column_display_sequence=>120
,p_column_heading=>'Avance Presupuestal'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926669484582233)
,p_query_column_id=>13
,p_column_alias=>'SUPERVISOR'
,p_column_display_sequence=>130
,p_column_heading=>'Supervisor'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_report_columns(
 p_id=>wwv_flow_api.id(173926777820582234)
,p_query_column_id=>14
,p_column_alias=>'APOYO_SUPERVISION'
,p_column_display_sequence=>140
,p_column_heading=>'Apoyo Supervision'
,p_use_as_row_header=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(174010937198122135)
,p_plug_name=>unistr('KPIs Din\00E1micos')
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>30
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_plug(
 p_id=>wwv_flow_api.id(174011721156122143)
,p_plug_name=>'Informe Completo HTML'
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader:t-Region--scrollBody'
,p_plug_template=>wwv_flow_api.id(162674620437467328)
,p_plug_display_sequence=>20
,p_include_in_reg_disp_sel_yn=>'Y'
,p_plug_display_point=>'BODY'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="reporte-completo">',
'',
'    <div class="reporte-header">',
'        <div class="reporte-logo">',
'            <img src="#APP_IMAGES#logo_cauca.png" width="90">',
'        </div>',
'',
'        <div class="reporte-titulo">',
unistr('            <h2>GOBERNACI\00D3N DEL CAUCA</h2>'),
'            <h3>Infraestructura Educativa</h3>',
unistr('            <h1>INFORME T\00C9CNICO DEL PROYECTO</h1>'),
'            <p class="fecha-reporte">Fecha del informe: &P54_FECHA_REPORTE.</p>',
'        </div>',
'    </div>',
'',
'    <div class="kpi-container">',
'        <div class="kpi-card">',
'            <span class="kpi-title">Valor Proyecto</span>',
'            <span class="kpi-value">$&P54_VALOR_PROYECTO.</span>',
'        </div>',
'',
'        <div class="kpi-card">',
unistr('            <span class="kpi-title">Avance F\00EDsico</span>'),
'            <span class="kpi-value">&P54_AVANCE_FISICO.%</span>',
'        </div>',
'',
'        <div class="kpi-card">',
'            <span class="kpi-title">Valor Pagado</span>',
'            <span class="kpi-value">$&P54_VALOR_PAGADO.</span>',
'        </div>',
'',
'        <div class="kpi-card">',
'            <span class="kpi-title">Saldo</span>',
'            <span class="kpi-value">$&P54_SALDO.</span>',
'        </div>',
'    </div>',
'',
'    <div class="avance-box">',
unistr('        <div class="avance-title">Avance f\00EDsico del proyecto</div>'),
'        <div class="avance-bar">',
'            <div class="avance-fill" style="width:&P54_AVANCE_FISICO.%;">',
'                &P54_AVANCE_FISICO.%',
'            </div>',
'        </div>',
'    </div>',
'',
'    <div class="resumen-box">',
'        <h2>Resumen Ejecutivo</h2>',
'        <p>',
unistr('            El presente informe consolida la informaci\00F3n t\00E9cnica, financiera y contractual'),
unistr('            del proyecto seleccionado, incluyendo municipio beneficiado, instituci\00F3n educativa,'),
unistr('            valores comprometidos, pagos realizados, avance f\00EDsico y responsables.'),
'        </p>',
'    </div>',
'',
unistr('    <div class="section-title">INFORMACI\00D3N GENERAL</div>'),
'',
'    <div class="info-grid">',
'        <div class="info-card">',
'            <span class="info-label">Proyecto</span>',
'            <span class="info-value">&P54_NOMBRE_PROYECTO.</span>',
'        </div>',
'',
'        <div class="info-card">',
'            <span class="info-label">BPIN</span>',
'            <span class="info-value">&P54_BPIN.</span>',
'        </div>',
'',
'        <div class="info-card">',
'            <span class="info-label">Municipio</span>',
'            <span class="info-value">&P54_MUNICIPIO.</span>',
'        </div>',
'',
'        <div class="info-card">',
unistr('            <span class="info-label">Instituci\00F3n Educativa</span>'),
'            <span class="info-value">&P54_IE.</span>',
'        </div>',
'    </div>',
'',
unistr('    <div class="section-title">INFORMACI\00D3N FINANCIERA</div>'),
'',
'    <div class="info-grid">',
'        <div class="info-card">',
'            <span class="info-label">Valor Comprometido</span>',
'            <span class="info-value">$&P54_VALOR_COMPROMETIDO.</span>',
'        </div>',
'',
'        <div class="info-card">',
'            <span class="info-label">Avance Presupuestal</span>',
'            <span class="info-value">&P54_AVANCE_PRESUPUESTAL.%</span>',
'        </div>',
'    </div>',
'',
'    <div class="section-title">RESPONSABLES DEL PROYECTO</div>',
'',
'    <div class="info-grid">',
'        <div class="info-card">',
'            <span class="info-label">Supervisor</span>',
'            <span class="info-value">&P54_SUPERVISOR.</span>',
'        </div>',
'',
'        <div class="info-card">',
unistr('            <span class="info-label">Apoyo Supervisi\00F3n</span>'),
'            <span class="info-value">&P54_APOYO.</span>',
'        </div>',
'    </div>',
'',
'    <div class="footer-report">',
unistr('        Gobernaci\00F3n del Cauca \2014 Infraestructura Educativa'),
'    </div>',
'',
'</div>'))
,p_plug_query_options=>'DERIVED_REPORT_COLUMNS'
,p_attribute_01=>'N'
,p_attribute_02=>'HTML'
);
wwv_flow_api.create_page_button(
 p_id=>wwv_flow_api.id(174007525859122101)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_api.id(174010937198122135)
,p_button_name=>'BTN_PDF'
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#:t-Button--success'
,p_button_template_id=>wwv_flow_api.id(162737121446467379)
,p_button_image_alt=>'Descargar PDF'
,p_button_position=>'BODY'
,p_button_redirect_url=>'javascript:window.print();'
,p_button_css_classes=>'no-print'
,p_grid_new_row=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(173923693707582203)
,p_name=>'P54_PROYECTOS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(173931337707673267)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174011018702122136)
,p_name=>'P54_VALOR_PROYECTO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174011194190122137)
,p_name=>'P54_AVANCE_FISICO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174011289065122138)
,p_name=>'P54_VALOR_PAGADO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174011369058122139)
,p_name=>'P54_SALDO'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174011848471122144)
,p_name=>'P54_NOMBRE_PROYECTO'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174011986814122145)
,p_name=>'P54_BPIN'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174012050821122146)
,p_name=>'P54_MUNICIPIO'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174012163778122147)
,p_name=>'P54_IE'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174012208297122148)
,p_name=>'P54_SUPERVISOR'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174012331950122149)
,p_name=>'P54_APOYO'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174012422447122150)
,p_name=>'P54_VALOR_COMPROMETIDO'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174253724311155901)
,p_name=>'P54_AVANCE_PRESUPUESTAL'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_item(
 p_id=>wwv_flow_api.id(174253884537155902)
,p_name=>'P54_FECHA_REPORTE'
,p_item_sequence=>140
,p_item_plug_id=>wwv_flow_api.id(174010937198122135)
,p_display_as=>'NATIVE_HIDDEN'
,p_attribute_01=>'Y'
);
wwv_flow_api.create_page_process(
 p_id=>wwv_flow_api.id(174011440573122140)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set KPI Values'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_valor_proyecto NUMBER := 0;',
'    v_avance NUMBER := 0;',
'    v_pagado NUMBER := 0;',
'    v_saldo NUMBER := 0;',
'    v_comprometido NUMBER := 0;',
'    v_avance_pres NUMBER := 0;',
'BEGIN',
'    SELECT NVL(P.VALOR_PROYECTO,0)',
'    INTO v_valor_proyecto',
'    FROM INFRA_PROYECTO P',
'    WHERE P.ID_PROYECTO = :P54_PROYECTOS;',
'',
'    SELECT NVL(MAX(C.AVANCE_FISICO),0)',
'    INTO v_avance',
'    FROM INFRA_CONTRATO C',
'    WHERE C.PROYECTO_ID = :P54_PROYECTOS;',
'',
'    SELECT NVL(SUM(RP.VALOR),0)',
'    INTO v_comprometido',
'    FROM INFRA_RP RP',
'    JOIN INFRA_CONTRATO C',
'        ON C.ID_CONTRATO = RP.CONTRATO_ID',
'    WHERE C.PROYECTO_ID = :P54_PROYECTOS;',
'',
'    SELECT NVL(SUM(CE.VALOR),0)',
'    INTO v_pagado',
'    FROM INFRA_COMPROBANTE_EGRESO CE',
'    JOIN INFRA_RP RP',
'        ON RP.ID_RP = CE.RP_ID',
'    JOIN INFRA_CONTRATO C',
'        ON C.ID_CONTRATO = RP.CONTRATO_ID',
'    WHERE C.PROYECTO_ID = :P54_PROYECTOS;',
'',
'    v_saldo := v_valor_proyecto - v_pagado;',
'',
'    IF v_comprometido > 0 THEN',
'        v_avance_pres := ROUND((v_pagado / v_comprometido) * 100,0);',
'    ELSE',
'        v_avance_pres := 0;',
'    END IF;',
'',
'    :P54_VALOR_PROYECTO := TO_CHAR(v_valor_proyecto,''FM999G999G999G999'');',
'    :P54_AVANCE_FISICO := v_avance;',
'    :P54_VALOR_PAGADO := TO_CHAR(v_pagado,''FM999G999G999G999'');',
'    :P54_SALDO := TO_CHAR(v_saldo,''FM999G999G999G999'');',
'    :P54_VALOR_COMPROMETIDO := TO_CHAR(v_comprometido,''FM999G999G999G999'');',
'    :P54_AVANCE_PRESUPUESTAL := v_avance_pres;',
'    :P54_FECHA_REPORTE := TO_CHAR(SYSDATE,''DD/MM/YYYY'');',
'',
'    SELECT',
'        P.NOMBRE_PROYECTO,',
'        P.BPIN,',
'        M.NOMBRE_MUNICIPIO,',
'        I.NOMBRE_IE,',
'        S1.NOMBRE_SUPERVISOR,',
'        S2.NOMBRE_SUPERVISOR',
'    INTO',
'        :P54_NOMBRE_PROYECTO,',
'        :P54_BPIN,',
'        :P54_MUNICIPIO,',
'        :P54_IE,',
'        :P54_SUPERVISOR,',
'        :P54_APOYO',
'    FROM INFRA_PROYECTO P',
'    LEFT JOIN INFRA_SEDE SD',
'        ON SD.ID_SEDE = P.SEDE_ID',
'    LEFT JOIN INSTITUCION I',
'        ON I.ID_INSTITUCION = SD.INSTITUCION_ID',
'    LEFT JOIN MUNICIPIO M',
'        ON M.ID_MUNICIPIO = I.MUNICIPIO_ID',
'    LEFT JOIN INFRA_SUPERVISOR S1',
'        ON S1.ID_SUPERVISOR = P.SUPERVISOR_ID',
'    LEFT JOIN INFRA_SUPERVISOR S2',
'        ON S2.ID_SUPERVISOR = P.APOYO_SUPERVISION_ID',
'    WHERE P.ID_PROYECTO = :P54_PROYECTOS;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
);
wwv_flow_api.component_end;
end;
/
