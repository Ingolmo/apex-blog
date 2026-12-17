-- Page 21 component export assembled from the public Cards baseline and
-- APEX 26.1 Metric Card and Classic Report components.
-- Supply workspace, schema and application ID via APEX_APPLICATION_INSTALL.
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback

declare
    l_workspace_id number := apex_application_install.get_workspace_id;
    l_app_id number := apex_application_install.get_application_id;
    l_schema varchar2(128) := apex_application_install.get_schema;
    l_offset number;
begin
    if l_workspace_id is null or l_app_id is null or l_schema is null then
        raise_application_error(-20021, 'Set the target workspace, application ID and schema before import.');
    end if;

    apex_util.set_security_group_id(l_workspace_id);
    select r.region_id - 9000000000030
      into l_offset
      from apex_application_page_regions r
      join apex_applications a on a.application_id = r.application_id
     where r.application_id = l_app_id
       and a.owner = upper(l_schema)
       and r.page_id = 21
       and r.static_id = 'game_details'
       and r.source_type = 'Cards';

    apex_application_install.set_offset(l_offset);
exception
    when no_data_found then
        raise_application_error(-20022, 'Install the public Cards increment in the target application first.');
end;
/

begin
    wwv_flow_imp.import_begin(
        p_version_yyyy_mm_dd => '2026.03.30',
        p_release => '26.1.0',
        p_default_workspace_id => apex_application_install.get_workspace_id,
        p_default_application_id => apex_application_install.get_application_id,
        p_default_id_offset => apex_application_install.get_offset,
        p_default_owner => apex_application_install.get_schema
    );
end;
/

