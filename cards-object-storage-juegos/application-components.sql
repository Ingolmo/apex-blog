prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.0'
,p_default_workspace_id=>25958687835655541
,p_default_application_id=>111
,p_default_id_offset=>0
,p_default_owner=>'DEV_BLOG'
);
end;
/

prompt APPLICATION 111 - ¿A qué jugamos?
--
-- Application Export:
--   Application:     111
--   Name:            ¿A qué jugamos?
--   Date and Time:   10:33 Saturday November 14, 2026
--   Exported By:     DEV_BLOG
--   Flashback:       0
--   Export Type:     Component Export
--   Manifest
--     PAGE: 20
--     PAGE: 21
--     PAGE: 23
--     LIST: 31296955362313950
--     LIST: 29266808153366698
--     AUTHORIZATION: 9000000000001
--   Manifest End
--   Version:         26.1.0
--   Instance ID:     2600181665361540
--

begin
  -- replace components
  wwv_flow_imp.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/navigation/lists/navegación_de_inicio
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(31296955362313950)
,p_name=>unistr('Navegaci\00F3n de inicio')
,p_static_id=>'home-navigation'
,p_version_scn=>'SH256:viN9JFXTYG9DxM_uuH68xVSmLBzy3yQgGMr26K9G5rI'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(31297024545313950)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Evaluar NL2IR'
,p_static_id=>'evaluate-nl2ir'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-flask'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(90000000000000092)
,p_list_item_display_sequence=>5
,p_list_item_link_text=>unistr('Mi colecci\00F3n')
,p_static_id=>'my-game-collection'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.:20::'
,p_list_item_icon=>'fa-cards'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20,21'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(31297144742313950)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Seleccionar filas'
,p_static_id=>'prepare-game-night'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-check-square-o'
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(29266808153366698)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:pRRte8Yy-3Fuld81c5filkh_7B3peKf2jXhWgzspT_s'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(31296774127313950)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Evaluar NL2IR'
,p_static_id=>'evaluate-nl2ir'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-flask'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(31296629548313949)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Inicio'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(42742727275123544)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>unistr('Mi colecci\00F3n')
,p_static_id=>unistr('mi-colecci\00F3n')
,p_list_item_link_target=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-cards'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(31296860539313950)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Preparar propuesta'
,p_static_id=>'prepare-game-night'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-check-square-o'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(29271531194367431)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>unistr('V0 \00B7 Metadatos t\00E9cnicos')
,p_static_id=>'v0'
,p_list_item_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-table'
,p_parent_list_item_id=>wwv_flow_imp.id(31296774127313950)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(29271651658367438)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>unistr('V1 \00B7 Columnas comprensibles')
,p_static_id=>'v1'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-columns'
,p_parent_list_item_id=>wwv_flow_imp.id(31296774127313950)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(29271727876367438)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>unistr('V2 \00B7 Contexto')
,p_static_id=>'v2'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-comment-o'
,p_parent_list_item_id=>wwv_flow_imp.id(31296774127313950)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(29271811971367440)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>unistr('V3 \00B7 Valores de referencia')
,p_static_id=>'v3'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.'
,p_list_item_icon=>'fa-list-ul'
,p_parent_list_item_id=>wwv_flow_imp.id(31296774127313950)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(29271930630367440)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>unistr('V4 \00B7 Columnas derivadas')
,p_static_id=>'v4'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-strategy'
,p_parent_list_item_id=>wwv_flow_imp.id(31296774127313950)
,p_list_item_current_type=>'TARGET_PAGE'
);
end;
/
prompt --application/shared_components/security/authorizations/editar_imágenes_de_juegos
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(9000000000001)
,p_name=>unistr('Editar im\00E1genes de juegos')
,p_static_id=>'edit-game-media'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return nl2ir_game_media_api.is_editor;')).to_clob
,p_error_message=>unistr('No tienes permiso para editar esta colecci\00F3n.')
,p_caching=>'NOCACHE'
);
end;
/
prompt --application/pages/delete_00020
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>20);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>unistr('Mi colecci\00F3n')
,p_alias=>'MI-COLECCION'
,p_step_title=>unistr('Mi colecci\00F3n')
,p_autocomplete_on_off=>'OFF'
,p_javascript_file_urls=>'#APP_FILES#cover-fallback.js'
,p_javascript_code_onload=>'apex.jQuery(document).on(''apexafterclosedialog'',function(){window.location.reload();});'
,p_step_template=>4073832297226169690
,p_required_role=>'MUST_NOT_BE_PUBLIC_USER'
,p_protection_level=>'C'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9000000000020)
,p_plug_name=>unistr('Mi colecci\00F3n')
,p_static_id=>'game_cover_catalog'
,p_region_name=>'game_cover_catalog'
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
' from nl2ir_v_library l left join nl2ir_game_covers c on c.game_id=l.game_id order by l.title,l.game_id'))
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(9000000000021)
,p_region_id=>wwv_flow_imp.id(9000000000020)
,p_layout_type=>'GRID'
,p_grid_column_count=>4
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
wwv_flow_imp_page.create_card_action(
 p_id=>wwv_flow_imp.id(9000000000022)
,p_card_id=>wwv_flow_imp.id(9000000000021)
,p_action_type=>'FULL_CARD'
,p_static_id=>'action'
,p_link_target_type=>'REDIRECT_PAGE'
,p_link_target=>'f?p=&APP_ID.:21:&SESSION.::&DEBUG.:21:P21_GAME_ID:&GAME_ID.'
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
,p_inline_css=>'#game_details .a-CardView-media{height:180px;} #game_details .a-CardView-mediaImg{max-height:180px;object-fit:contain;}'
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
prompt --application/pages/delete_00023
begin
wwv_flow_imp_page.remove_page (p_flow_id=>wwv_flow.g_flow_id, p_page_id=>23);
end;
/
prompt --application/pages/page_00023
begin
wwv_flow_imp_page.create_page(
 p_id=>23
,p_name=>'Imagen de juego'
,p_alias=>'IMAGEN-JUEGO'
,p_step_title=>'Imagen de juego'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4073832297226169690
,p_required_role=>'MUST_NOT_BE_PUBLIC_USER'
,p_protection_level=>'C'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9000000000070)
,p_name=>'P23_GAME_ID'
,p_item_sequence=>70
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_cSize=>60
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9000000000071)
,p_process_sequence=>71
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Entregar imagen privada'
,p_static_id=>'entregar-imagen-privada'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare l_blob blob; l_mime varchar2(100); begin',
' nl2ir_game_media_api.read_cover(to_number(:P23_GAME_ID default null on conversion error),l_blob,l_mime);',
' owa_util.mime_header(l_mime,false);',
' htp.p(''Content-Length: ''||dbms_lob.getlength(l_blob));',
' htp.p(''Cache-Control: private, no-store'');',
' htp.p(''X-Content-Type-Options: nosniff'');',
' owa_util.http_header_close;',
' wpg_docload.download_file(l_blob);',
' apex_application.stop_apex_engine;',
' exception when apex_application.e_stop_apex_engine then raise;',
' when others then owa_util.status_line(404,''Not Found'',true); apex_application.stop_apex_engine;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>9000000000071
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