prompt --application/pages/delete_00021
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>21);
end;
/
prompt --application/pages/page_00021
begin
wwv_flow_imp_page.create_page(
 p_id=>21
,p_name=>'Ficha de juego'
,p_alias=>'FICHA-JUEGO'
,p_page_mode=>'MODAL'
,p_step_title=>'Ficha de juego'
,p_reload_on_submit=>'A'
,p_autocomplete_on_off=>'OFF'
,p_javascript_file_urls=>'#APP_FILES#cover-fallback.js'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#game_details .a-CardView-media{height:180px;} #game_details .a-CardView-mediaImg{max-height:180px;object-fit:contain;}',
'',
'#game_statistics .t-MetricCards--auto {',
'    display: flex;',
'    flex-wrap: wrap;',
'    gap: .75rem;',
'}',
'',
'#game_statistics .t-MetricCards-item {',
'    flex: 1 1 14rem;',
'    width: auto;',
'    min-width: 0;',
'    max-width: none;',
'    padding: 0;',
'}',
'',
'#game_statistics .t-MetricCard {',
'    flex: 1 1 auto;',
'    width: 100%;',
'    min-width: 0;',
'}',
'',
'#game_statistics .t-MetricCard-content {',
'    min-width: 0;',
'    overflow-wrap: anywhere;',
'}',
'',
'#game_statistics .t-MetricCard-title,',
'#game_statistics .t-MetricCard-metric {',
'    white-space: normal;',
'}',
'',
'#game_statistics .t-MetricCard-badge:has(.t-Badge-value:empty) {',
'    display: none;',
'}'))
,p_step_template=>2101883943284197310
,p_required_role=>'MUST_NOT_BE_PUBLIC_USER'
,p_dialog_width=>'900'
,p_protection_level=>'C'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9000000000030)
,p_plug_name=>'Datos del juego'
,p_static_id=>'game_details'
,p_region_name=>'game_details'
,p_region_attributes=>'data-cover-fallback="#APP_FILES#game-cover-placeholder.svg"'
,p_plug_template=>2074200852440250129
,p_plug_display_sequence=>10
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.game_id,l.title,l.edition_ruleset,',
unistr(' l.min_players || ''\2013'' || l.max_players || '' jugadores \00B7 '' || l.reference_duration_min || '' min'' game_summary,'),
' c.credit,c.alt_text,',
' case when c.rights_status=''APPROVED'' and c.active_yn=''Y'' then',
' apex_page.get_url(p_page=>23,p_clear_cache=>''23'',p_items=>''P23_GAME_ID'',p_values=>l.game_id,p_plain_url=>true)',
' else :APP_FILES || ''game-cover-placeholder.svg'' end image_url',
' from nl2ir_v_library l left join nl2ir_game_covers c on c.game_id=l.game_id where l.game_id=to_number(:P21_GAME_ID default null on conversion error)'))
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(9000000000031)
,p_region_id=>wwv_flow_imp.id(9000000000030)
,p_layout_type=>'GRID'
,p_grid_column_count=>1
,p_title_adv_formatting=>false
,p_title_column_name=>'TITLE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'EDITION_RULESET'
,p_body_adv_formatting=>false
,p_body_column_name=>'GAME_SUMMARY'
,p_second_body_adv_formatting=>false
,p_media_adv_formatting=>false
,p_media_source_type=>'DYNAMIC_URL'
,p_media_url_column_name=>'IMAGE_URL'
,p_media_display_position=>'FIRST'
,p_media_appearance=>'SQUARE'
,p_media_sizing=>'FIT'
,p_media_description=>'&ALT_TEXT.'
,p_pk1_column_name=>'GAME_ID'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9000000000040)
,p_plug_name=>'Editar juego e imagen'
,p_static_id=>'game_editor'
,p_plug_template=>4073835273271169698
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_plug_required_role=>wwv_flow_imp.id(9000000000001)
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(76000114747139681)
,p_name=>'Historial de partidas'
,p_static_id=>'game_history'
,p_region_name=>'game_history'
,p_template=>2665811232373458102
,p_display_sequence=>18
,p_region_template_options=>'#DEFAULT#:is-collapsed'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--horizontalBorders'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with selected_game as (',
'select l.*',
'    from nl2ir_v_library l',
'    where l.game_id = case',
'        when regexp_like(:P21_GAME_ID, ''^[0-9]{1,4}$'')',
'        then to_number(:P21_GAME_ID)',
'    end',
')',
'select s.session_id, g.title, s.played_on, s.player_count,',
'       s.actual_duration_min,',
'       case s.completed_yn',
'           when ''Y'' then ''Completada''',
'           else ''Sin completar''',
'       end play_status',
'from selected_game g',
'join nl2ir_play_sessions s on s.game_id = g.game_id',
'order by s.played_on desc, s.session_id desc'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2540130677583398057
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>unistr('Todav\00EDa no hay partidas registradas para este juego.')
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(76000381278970728)
,p_query_column_id=>5
,p_column_alias=>'ACTUAL_DURATION_MIN'
,p_column_display_sequence=>50
,p_column_heading=>unistr('Duraci\00F3n (min)')
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(76000790826336612)
,p_query_column_id=>3
,p_column_alias=>'PLAYED_ON'
,p_column_display_sequence=>30
,p_column_heading=>'Fecha'
,p_column_format=>'YYYY-MM-DD'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(76000990391192798)
,p_query_column_id=>4
,p_column_alias=>'PLAYER_COUNT'
,p_column_display_sequence=>40
,p_column_heading=>'Jugadores'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(76000406642332401)
,p_query_column_id=>6
,p_column_alias=>'PLAY_STATUS'
,p_column_display_sequence=>60
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(76000625071595258)
,p_query_column_id=>1
,p_column_alias=>'SESSION_ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(76000364222888997)
,p_query_column_id=>2
,p_column_alias=>'TITLE'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_derived_column=>'N'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(76000110779175512)
,p_plug_name=>unistr('Estad\00EDsticas de este juego')
,p_static_id=>'game_statistics'
,p_region_name=>'game_statistics'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4502917002193490937
,p_plug_display_sequence=>15
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with selected_game as (',
'select l.*',
'    from nl2ir_v_library l',
'    where l.game_id = case',
'        when regexp_like(:P21_GAME_ID, ''^[0-9]{1,4}$'')',
'        then to_number(:P21_GAME_ID)',
'    end',
'), stats as (',
'select g.game_id, g.title,',
'       count(s.session_id) completed_count,',
'       round(avg(s.actual_duration_min), 1) avg_duration_min,',
'       round(avg(s.actual_duration_min), 1) - g.reference_duration_min duration_delta_min,',
'       min(s.actual_duration_min) min_duration_min,',
'       max(s.actual_duration_min) max_duration_min,',
'       max(s.played_on) last_completed_on',
'from selected_game g',
'left join nl2ir_play_sessions s on s.game_id = g.game_id and s.completed_yn = ''Y''',
'group by g.game_id, g.title, g.reference_duration_min',
')',
'select 1 metric_order, ''Partidas completadas'' metric_title,',
'       completed_count metric_number, cast(null as date) metric_date,',
'       to_char(completed_count, ''FM9999990'') metric_text,',
'       ''Historial compartido'' metric_meta,',
'       ''fa-list-ol'' metric_icon,',
'       cast(null as varchar2(24)) badge_value,',
'       cast(null as varchar2(7)) badge_state',
'from stats',
'union all',
unistr('select 2, ''Duraci\00F3n media'', avg_duration_min, cast(null as date),'),
'       case when completed_count = 0 then ''Sin historial''',
'            else to_char(avg_duration_min, ''FM999990D0'', ''NLS_NUMERIC_CHARACTERS='''',.'''''') || '' min'' end,',
'       case when completed_count = 0 then ''No hay partidas completadas para calcularla''',
'            when completed_count = 1 then ''Basada en 1 partida completada''',
'            else ''Basada en '' || to_char(completed_count, ''FM9999990'') || '' partidas completadas'' end,',
'       ''fa-clock-o'',',
'       case when duration_delta_min is not null then',
'           case when duration_delta_min > 0 then ''+'' else '''' end',
'           || to_char(duration_delta_min,',
'                      case when duration_delta_min = trunc(duration_delta_min)',
'                           then ''FM999990'' else ''FM999990D0'' end,',
'                      ''NLS_NUMERIC_CHARACTERS='''',.'''''')',
'           || '' min''',
'       end,',
'       case when duration_delta_min > 0 then ''warning''',
'            when duration_delta_min is not null then ''info'' end',
'from stats',
'union all',
unistr('select 3, ''\00DAltima partida completada'', cast(null as number), last_completed_on,'),
'       case when last_completed_on is null then ''Sin historial''',
'            else to_char(last_completed_on, ''YYYY-MM-DD'') end,',
'       case when last_completed_on is null then ''Sin partidas completadas'' end,',
'       ''fa-calendar'', null, null',
'from stats',
'order by metric_order'))
,p_template_component_type=>'REPORT'
,p_lazy_loading=>false
,p_plug_source_type=>'TMPL_THEME_42$METRIC_CARD'
,p_plug_query_num_rows=>15
,p_plug_query_num_rows_type=>'SET'
,p_show_total_row_count=>false
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'AVATAR_ALIGNMENT', 't-MetricCard-body--avatarAlignmentStart',
  'AVATAR_ICON', '&METRIC_ICON.',
  'AVATAR_POSITION', 't-MetricCard-body--avatarPositionInline',
  'AVATAR_SHAPE', 't-Avatar--rounded',
  'AVATAR_SIZE', 't-Avatar--sm',
  'AVATAR_STYLE', 't-MetricCard-avatar--subtle',
  'AVATAR_TYPE', 'icon',
  'BADGE_LABEL', unistr('Diferencia respecto a la duraci\00F3n de referencia'),
  'BADGE_LABEL_DISPLAY', 'N',
  'BADGE_SHAPE', 't-Badge--rounded',
  'BADGE_SIZE', 't-Badge--sm',
  'BADGE_STATE', 'BADGE_STATE',
  'BADGE_STYLE', 't-Badge--subtle',
  'BADGE_VALUE', 'BADGE_VALUE',
  'DISPLAY_AVATAR', 'Y',
  'DISPLAY_BADGE', 'Y',
  'LAYOUT', 'auto',
  'META', '&METRIC_META.',
  'METRIC', '&METRIC_TEXT.',
  'TITLE', '&METRIC_TITLE.')).to_clob
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000115812021021)
,p_name=>'BADGE_STATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'BADGE_STATE'
,p_data_type=>'VARCHAR2'
,p_display_sequence=>90
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000115812021022)
,p_name=>'BADGE_VALUE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'BADGE_VALUE'
,p_data_type=>'VARCHAR2'
,p_display_sequence=>80
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000386247027459)
,p_name=>'METRIC_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'METRIC_DATE'
,p_data_type=>'DATE'
,p_display_sequence=>40
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000673074289743)
,p_name=>'METRIC_ICON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'METRIC_ICON'
,p_data_type=>'VARCHAR2'
,p_display_sequence=>70
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000556044257155)
,p_name=>'METRIC_META'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'METRIC_META'
,p_data_type=>'VARCHAR2'
,p_display_sequence=>60
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000921679931518)
,p_name=>'METRIC_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'METRIC_NUMBER'
,p_data_type=>'NUMBER'
,p_display_sequence=>30
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000091793939640)
,p_name=>'METRIC_ORDER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'METRIC_ORDER'
,p_data_type=>'NUMBER'
,p_display_sequence=>10
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000259581959838)
,p_name=>'METRIC_TEXT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'METRIC_TEXT'
,p_data_type=>'VARCHAR2'
,p_display_sequence=>50
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(76000302298704202)
,p_name=>'METRIC_TITLE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'METRIC_TITLE'
,p_data_type=>'VARCHAR2'
,p_display_sequence=>20
,p_is_group=>false
,p_use_as_row_header=>false
,p_is_primary_key=>false
,p_available_clientside=>false
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9000000000051)
,p_button_sequence=>51
,p_button_plug_id=>wwv_flow_imp.id(9000000000040)
,p_button_name=>'RETIRE_COVER'
,p_static_id=>'retire-cover'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_image_alt=>'Retirar imagen'
,p_button_position=>'EDIT'
,p_warn_on_unsaved_changes=>null
,p_security_scheme=>wwv_flow_imp.id(9000000000001)
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9000000000050)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(9000000000040)
,p_button_name=>'SAVE_GAME'
,p_static_id=>'save-game'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4073839297780169708
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Guardar cambios'
,p_button_position=>'EDIT'
,p_warn_on_unsaved_changes=>null
,p_security_scheme=>wwv_flow_imp.id(9000000000001)
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000046)
,p_name=>'P21_ALT'
,p_item_sequence=>46
,p_item_plug_id=>wwv_flow_imp.id(9000000000040)
,p_prompt=>unistr('Descripci\00F3n de la imagen')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>300
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000047)
,p_name=>'P21_APPROVED'
,p_item_sequence=>47
,p_item_plug_id=>wwv_flow_imp.id(9000000000040)
,p_prompt=>'Confirmo que puedo utilizar esta imagen'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_cSize=>60
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N',
  'use_defaults', 'N')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000045)
,p_name=>'P21_CREDIT'
,p_item_sequence=>45
,p_item_plug_id=>wwv_flow_imp.id(9000000000040)
,p_prompt=>unistr('Cr\00E9dito de la nueva imagen')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>500
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000043)
,p_name=>'P21_EDITION'
,p_is_required=>true
,p_item_sequence=>43
,p_item_plug_id=>wwv_flow_imp.id(9000000000040)
,p_prompt=>unistr('Edici\00F3n / reglamento')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>200
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000041)
,p_name=>'P21_GAME_ID'
,p_item_sequence=>41
,p_item_plug_id=>wwv_flow_imp.id(9000000000040)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_cSize=>60
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000044)
,p_name=>'P21_IMAGE'
,p_item_sequence=>44
,p_item_plug_id=>wwv_flow_imp.id(9000000000040)
,p_prompt=>unistr('Nueva imagen \00B7 PNG, JPEG o WebP, hasta 2 MB')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_FILE'
,p_cSize=>60
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'allow_multiple_files', 'N',
  'display_as', 'INLINE',
  'file_types', 'image/png,image/jpeg,image/webp',
  'max_file_size', '2048',
  'purge_file_at', 'REQUEST',
  'storage_type', 'APEX_APPLICATION_TEMP_FILES')).to_clob
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000042)
,p_name=>'P21_TITLE'
,p_is_required=>true
,p_item_sequence=>42
,p_item_plug_id=>wwv_flow_imp.id(9000000000040)
,p_prompt=>unistr('T\00EDtulo')
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>100
,p_field_template=>1610598304472262251
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(9000000000054)
,p_name=>'RETIRE_COVER'
,p_static_id=>'retire-cover'
,p_event_sequence=>54
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(9000000000051)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(9000000000055)
,p_event_id=>wwv_flow_imp.id(9000000000054)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'request_button_name', 'RETIRE_COVER',
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(9000000000052)
,p_name=>'SAVE_GAME'
,p_static_id=>'save-game'
,p_event_sequence=>52
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(9000000000050)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(9000000000053)
,p_event_id=>wwv_flow_imp.id(9000000000052)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-submit-page'
,p_action=>'NATIVE_SUBMIT_PAGE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'request_button_name', 'SAVE_GAME',
  'show_processing', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9000000000060)
,p_process_sequence=>60
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar juego'
,p_static_id=>'cargar-juego'
,p_process_sql_clob=>'begin select title,edition_ruleset into :P21_TITLE,:P21_EDITION from nl2ir_games where game_id=to_number(:P21_GAME_ID default null on conversion error) and active_yn=''Y''; end;'
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>9000000000060
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9000000000063)
,p_process_sequence=>99
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Cerrar ficha'
,p_static_id=>'cerrar-ficha'
,p_process_when=>'SAVE_GAME,RETIRE_COVER'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>9000000000063
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9000000000061)
,p_process_sequence=>61
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar juego e imagen'
,p_static_id=>'guardar-juego-e-imagen'
,p_process_sql_clob=>'begin nl2ir_game_media_api.save_game(:P21_GAME_ID,:P21_TITLE,:P21_EDITION,:P21_IMAGE,:P21_CREDIT,:P21_ALT,:P21_APPROVED); end;'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9000000000050)
,p_internal_uid=>9000000000061
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9000000000062)
,p_process_sequence=>62
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Retirar referencia'
,p_static_id=>'retirar-referencia'
,p_process_sql_clob=>'begin nl2ir_game_media_api.retire_cover(:P21_GAME_ID); end;'
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9000000000051)
,p_internal_uid=>9000000000062
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
