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
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.1'
,p_default_workspace_id=>3167564310072721713
,p_default_application_id=>178718
,p_default_id_offset=>0
,p_default_owner=>'WKSP_NORAN2026'
);
end;
/
 
prompt APPLICATION 178718 - MAQAD - Event Seat Management
--
-- Application Export:
--   Application:     178718
--   Name:            MAQAD - Event Seat Management
--   Date and Time:   16:53 Tuesday November 24, 2026
--   Exported By:     445146963@TVTC.EDU.SA
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     27
--       Items:                   41
--       Validations:              2
--       Processes:               21
--       Regions:                 67
--       Buttons:                 29
--       Dynamic Actions:          8
--     Shared Components:
--       Logic:
--         App Settings:           2
--         Build Options:          9
--       Navigation:
--         Lists:                  8
--         Breadcrumbs:            1
--           Entries:              3
--       Security:
--         Authentication:         1
--         Authorization:          3
--         ACL Roles:              3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   9
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.1
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_NORAN2026')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'MAQAD - Event Seat Management')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'MAQAD-EVENT-SEAT-MANAGEMENT')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'510B22D5CCDDA30C2851EDA12787FE6984D5EB30CA1FE9692C48C413947DDDE2'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(16884327446212086740)
,p_application_tab_set=>1
,p_logo_type=>'IT'
,p_logo=>'#APP_FILES#MAQAD_LOGO.png'
,p_logo_text=>'MAQAD - Event Seat Management'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_runtime_api_usage=>'T'
,p_security_scheme=>wwv_flow_imp.id(16884335119014086765)
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'MAQAD - Event Seat Management'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124165028Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461369162919
,p_version_scn=>'15861825753120'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'Y'
,p_pwa_manifest_display=>'standalone'
,p_pwa_manifest_orientation=>'any'
,p_pwa_is_push_enabled=>'Y'
,p_pwa_push_credential_id=>16884626592766087631
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(16884328561505086743)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:js-defaultCollapsed:js-navCollapsed--hidden:t-TreeNav--styleA'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(16884329481727086751)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --workspace/credentials/app_178718_push_notifications_credentials
begin
wwv_imp_workspace.create_credential(
 p_id=>16884626592766087631
,p_name=>'App 178718 Push Notifications Credentials'
,p_static_id=>'app-178718-push-notifications-credentials'
,p_authentication_type=>'KEY_PAIR'
,p_prompt_on_install=>false
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154034Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884323056806086728)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884323354933086730)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884323614148086731)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884323987253086731)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884324257857086732)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884324537727086733)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884324835802086734)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884325131534086735)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884325436821086735)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884325770717086736)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884326033694086737)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884326394295086737)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884326678110086738)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16884326959081086739)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/access_control
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884607766307087600)
,p_name=>'Access Control'
,p_static_id=>'access-control'
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_version_scn=>'SH256:sUh16YlciRG9klSoZtcZTfvvJD2zYdjKQV9D3IfGUbU'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884608773001087601)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Access Control'
,p_static_id=>'access-control'
,p_list_item_link_target=>'f?p=&APP_ID.:10040:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-key'
,p_list_text_01=>'Change access control settings and disable access control'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884608267482087601)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Users'
,p_static_id=>'users'
,p_list_item_link_target=>'f?p=&APP_ID.:10041:&APP_SESSION.::&DEBUG.:RP::'
,p_list_item_icon=>'fa-users'
,p_list_text_01=>'Set level of access for authenticated users of this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/activity_reports
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884604497359087596)
,p_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_version_scn=>'SH256:YHgkfo-ih9pxHHGLxqP0cHF8ck23_hWgwdn-JBp8Nts'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884605932996087598)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10032:&APP_SESSION.::&DEBUG.:10032::'
,p_list_item_icon=>'fa-exclamation'
,p_list_text_01=>'Report of errors logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884607442478087600)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Automations Log'
,p_static_id=>'automations-log'
,p_list_item_link_target=>'f?p=&APP_ID.:10035:&APP_SESSION.::&DEBUG.:RR,10035::'
,p_list_item_icon=>'fa-gears'
,p_list_item_disp_cond_type=>'EXISTS'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'from apex_appl_automations a, apex_automation_log l',
'where a.automation_id = l.automation_id',
'and l.application_id = :APP_ID'))
,p_list_text_01=>'Report of automation executions and messages logged by this application'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884604935536087597)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Dashboard'
,p_static_id=>'dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:10030:&APP_SESSION.::&DEBUG.:10030::'
,p_list_item_icon=>'fa-area-chart'
,p_list_text_01=>'View application activity metrics'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884606495362087599)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Page Performance'
,p_static_id=>'page-performance'
,p_list_item_link_target=>'f?p=&APP_ID.:10033:&APP_SESSION.::&DEBUG.:10033::'
,p_list_item_icon=>'fa-file-chart'
,p_list_text_01=>'Report of activity and performance by application page'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884606900933087599)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Page Views'
,p_static_id=>'page-views'
,p_list_item_link_target=>'f?p=&APP_ID.:10034:&APP_SESSION.::&DEBUG.:RR,10034::'
,p_list_item_icon=>'fa-file-search'
,p_list_text_01=>'Report of each page view by user including date of access and elapsed time'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884605415728087597)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Top Users'
,p_static_id=>'top-users'
,p_list_item_link_target=>'f?p=&APP_ID.:10031:&APP_SESSION.::&DEBUG.:10031::'
,p_list_item_icon=>'fa-user-chart'
,p_list_text_01=>'Report of page views aggregated by user'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/application_configuration
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884602859550087594)
,p_name=>'Application Configuration'
,p_static_id=>'application-configuration'
,p_required_patch=>wwv_flow_imp.id(16884332388758086759)
,p_version_scn=>'SH256:01z6ukJ0-1Z6Us8cQjg4pfcVIVbOCpaLhLFvRKRxDnA'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884603365221087595)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Configuration Options'
,p_static_id=>'configuration-options'
,p_list_item_link_target=>'f?p=&APP_ID.:10010:&APP_SESSION.::&DEBUG.:10010::'
,p_list_item_icon=>'fa-sliders'
,p_list_text_01=>'Enable or disable application features'
,p_required_patch=>wwv_flow_imp.id(16884332388758086759)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/feedback
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884609091459087602)
,p_name=>'Feedback'
,p_static_id=>'feedback'
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_version_scn=>'SH256:s15aWBuZhABHOwKzpyU4guxD38vSpSxZDCaivjs8UQE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884609569704087602)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'User Feedback'
,p_static_id=>'user-feedback'
,p_list_item_link_target=>'f?p=&APP_ID.:10053:&APP_SESSION.::&DEBUG.:10053::'
,p_list_item_icon=>'fa-comment-o'
,p_list_text_01=>'Report of all feedback submitted by application users'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884329481727086751)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:ENfiZ0d6Nh4i08WFwpUfYcw1twtXcOUNWso2u-lTLsE'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884598083771087586)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'About'
,p_static_id=>'about'
,p_list_item_icon=>'fa-question-circle-o'
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(16884332681191086759)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884599660709087589)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'About Page'
,p_static_id=>'about-page'
,p_list_item_link_target=>'f?p=&APP_ID.:10060:&APP_SESSION.::&DEBUG.:10060::'
,p_list_item_icon=>'fa-info-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(16884598083771087586)
,p_required_patch=>wwv_flow_imp.id(16884332681191086759)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884597211421087585)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Install App'
,p_static_id=>'action-a-pwa-install'
,p_list_item_link_target=>'#action$a-pwa-install'
,p_list_item_icon=>'fa-cloud-download'
,p_list_text_02=>'a-pwaInstall'
,p_list_item_current_type=>'NEVER'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884599931778087590)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884597715354087586)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Feedback'
,p_static_id=>'feedback'
,p_list_item_link_target=>'f?p=&APP_ID.:10050:&APP_SESSION.::&DEBUG.:RP,10050:P10050_PAGE_ID:&APP_PAGE_ID.'
,p_list_item_icon=>'fa-comment-o'
,p_list_item_disp_cond_type=>'EXPRESSION'
,p_list_item_disp_condition=>'apex_util.feedback_enabled'
,p_list_item_disp_condition2=>'PLSQL'
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884599145639087588)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_parent_list_item_id=>wwv_flow_imp.id(16884598083771087586)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884600537582087590)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'---'
,p_static_id=>'list_item-2'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(16884599931778087590)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884598686363087587)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Page Help'
,p_static_id=>'page-help'
,p_list_item_link_target=>'f?p=&APP_ID.:10061:&APP_SESSION.::&DEBUG.::P10061_PAGE_ID:&APP_PAGE_ID.'
,p_list_item_icon=>'fa-question-circle-o'
,p_parent_list_item_id=>wwv_flow_imp.id(16884598083771087586)
,p_list_text_02=>'icon-only'
,p_required_patch=>wwv_flow_imp.id(16884332681191086759)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884626213069087630)
,p_list_item_display_sequence=>1
,p_list_item_link_text=>'Settings'
,p_static_id=>'settings'
,p_list_item_link_target=>'f?p=&APP_ID.:20000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-gear'
,p_parent_list_item_id=>wwv_flow_imp.id(16884599931778087590)
,p_required_patch=>wwv_flow_imp.id(16884619678079087620)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884601037842087591)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(16884599931778087590)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884328561505086743)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:CcN88RCMi7NSV3w9g_-v-3tKCCd8yi2z4DLReE-jBBY'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154711Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884601647995087592)
,p_list_item_display_sequence=>10000
,p_list_item_link_text=>'Administration'
,p_static_id=>'administration'
,p_list_item_link_target=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-user-wrench'
,p_security_scheme=>wwv_flow_imp.id(16884335042677086765)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884344427173086816)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16886652846662127443)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>unistr('\0627\0644\062A\0642\0627\0631\064A\0631')
,p_static_id=>unistr('\0627\0644\062A\0642\0627\0631\064A\0631')
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
,p_created_on=>wwv_flow_imp.dz('20261124154711Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154711Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/user_interface
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884603620644087595)
,p_name=>'User Interface'
,p_static_id=>'user-interface'
,p_required_patch=>wwv_flow_imp.id(16884332731494086759)
,p_version_scn=>'SH256:R-pmMXiW-l0wY_x2obP86PPDqqaX6VkO83PAveuG_Yg'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884604105098087596)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Theme Style Selection'
,p_static_id=>'theme-style-selection'
,p_list_item_link_target=>'f?p=&APP_ID.:10020:&APP_SESSION.::&DEBUG.:10020::'
,p_list_item_icon=>'fa-paint-brush'
,p_list_text_01=>'Set the default application look and feel'
,p_required_patch=>wwv_flow_imp.id(16884332731494086759)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/lists/user_settings
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16884623296296087625)
,p_name=>'User Settings'
,p_static_id=>'user-settings'
,p_required_patch=>wwv_flow_imp.id(16884619678079087620)
,p_version_scn=>'SH256:OQGnb1n7GAjW62UabHIgG9OuJxcFn8bMLZXt-Fu7xMI'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16884623753514087626)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Push Notifications'
,p_static_id=>'push-notifications'
,p_list_item_link_target=>'f?p=&APP_ID.:20010:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-bell-o'
,p_list_text_01=>'Configure whether you want to receive push notifications on this device.'
,p_list_text_02=>'<span class="a-pwaPush--state"></span>'
,p_required_patch=>wwv_flow_imp.id(16884619352564087620)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/maqad_logo_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := 'FFD8FFE10FFE4578696600004D4D002A000000080006011200030000000100010000011A00050000000100000056011B0005000000010000005E012800030000000100020000021300030000000100010000876900040000000100000066000000000000';
wwv_flow_imp.g_varchar2_table(2) := '00480000000100000048000000010007900000070000000430323231910100070000000401020300A00000070000000430313030A00100030000000100010000A002000400000001000004E6A003000400000001000004E6A40600030000000100000000';
wwv_flow_imp.g_varchar2_table(3) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(4) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(5) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(6) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(7) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(8) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(9) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(10) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(11) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(12) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(13) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(14) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(15) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(16) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(17) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(18) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(19) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(20) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(21) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(22) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(23) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(24) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(25) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(26) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(27) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(28) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(29) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(30) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(31) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(32) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(33) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(34) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(35) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(36) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(37) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(38) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(39) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(40) := '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000';
wwv_flow_imp.g_varchar2_table(41) := '0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000FFDB';
wwv_flow_imp.g_varchar2_table(42) := '0084000101010101010201010203020202030403030303040604040404040607060606060606070707070707070708080808080809090909090B0B0B0B0B0B0B0B0B0B01020202030303050303050B0806080B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B';
wwv_flow_imp.g_varchar2_table(43) := '0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0B0BFFDD0004004FFFC000110804E604E603012200021101031101FFC401A20000010501010101010100000000000000000102030405060708090A0B10000201030302040305';
wwv_flow_imp.g_varchar2_table(44) := '0504040000017D01020300041105122131410613516107227114328191A1082342B1C11552D1F02433627282090A161718191A25262728292A3435363738393A434445464748494A535455565758595A636465666768696A737475767778797A83848586';
wwv_flow_imp.g_varchar2_table(45) := '8788898A92939495969798999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FA0100030101010101010101010000000000000102030405060708090A0B1100';
wwv_flow_imp.g_varchar2_table(46) := '020102040403040705040400010277000102031104052131061241510761711322328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728292A35363738393A434445464748494A535455565758595A636465666768696A737475';
wwv_flow_imp.g_varchar2_table(47) := '767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00FF003FFA28A2800A28';
wwv_flow_imp.g_varchar2_table(48) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(49) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(50) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(51) := 'A2800A28A2800A28A2803FFFD0FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(52) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(53) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(54) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(55) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(56) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(57) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(58) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(59) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(60) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(61) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(62) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(63) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFF';
wwv_flow_imp.g_varchar2_table(64) := 'D4FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(65) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(66) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(67) := '0A28A2800A28A2800A28A2800A28A2800A28A2803FFFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(68) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(69) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(70) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD6FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(71) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(72) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(73) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(74) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(75) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(76) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD0FF003FFA28A2800A28A280';
wwv_flow_imp.g_varchar2_table(77) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(78) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2AD5BD8DEDD7FC7AC2F276F9149FE55D8691F0C7E21EBDB7FB1F45BCB8DDC0D90B76FC28348519';
wwv_flow_imp.g_varchar2_table(79) := 'CF4846FE88E168AF67B7FD9EBE32DC2071A0DC203FDF017F99AD6B4FD997E30DD3051A72C7C67F792A28FA75EB4AE8EC8E538D97C3425FF80BFF0023C0A8AFA37FE1957E310FF973B7FF00C088FF00C69AFF00B2BFC6245DC6CE0FC2E13FC6973234FEC3';
wwv_flow_imp.g_varchar2_table(80) := 'CC3FE81E5FF80B3E74A2BE819FF65FF8CD09C2E98B27FD73951BFAD625D7ECF3F1AACD77CFE1CBCDBEA1323F4A7CC8CE5946363BD097FE02FF00C8F19A2BA7D53C17E2ED125306ABA65CDBB0ECF130FE95CE491490B6C954A91D88C5338A74E50D24AC47';
wwv_flow_imp.g_varchar2_table(81) := '45145040514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400';
wwv_flow_imp.g_varchar2_table(82) := '51451400514514005145140051451400514514005145140051451401FFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(83) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2B434CD2754D6AED34FD1EDA4BA9';
wwv_flow_imp.g_varchar2_table(84) := 'DCE163894BB1FC057D47E09FD8DBE2D78A025C6B890E85037FCFDB7EF78EDE526587B640149B48EAC2E0711897CB429B97A23E4CA9EDED6E6EE410DAC6D231E8A8327F215FAE3E0DFD8D3E10785A259BC462E35EB91DE76F220FFBF719DDC7FBE3E95EF7';
wwv_flow_imp.g_varchar2_table(85) := 'A5785FC31E188C41E1AD3AD74E4002E2DA258CE07FB406E3F89ACDD55D0FACC270362E693AF2505F7BFF002FC4FC8AF08FECCBF18BC5EA278B4B36101C625BE616EA47B6FC13F80AFA2BC3FF00B0D478DFE2AF100F65B284B7EB26D1F957DFD3B05218F5';
wwv_flow_imp.g_varchar2_table(86) := '3DCD66CBA969B09DB35CC519F4670BFD6B3755F43EA30BC1996D157ACF99F9BB2FB91F3DE87FB267C15D2591EE2CAE350755C37DA6E30A4FFBA807E59AF50D23E11FC2AD0940D33C3DA7C7EE62F309FF00BF85AB6AF7C51E1CB01E65DEA569129E06664F';
wwv_flow_imp.g_varchar2_table(87) := 'F1AE567F8ABF0E6190C526BF62A57823CE5A8E691ED52C165343E18D35FF00809E86967636202D84315BAFA408B10FC900150CA109F9FE6FAD70717C49F87F73FEA75CB26FFB6CB5AF6BE21D12F495B4BDB79B0377CB2AF4FCE8B33D1A788C36D09C7E4D';
wwv_flow_imp.g_varchar2_table(88) := '1AEF0C4BCAA0FCA955171C8AAC2FECF2079A873E8C0FF2ABE84901D470471491D09A7B31AA8A7B53C2AE76E0546CE3E98ED55CCADD693B151762EED8CAF41F95021B7DB9D8B9FA0AA8A722A6694751F4A56B22EE89DC955DA8EEA3D15881F9038AE6351F';
wwv_flow_imp.g_varchar2_table(89) := '0E787B52DDF6EB0B69F775F3208DCFE6573FAD6BB4D8E2A9B4D9E284DA33A918CB4923C975BF80DF09F5B56FB4689042CDD5EDCB44DFA12BFA5792EB7FB1FF00812F58B6857F7761F2F0AE1675CFB9F948FCABEAF2E73ED51C8D9193D6A95568F2B11C3D';
wwv_flow_imp.g_varchar2_table(90) := '97575EFD08FC95BF2B1F9B5E28FD943E2368B99743683568802710B6C938EDB1F049FA66BE7CD6FC2FE23F0D5C1B4F1058CF6722FF000CA853F98AFDA7572783D3D2AB5EDBD9DFDB7D8B51892E22FF009E72A8913FEF960456AAB773E631BC05869EB86A';
wwv_flow_imp.g_varchar2_table(91) := '8E3E4F55FA1F889457E9D78BBF669F865E252F35842FA4CE7A35AF31FE31B7F42057C9DE35FD9A7C7FE18DD73A322EAF6CBDEDBFD601EF19F9B8F5008AD63522CF8CCC385730C27BCE1CD1EF1D7F0DFF0003E76A2A59A09ADE430DC21475E0AB0C11F854';
wwv_flow_imp.g_varchar2_table(92) := '5567CE05145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005';
wwv_flow_imp.g_varchar2_table(93) := '1451400514514005145140051451401FFFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(94) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2BD37C15F0A3C4DE32B66D63743A669311C4BA85F3886DD71D813CBB7FB2809AF6BD';
wwv_flow_imp.g_varchar2_table(95) := '26F7F661F85522CD2C773E3BD4E3EE57ECD62ADEC1B96C7B820FA52B9D5470AE7AC9A8C7BBFD16EFE48F1DF871F053E247C54B8F2FC23A6BC900FBD7327EEE05C7AB9C0FC0735F787827F61FF06786ADD356F89FA91BF752098623E45B0F62ED863F8015';
wwv_flow_imp.g_varchar2_table(96) := 'E07E22FDB5FE25DD5A7F64F82ED6CFC3F6883112DBC7BDA31FEC96F957F05AF98BC4DE3BF18F8CAE5AEBC53A9DCDFBB1CFEFA42C3F01D07E02A6CDF91EB51AF96617554DD5979E91FBBFCCFD736F8BFF00B35FC1BB3FECCD02EAC6D8A7C8D0E969E6487D';
wwv_flow_imp.g_varchar2_table(97) := '9D9724FF00C09ABC63C4BFB75F85AD1A48BC23A24F72470925CC8B129C77DAA18D7E63E7B525254D1D1578B71BCBC941469C7B451F606BFF00B69FC58D4E423494B3D3A3EC238FCC3F9B9FE95E47AA7ED03F18B57568EF35FBA08DFC31911AFE4A0578DD';
wwv_flow_imp.g_varchar2_table(98) := '157CABB1E456CDF1B57F895A5F79D2DCF8CBC5B78775DEA77521FF006A673FD6B0E6BBB9B87325C39918F763BBF9D56A299C0E727BB1DB8FB7E54DA28A091727A52EE3FE45368A00B305DDD5B36FB791908EEA48FE55D4D87C43F1CE98EAF61ABDE45B78';
wwv_flow_imp.g_varchar2_table(99) := '1B677C63E84E2B8DA28348559C3E076F43DCF4EFDA3BE3069F2239D5DAE020C059911C7F206BD3B42FDB0BC5F681535ED3EDAF003CB464C4D8FD457C7D454B8AEC7A5433DCC28FF0EBCBEFBFE0CFD2DF0F7ED6BF0EF53221D662B8D35BA6597CC41F8A64';
wwv_flow_imp.g_varchar2_table(100) := 'FF00E3B5EEFA1F8E3C2DE288BCDF0EEA36F780606227048CFB75FD2BF16EA686E27B79566858A3AF2181C11F43DAA1D147D160F8EF194F4AF1535F73FC34FC0FDBB79CEEDB48AE0920D7E51F85FE3D7C4EF0A8115B6A2D730818F2EE879CB8F62DF30FC0';
wwv_flow_imp.g_varchar2_table(101) := '8AFA4FC27FB59E897AC96DE2FB26B263C34D09F323FF00BE7EF28FFBEAB17464B63EB303C6980AF68D4F71F9EDF7AFF807D8AEE7F2A83CD35CD683E29D0BC5167F6ED02EE2BC87FBD13671F51D47E22B795FB1AC9AB687D5D3A90A9152A6D35E43CC981D';
wwv_flow_imp.g_varchar2_table(102) := '699BE8205427E5F9BD2828B238148C72BC7F9C553DD8E49A9D1835052389F197C32F05FC408597C4D62B2CC781731FEEE75FF8181CFF00C081E3D2BE23F883FB3378AFC3224D47C2CDFDAD649CED55C4E83DD39C81EAB9FC2BF459E5551B6A9C9229E9DB';
wwv_flow_imp.g_varchar2_table(103) := 'F4AD2351A3C0CD786F058E579C7967DD68FF00E09F8BEE8F1398E41B597820F18A657E9B7C4CF829E17F884AF7FB7EC5A891C5CC6BF78FFD345FE2FA8C1FAD7E7DF8CFC05E25F01EA26C35F80A02488E55E63900FEE9FE9D4574C6699F94E73C3B8ACB9D';
wwv_flow_imp.g_varchar2_table(104) := 'E6AF0E925B7CFB1C6D14515678214514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514';
wwv_flow_imp.g_varchar2_table(105) := '500145145001451450014514500145145007FFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(106) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A9A098DBCAB3285257A06191F974A868A00D5D535CD635B9125D5AE64B831A844DE721147';
wwv_flow_imp.g_varchar2_table(107) := '40A3A01EC2B2A8A281B77DC28A28A0414514500145145001451450014514500145145001451450014514500145145001451450069695AC6ABA1DE2EA1A3DC496B32747898A11F957D3FE07FDA8F5FD3D92CBC6F17DBA0E8678C05987B91C2B7FE3B5F275';
wwv_flow_imp.g_varchar2_table(108) := '149C53DCEFC0E698AC1CB9B0F36BCBA7DDB1FAE3E14F883E18F1A58FDB7C3B771CE146593A489FEF29C11FCBD2BAC0E3B9AFC71D3753D4347BD8F51D2E67B79E239578CED61F88AFAF3E1F7ED3658C7A5FC4041E82F225C7FDF683F9AFE55CF2A3D8FD17';
wwv_flow_imp.g_varchar2_table(109) := '28E35A35AD4F18B925DD6DFF0003F23ED1CAF51D299E784E056569DABD86AF609A8E972ACF6F28CA3A1CA91F85592E186056163EEA338B4A517A13BCC4B5024ECC3AD53CB67914A5F818AD34B583CCD08E4EDD2A96B1A0685E24D3E4D2F5CB58EEADE4E1';
wwv_flow_imp.g_varchar2_table(110) := '91C71F86390476239A55931CD4BE6F1C52DB60928CE2E33575D8F81BE2F7ECF5A9F839A5D7FC22AF79A4A8DEE9F7A5807FB58FBCA3FBC07D40AF99ABF659242473C76AF923E31FECF76F7C92789FE1FC3E5DC0CB4B649F75FDE21D8FFB1D0F6F4ADE9D4B';
wwv_flow_imp.g_varchar2_table(111) := 'E8CFCCB88B843D9A789C0AF77AC7B7A79791F10514E6468D8A38DA57820F18C536B63F3E0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(112) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD4FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(113) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(114) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803B7F057C41F13F80AF85DE833E10FDF85F989FEABFD4608AFBEFE1B7C57D13E2259FFA3FEE2FA25CCD6EC7918EA57D57F977C57E66D5BB1BEBDD32EE3BFD';
wwv_flow_imp.g_varchar2_table(115) := '3A5682688864743B5948F422A2504CF7F25E21C465F2B2D69FF2FF009763F5E7CEDD4707A57CC1F08FE3B5AF887CBF0F78C192DEFBEEC53FDD49BD8F656FD0FB57D428371CF4AE671E53F5DCBB33A18DA4AB507A76EABC98F040E4D21231C5348E33DAAB';
wwv_flow_imp.g_varchar2_table(116) := 'FDD3C54A47A05B121A7F984AE2A8123A934D321CF145877D0F9B7E387C1A4F122C9E2DF0BC58D45799A251C4E07703FBFF00FA17D7AFC30CAC8C51C608E083DABF5E51C30D98E2BE59F8E5F0746AAB2F8C3C2D1137606EB88507FAD03AB281FC43B8EFF5';
wwv_flow_imp.g_varchar2_table(117) := 'EBD14EA7467E77C53C35CD7C66156BF6A2BF35FAA3E2AA29718E0D256C7E6C145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014';
wwv_flow_imp.g_varchar2_table(118) := '5145001451450014514500145145001451450014514500145145007FFFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(119) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A29715E99E07F835F147E23CCB1782F42BBBF56207991C47CA19F573851F9D0694A8CEAC9429C';
wwv_flow_imp.g_varchar2_table(120) := '6EFB24799515FA35E09FF826B7C60D7156E3C65A85868499C34658DC4D8F609F27FE3D5F45687FF04D0F85BA7B67C51E24D42FFDA08E3B6C7E7E6566EAC11F4F84E09CE2BA4E3439579D97E0F5FC0FC5BC7A52ED61DABF7FF4AFD87FF65AD1A3DB369535';
wwv_flow_imp.g_varchar2_table(121) := 'F7BDCDD393FF008E141F90AEA93F66EFD9934C6FF41F09D82F007CFBA4FF00D0D8D47B78F63DAA7E19E64FE3A905F37FE47F3AB8C52E2BFA378BE0B7ECF36AC1A3F0AE9648F5814FE8453DBE177C0A8FEE78634B1F4B64FF000A5EDD763A7FE21862FAD7';
wwv_flow_imp.g_varchar2_table(122) := '87E3FE47F38B8A5DA6BFA3D8FE1C7C0E51CF85F4A3FF006EB1FF0085325F87FF000394E0785B4AFC2D63FF00E2697D63C87FF10C713FF4111FB99FCE2ED2280A4F4AFE8DA3F879F0371CF85B4BFF00C058FF00F89AB4BF0F7E060E9E17D2FF00F01A3FF0';
wwv_flow_imp.g_varchar2_table(123) := 'A3EB0BB0FF00E218E27FE8223F733F9C1F2DBDA93CB6AFE9360F017C105E13C35A58C7FD3AC7FF00C4D2CDE04F8287AF8674AFFC058FFC28FACAEC35E18623FE8223F733F9B0D87DA8D87B62BFA3697E1F7C0F91B0DE16D2FF000B58FF00F89AA8DF0E3E';
wwv_flow_imp.g_varchar2_table(124) := '0867E5F0BE998F6B64FF000A7F585D84FC31C4FF00D0443EE67F3ABE5B51E5B57F45F1F807E0B2703C31A67FE0327FF1353FFC203F045FEFF8634CFF00C068FF00F89A3EB1E40BC32C4FFD0447EE67F393E5B53844D5FD1A8F871F03DFA78674CFFC068F';
wwv_flow_imp.g_varchar2_table(125) := 'FC28FF008579F0523E53C37A68FA5B27F851F58F21FF00C431C57FD0447EE67F397E43D31A3753822BFA3E4F017C18F2DA25F0EE9BB5B83FE8D1FF0085735AB7C1CF801AABFF00A7F8634F90638C44138FF80E29AAFE44CFC33C5AF86BC7EE67F3C85587';
wwv_flow_imp.g_varchar2_table(126) := '51495FBE171FB2FF00ECCBA8C46DC7862DE2DD8F9E29665618F4F9F1FA579D6ABFB057C05D5A161A44FA8E9F29E856659101FF0075933F8669FB789C15BC37CD20AF07097A3FF348FC54A2BF50BC4FFF0004D8D6153CDF03F89A0B9C03F25EC260FC0142';
wwv_flow_imp.g_varchar2_table(127) := 'E3F302BE53F1C7EC8BF1F3C048D71A96832DD40A09F36C88B85C0EF84CB01F55156AA45ECCF9DC6F0C66785D6B61DDBCB55F81F34D1534F6D3DACAD6F7286374E0AB0C11F876A86ACF06D60A28A2800A28A2800A28A2800A28A2800AFAB7E0CFC739EC25';
wwv_flow_imp.g_varchar2_table(128) := '8BC29E349F75B10120B97EB1F60AE7FBBEFDBE9D3E52A2938A6AC7765D98D6C15655A83B79746BB33F6015B72064E54D44DF2715F197C0CF8CE74D921F05F8B25FF463F25B4EE7FD59EC8C7FBBE87B7D3A7D9D210703BD72B8F2E87ECF9466D471F4155A';
wwv_flow_imp.g_varchar2_table(129) := '7A3EABB7F5D084E3D2985B6F2295AA32683D6B8F5938F4A78393BB3D3A7B55614ACF8C6690CF8F3E3E7C2B4B1924F1CF87A3C43237FA544A30118FF181E87B8EC6BE54AFD63BC861BCB77B5B841247229565619054F041FC2BF397E27F80EE3C0BE227B6';
wwv_flow_imp.g_varchar2_table(130) := '404D9CF97B77FF0067FBA7DD7A56F4A77563F2AE2EC8BEAF3FADD05EE4B75D9FF933CDA8A28AD4F880A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28';
wwv_flow_imp.g_varchar2_table(131) := '00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD6FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(132) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28AFA13E08FECD9F10FE375F2BE8B07D934A46DB35FCC3112FA85FEFB7B2FE38A4DA5B9D185C256C4D';
wwv_flow_imp.g_varchar2_table(133) := '45468439A4FA23C0ED6D2E6FAE12D2CE3696490ED5441B989F40075FC2BEF4F839FF0004FCF8A5E3E58757F1DB8F0CE9B27389977DD30F68B8DA3FDE23E95FA43F073E03FC29F805A6AB6816AB77AA9FF59A85CA869C9FF678C20F65AF4DD5BC6D70E764';
wwv_flow_imp.g_varchar2_table(134) := '4715CB3AEF689FAB64BE1DD2825533395DFF002ADBE6FF00CAC799FC3CFD93BF674F84A893A694BAB5F20FF8F9D47139CFAAA6022FE02BDD26F1B69D6118B6D3E3548D06155005503D80AF11D43C44EE4BBB135C9DD6BAF9C0AC2EDEACFD130B86C36121';
wwv_flow_imp.g_varchar2_table(135) := 'ECF0B4941792B1EE77BE3EB993EE71E95CADD78BAEDF25E4AF1E935A76E03565CDAB499EB4D1B4AAB67AA4FE2491FAB9AA075E3FDEAF2F7D41988AAEF78D9E0D02E63D4C6BAC067355DF5D5EB9AF31FB7BA8C5567BF6F5A560E63D29F5E3D9B8A81F5F3D';
wwv_flow_imp.g_varchar2_table(136) := 'CD79A3DEC981B4D4125E483BD35125C8F4E1AEBF396E2AC26BAFB73BBDABCA16F6423AD5A5BB6DB926ADC10299EA7FDBA41C06A5FEDE23F8ABCB85F90734BF6C3C13472D814CF511AE2B7DE6A4FEDA5C7DEE95E5A6F588C74A88DEB8EA68E541CC7AB8D6';
wwv_flow_imp.g_varchar2_table(137) := '38CB3533FB6B6F7AF2CFB748083520BE7DDCD2E40E6B1E9DFDB8F9E0D28D6589EB5E6A2F9F76734E37EE7834D4439CF4C4D5D941E7E951B6AD27F7ABCED2F9B3934FFB6F634728731E996FADB03D6B760D79C725EBC5A3BD61DF8AD08F527C75A39514A7';
wwv_flow_imp.g_varchar2_table(138) := '63DEEC7C5F2C0C06E35DAD878E2D8B0130EBC57CB69A9B03CF4AD4B7D5D8105BB52E435559A3DBBC6DF0CFE0D7C5CB768BC71A25ADF4920C0B8DBE5DC2FD244C371F5C57C03F16FF00E09C8F1C536B1F05753FB42A8C8B0BF601CFB24A0053F4603EB5F5';
wwv_flow_imp.g_varchar2_table(139) := '8D9F88E5848C374AEF747F1ACD190ACD91E869A94A278599E41976617F6F4929775A3FC3F53F9E2F16F82BC57E04D624D03C5F61369F771F58E642871EA3B11EE38AE5EBFA58F17687F0FF00E2CE8ADA078E74C835181810A251F3464F7471F321F7535F';
wwv_flow_imp.g_varchar2_table(140) := '92FF00B457EC57AFFC3549BC5BF0E8CBAB686BF349191BAE6D87FB4147CE83FBCA38EE3BD7453AC9E8CFCAB3FE06C56062EBE19FB4A5F8AF55FAAFB91F07D1474A2B63E1428A28A0028A28A0028A28A002BEC4F813F1725BBF2FC13E279B2EABB6D257FE';
wwv_flow_imp.g_varchar2_table(141) := '203A464FFE83F97A57C774E566460E87047423B526AFA1E8E579955C0D755A97CD746BB1FAD85FE5C8E951B37033D2BC2FE0A7C4AFF84CB486D275761FDA168A371E8644E81BEBD9BF3AF6E2481CF6AE56ADA1FB7E031B4B174235E8ECFF000F2149E693';
wwv_flow_imp.g_varchar2_table(142) := '7F35016E79A370CD23B0B391C115C4F8FBC1761E36F0F4DA45E00AF8DD0C9DD241D0FD3B1F6AEC9180C0A648C4A90DD29EDAA30C450856A52A5515E2D58FCADD474EBCD22FE5D33508CC5340C51D48C104552AFABFF684F048658FC6960A4B0C47738E98';
wwv_flow_imp.g_varchar2_table(143) := 'E8ADFD0FE15F2857545DD1F85E6B974B0589961E5D36F35D028A28A679C145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514';
wwv_flow_imp.g_varchar2_table(144) := '500145145001451450014514500145145007FFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(145) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28AFD12FD8F7F66F5D63528BE26F8F6DB7595AE1ED6DE41C3C9FC2CC3B81D40A9949455CF5327CA2BE63898E1A82F57D12EE6FFECAFF00B16C5E21B6';
wwv_flow_imp.g_varchar2_table(146) := 'B7F891F196168F4E6024B4D34FC8F38ECD2F754F45EADEC2BF4C6EF56D3345B44D2743823B4B6817647144A11114740A0702B3759F1210BE4C27681C715E5DA9EAEC495CF35C339393D4FE81C9B25C2E5747D8E1E3EF759757FF0003B23A3BDD65A4725D';
wwv_flow_imp.g_varchar2_table(147) := 'AB95BCD586320D7353EA4FCE6B027BE25B19A4A1DCF45CCD8B9BF763D6B1A7B93BB8359725D13D0D56799874E28B6866E4699B81D7B554927CF24D50F3475F5A4041C9156668BDE715E2944BEB544B0C540D2FA54A46899A4F20AAA5F359ED38F5A3CD26';
wwv_flow_imp.g_varchar2_table(148) := '9F28AE5EDD9E9556590EEC0A67982AB3120D5450365D8E518E6ADABF19AC847C54E25CF02A88BF6344361294303815515F0B8A5DE3B5229165980A88B8355FCC1D0534B8A6172CEFA70900ACDDF4E0D8E290AE69ABD299081CD518D805E694CBBB8EC281';
wwv_flow_imp.g_varchar2_table(149) := '97C4BC0C54C1F3C9ACBF338F6A413F6A4346A79D83CD4A938EF5925CB0C548AFC74A2E49BB1CF9C66AD2DC7A1AE792403906A5139F5A63B9D32DF608CD5F8355643F29AE384F85E2A78E6F985292D0A523D5B4FD7E688A9DDCD7ACE8DE248E78C25C1F6F';
wwv_flow_imp.g_varchar2_table(150) := 'A57CC905DB83935D6E97AABC6C1B3D2A1474358D468F12FDA67F647D17C64B71E39F8650C765AAE0C935A26161B8C752BD91CFFDF27DABF24AEED2E6C6E5ECEED1A296225591860A91D88AFE8974ED5C4B1842723DEBE1DFDA9FF67DB1D7E33E2FF0A401';
wwv_flow_imp.g_varchar2_table(151) := '2FCF555E04BFEC9FF6BFBA7F0ADE954FB2CFCDF8BF83E15632C6E023697DA8AEBE6BCFCBA9F969454B34325BCAD04CA51D0ED2A460823B63B5455D27E4160A28A2800A28A2800A28A28036BC3BAF6A1E18D66DF5CD2DB6CD6ED91E8477523D08E0D7E90F';
wwv_flow_imp.g_varchar2_table(152) := '84FC5161E2FD020D72C0FC930F997A9461F794FD3F960D7E6257B37C1AF880DE0FD7C585EB7FA0DE90ADE88FD037F43EDF4A89C6EB43EAB8573AFA9623D9547FBB97E0FA3FF3FF00807DE8F91C8A8813E949E60930CB4B8E322B9AC7EC5E84C0D0EDC6D3';
wwv_flow_imp.g_varchar2_table(153) := '51AB7E94C2475AAE8053D4AC2D754B29B4EBD4DF0CE86375F556E3FF00D55F9C3E34F0BDD783BC4973A0DCFCDE537C8DFDE8CF2A7F2AFD2AE4F4AF9EFE3EF83FFB5F425F12DAAFEFF4FE1C01F7A26FFE24FE86AA94ACEC7C7F18E53F58C2FD620BDE87E5';
wwv_flow_imp.g_varchar2_table(154) := 'D7EE3E2FA28A2BA0FC8C28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFD0';
wwv_flow_imp.g_varchar2_table(155) := 'FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(156) := '28A2800A28A2800A28A2800A28A2800A28AEBFC09E13B9F1AF89ED740B7CAAC8D991C0FB918FBC7F2E9EF8A0D28D29549C69C15DBD11EFFF00B37FC186F18EAB0F89B5C877DA2C9B6DA22389A41DCFFB09DFD4F1DABF60A116BA168F169367C470AE3D32';
wwv_flow_imp.g_varchar2_table(157) := '7B9AF16F851A15A689A786B58FCB82CA316D6E3D001CD76DAAEA7C95CD70D49F333FA1F87326A595E11538AF7DFC4FFAE8BA11EA3A8673CD7117B76D29C93802A6BDBA623835CB5CCC49C52823D99489E4B93922B2A6B8E6A096E1B183F855367CAE7156';
wwv_flow_imp.g_varchar2_table(158) := '6372C34A36FCB55F70200E951EEE7AD3377A8E28484C9CBFAF5152239C552C8CE3B0A0B738A2C496CBEEE0555958F6A456DA79E94C764A2C55C70DBD6A4561D2AB6EE3814AAD41372C64E2A273D28E9C5459E78A65127D29DBF1CD404ECF614D272DD682';
wwv_flow_imp.g_varchar2_table(159) := '6FD0BA1C28A4DE377155376393CD2EF27E94865CDEA29BBEAA6E39C1A4DE00E3AD0172C96E4669C0AD56CE715202A3AF6A609964BE06051E601DAAA973D0537791D68197449F2E314CDC076A803E78A7292783458772DEE41C8A717C70954B7629E1B8E3';
wwv_flow_imp.g_varchar2_table(160) := 'AD2B124C5F9E6A51266A9826A553CF038A00B9E66302A749BB7AD661240F978A5F30E467A526866EC5363E4AD086EB66066B9D563DAAE238DD9A690D33D1B4AD58A115DCCEB06BBA5C9A75C1E245C0F63D8D78A595C156F6AF40D16FCB1DB9C52B753683';
wwv_flow_imp.g_varchar2_table(161) := '3F3AFF00693F84CF134BE3DD263DB246765FC4A3B8E3CD1FFB37E75F16D7EDC7C40D22CEE2E4FDA630F05F4656443D1B1C11F88AFC8EF8A5E05B8F0078B67D1D81FB3BFEF6DDBFBD1374FC4743F4ADE94EEAC7E37C7590AC356FAED05684F7F27FF04F38';
wwv_flow_imp.g_varchar2_table(162) := 'A28A2B63F3F0A28A2800A28A2800A28A2803EEEF823E2F3E27F0B7D8EF24DD7763FBB7CF5298F91BF2E3F0AF6BDB818AFCF5F845E2F5F07F8CEDEE2EDCAD9DD7EE2E71FDC62307FE02403F857E8417C633FA56135667EC7C2999FD6F04A127EFC347E9D3';
wwv_flow_imp.g_varchar2_table(163) := 'FCBE44440ED420A71C6693233507D4A4039A8AE2086E21782E504913A94743D0A9E08FCAA5A43404A29AB33F36BC75E1A7F0978AAF3426E5227FDD9F543CA9FCAB92AFA9FF0068BF0F2ECB2F12C0BF77FD1E52076EABFD457CB15D317747E0F9D607EA78';
wwv_flow_imp.g_varchar2_table(164) := 'CA9416CB6F4E814514533CB0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD1FF00';
wwv_flow_imp.g_varchar2_table(165) := '3FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(166) := '800A28A2800A28A2800A28A280140CF02BF40FF67FF02AF85BC1EBE23BD51F6BD582C838E5211F747FC0BEF7E43B57C59E01F0D3F8BFC5F61E1F5C62E2501F3C008396FA702BF54E382379E0B18142C7958D5470028C0C56555E963F42E00CAD54AF2C64';
wwv_flow_imp.g_varchar2_table(167) := 'D690D17ABFF25F99ED9A7E34BD02DECC70766E3F535C8DFDE12E726B73559B9DBD02F15C2DE4C19F1DAB9A28FD864FA0C96EC9E2B32497239A8DA519C0AAA5C74A2C48D76F5AAACC47B53A461DEA12C4F154492861B78E94D2C39C0A4DD91C0C0A84EE1C';
wwv_flow_imp.g_varchar2_table(168) := 'D048EDE3AF4A6E49C5343656A267F9B6F4A622D677706A1E9C76A6EFE3DE9339EB4EC48E241E9D28DDBB8155CB6DF9453D58678A76122C063D334D63406C8E0546CCDD0D240C933EBF851B7D29831C54E2863488D891C5337761C548480306AA93838A12';
wwv_flow_imp.g_varchar2_table(169) := '0B8F2DCE28C9E82A204039A703CE169D886C9549ED4EDF8EB55F76D3FE14E0B93F350059539E94DDA29514A8C1A918608C74A9D8D16C3141152AB54048C6450877555857276600FB53371EA690F4F7A6641E0D4944E0B1E4548ACA7DAAB6EC71D28575EB';
wwv_flow_imp.g_varchar2_table(170) := 'D85022E9E4714E4E993D2AAA38ED5286C73458772D21C0E3F0A993701CD565231B854E87FF00D540D1A3036DC575BA5DC2A30AE2A36C1F6AD2B5B828E3141A26777E2ADB79A079E393032B0FA7435F1D7C7FF07C7E28F0349A94099BBD28999481C98BF8';
wwv_flow_imp.g_varchar2_table(171) := 'D7F2E47D2BEB5697ED3A64F037478C8FD2BCA7CC8DD0C730CABAED61EC460D11D35479D9BE0E18CC34F0F3DA4BEEEDF71F91C460E292BADF1D7879BC29E2DBFF000F9E96D2955E73F2755FFC748AE4ABACFE73AB4E54E6E9C96AB4FB828A28A0CC28A28A';
wwv_flow_imp.g_varchar2_table(172) := '0028A28A0051C57DE1F063C5B278A3C271DBDDBEEB9D3F10BFA9403E43FF007CF1F857C1D5EC1F053C52DE1DF19476B21FDC5F8F21876DDFC1FAF1F8D4CD5D1F43C3198FD531D06DFBB2F75FE9F733EF16F97A734DC90338A42E08C8E4541B80E474AE74';
wwv_flow_imp.g_varchar2_table(173) := '99FB616835049CE2AB071F8535981E86981CBF8EB4287C4DE17BCD1C81BA48CEC3E8EBCAFF002C57E71BA346E637182A7047D2BF4EDD9BF87B57C1DF16F418F41F1B5CA5BAED86E713C63D9FFF00AF5749F43F3BE3CC0694F171FF000BFD3F53CCE8A28A';
wwv_flow_imp.g_varchar2_table(174) := 'D8FCD828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFD2FF003FFA28A2800A28A280';
wwv_flow_imp.g_varchar2_table(175) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(176) := '0A28A07A5007D61FB2F6841B51D43C4F27482316E83BE64E49FC0015F71E83B5B59B553FDFFE95F3DFC03D20699F0D2D266037DDBC93F1D704ED1FA28AF6FD1E6F2358B797A6D715CF3DCFDDF85308B0F96D15FCCAFF007FFC0B1EA1ACB7276D70372DF3';
wwv_flow_imp.g_varchar2_table(177) := '115D86A529939CD7217985E958AEC7D4C8C96240AAFED524876F22A11C9E6A85D04DE6A36CFD295BDA999C8C9ED4D112629217AD46CC08CD31B9E9C542CCC074A68CEE4DBF183EB50138CFBD203DBA5349C3014C571C0B0A781B8E29810E723A6299E6F9';
wwv_flow_imp.g_varchar2_table(178) := '7DA993CC58318C7151EDEC6AD46623179B33AC6BEAC428FD702ABCD75A62AF1756F8FF00AEC9FF00C5524CAE5D2E8DCD074CBED7F56B5D034785EE6F6F668EDEDE18C65E49642151547A924015FDAEFECB1FF06B6FC189BE18586AFF00B5DF8A75C9BC59';
wwv_flow_imp.g_varchar2_table(179) := '7B6E93DCE9FA14AB6B6B62CE01F277905A574E8C7A67A715FC7FFEC6D7EA9FB607C2A9A165914F8B749C152194FF00A427A715FEBE16B3B34AC475DCDFCEB48413D4F80E31CF31784F654B0D2E5BDEFDF4B1FE6F3FF0586FF822BF887FE09BD6BA77C61F';
wwv_flow_imp.g_varchar2_table(180) := '86BACDC78A7E1C6B1742C7CEBB40B7BA6DD30CC71CE57E574900212418F986D3D457E0E452E4715FE96FFF00070F69D05F7FC1267E26B3A8CC577A13AF1D08D4ED871E9D6BFCCCAE5E3B09B6CD2C7193D37BAAF1F8914A4923D7E15CD6BE3705ED2BEB24';
wwv_flow_imp.g_varchar2_table(181) := 'DABFC97F99B279E16A3DB5420D46C1C61AE60FFBFA9FE356DB50D29463ED56FF00F7F93FC6A343E9D6DA8E087F878A8CB6071D6A03AA6964E05D5BFF00DFE4FF001A956E74D93A5CDBFF00DFE4FF00E2A9A16AF61F148BBB0F8E3BFB57F5D5FF0004D3FF';
wwv_flow_imp.g_varchar2_table(182) := '00836EBC3BF1EBE07689FB40FED7DE20D5B478FC4F6E979A6E83A46D8274B49466292E26604AB3AE18228E0119E6BF902BC744824B9B77491554F28C18703DABFD8A7F67C9228BE0F7850ED0BFF124D3C01D87EE13A55C628F8AE2FCDF1582A54E1877CA';
wwv_flow_imp.g_varchar2_table(183) := 'E4DEBE96D8FE18BFE0ACDFF040487F631F83B7BFB4AFECCFAEEA3E21F0B68650EB5A66AA15EEECE072105C452A01E646AC409148CAE7238CD7F324B36F515FEAEDFF00053A8A2B9FF827D7C6E8CA823FE106D79BD795B3908FC88AFF0025FB2BE4B7B787';
wwv_flow_imp.g_varchar2_table(184) := 'ED12A4619171BDD53B0E992289248DB84B38C46330D2FAC3BB8BB5FCADE47547938A154118E98A6D9986E47EE248E53E91BABFE809A748361E6B33ECE3B5C3711C7A530391D29BBFB0ED50B39CFD290AE4A5C74A6072699D695630DF2D302DC2C4559072';
wwv_flow_imp.g_varchar2_table(185) := '70DC5530483B6AC2E3B5265245B5F9B818AB4B818AA3195FA55947CF23AD48CBB93C1A962739AA818714F4386C1A1148EB2DA606065FF64FF2AF3012EF55C7A576C25315B3B9FE143FCAB86B443F2E7D2A92D099BD8F8CFF00695D23ECDE29B4D68702F2';
wwv_flow_imp.g_varchar2_table(186) := 'DC0200FE288E3F911F957CDB5F757ED2DA5FDA7C136BA9A8FF008F5BA0A7E92291FCF15F0AD6F4FE13F09E2EC2AA39A554B6767F7AFF0030A28A2ACF9A0A28A2800A28A2800A92196482559A13B59082A47623A5474500B43F477C17AF2F88BC3567AB8E';
wwv_flow_imp.g_varchar2_table(187) := 'B2C6370F461C11F98AE9D8639AF9DBF677D67ED1A1DEE8721C9B5904A9FEEC9C11F98AFA2F39C0AC1AB33F77C9319F59C0D2ACF7B59FAAD08DB23EED44CCDB703A0A9995B1815128E3E6A47A8205DC38AF9D7F682D0966D1ECF5E88736EE617E3F85F91F';
wwv_flow_imp.g_varchar2_table(188) := '957D1EB83D2B8CF1FE95FDB5E0DD4B4E0092D097403FBD1F229AD19E4E7B84FACE06AD2B6B6BAF55AA3F3C28A53D79A4ADCFC2828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002';
wwv_flow_imp.g_varchar2_table(189) := '8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(190) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A9228DA591628C65988000F5A8EBAEF0169AFABF8C74DD3D08064B88FAF4C29CFF4A0D28D3739C60BAD91FA45E18B08B48F0F';
wwv_flow_imp.g_varchar2_table(191) := '5969D00D8B0411A05F4C002B763212E51FB2906A08BEE01EC2A37CEFE3A5735CFE8EA34D538469C76492FB8F55BDF55E95CB5DB8CF1DAB76298DCE9D04E3BA0FD2B99BC62AC6B2B6A764999B210F93D2A0C53DC2E698481C8AB206F238A85BD0538B1A8B';
wwv_flow_imp.g_varchar2_table(192) := '233CD3BA24711CE7B7A544477078A393C5018E31DA8448CE473D6A30DCF34F38CE69A41E08A64B2787E66007E55FB0DFF04CCFF8231FC77FF828F6AA7C5E2E0F843E1BD8CDE4DDF88268B7B5C48BF7A1B28F812C83F89BEE277AF83FF62AFD997C51FB64';
wwv_flow_imp.g_varchar2_table(193) := '7ED53E09FD9AFC285A27F13EA0915D4EA33F66B18FE7B99BFE01103F8D7FAB77C34F00FC23FD99BE0AE9FE0EF08C56FE1EF06F83B4CF2E356C4715B5A5B265A473C73805DDBB9C9AB846ECF8EE28E2096060A8505FBC97E0BD3F23F337F670FF008215FF';
wwv_flow_imp.g_varchar2_table(194) := '00C134FF00674D3AD205F8796FE2CD52DD46FD4BC44C6FA695C63E6D8711AFB285C0AFB4EF3FE09F5FB0D0B6253E0CF845FDBFB1ADFF00F88AFE3A7FE0A31FF07227ED11F137C77A97823F61ABC5F057826CE47B78757302CBAA6A4838F3817F9608DFAC';
wwv_flow_imp.g_varchar2_table(195) := '6A016DB82715F87B3FFC14CBFE0A1B25C19E6F8D9E32CB1C9DBA9103F0013154DC7B1E14386737C44555C4E21C5BE8DB76FBB45E88FBEFF6EFF873E0DF869FF0704CFE07F879A45A683A2E9FE38F0BADAD858C2B6F6F12BDB5939D91A00AA0B316381C93';
wwv_flow_imp.g_varchar2_table(196) := '5FE93F6F1BC5336E1D18FF003AFF00255F803F15BC5FF127F6E4F87FF16BE316B975AE6AF79E2CD1A6BFD4F5197CC9E5F2E6890348F81F751428E380057FADEB98F7B2E403CFF3A297539B8DB0EE8470749BBB8C2D7F4B1F885FF070D5D2DBFF00C125FE';
wwv_flow_imp.g_varchar2_table(197) := '273F66BAD087E7A9DB57E32FFC1B31FB2F7ECE3FB40FC10F8A5AEFC6AF01689E2FBDD335EB286D66D52C92E9E28DEDD89452C0E0646702BF5DBFE0E2ED56C2C7FE0933F112DAEA5547BABED0618431C1793FB4ADDB6AFA9DA09FA0AFF3EBF82BFB577ED1';
wwv_flow_imp.g_varchar2_table(198) := '7FB3F69D79A5FC10F1D6B9E12B5D42459AEA1D26E8DB24D220DAACC0039201C0F6A2764F63B786F0553179355C3D29F2373DFD397B1FEA4517FC13B7F615B78C793F06BC20BC74FEC783FF0088A826FD803F6244FF0057F073C23C7FD4120FFE22BFCCFE';
wwv_flow_imp.g_varchar2_table(199) := 'FBFE0A53FB7DCBD3E34F8CC7D35461FF00B2D61AFF00C1467FE0A03BBFE4B5F8CF1FF6146FFE26A6F1EC37C1B8FDBEB7FF00A57F99FE9B36FF00F04FCFD88A47DD27C1BF08FF00E09201FF00B256B37FC13EBF61C29B0FC1CF0811FF00606B71FF00B257';
wwv_flow_imp.g_varchar2_table(200) := 'F99145FF00051CFDBF117737C6AF1A1FFB8A37FF0013449FF052AFDBF5570BF1A3C67C7FD451BFF89A39A3D107FA998E5FF317FF00A51FA5DFF0735FC1AF855F03FF006DAF0EF84BE1078634DF0A6993F832DAE5EDB4BB55B58A494DCDCA990AA000B614';
wwv_flow_imp.g_varchar2_table(201) := '2E7D140ED5FE807F03C13F083C27B3FE80B61FFA212BFC87BE397C74F8C3F1EB58FF0084CBE35789F53F166A96B686D62BBD52737132409B9846AC40C282C4E3D4D7FAE97ECC9AD69FAE7C09F056AF612A4D6F77A0E9D2C5229CAB235BA10411DB1574CE';
wwv_flow_imp.g_varchar2_table(202) := '3E2EA12A183C2519CB99C6EAFF0071E0FF00F0520567FD80FE36A30FF9917C41FF00A432D7F23DFF0006BE7ECDBF017E3EEADF18DBE36F82B48F197F63D87874D926A966977E419DAEC3F97BC1DBB822E71D768F4AFEBBFF00E0A67A9E93A3FEC0BF1A6F';
wwv_flow_imp.g_varchar2_table(203) := 'F529521B71E08D7222CC401BA5B492341F8BB003DCD7F9697C1DFDA53E3FFECDC2F67F80BE34D67C1F26AB1C097A749B9FB39B81067CB0FC1C84DEDB7D32689345F0BE0AA62F2CC551A72E56DC6CFD3D0FF4DCF8A9FF000486FF00826AFC54F0FB786BC4';
wwv_flow_imp.g_varchar2_table(204) := 'DF073C3F6AAFF32C9A6DBFF67CE87A655E1DA7FA57F281FF000548FF008376FC6DFB34785B53F8F7FB1EDEDE78B7C21A6AB5C6A3A1DD0DFAA585BA8CB4B13AFF00C7C4483EF0C6F51CF4AF813F656FF82FEFFC146BF668F185B6A3E25F184FF11FC3BE6A';
wwv_flow_imp.g_varchar2_table(205) := '9BCD1FC48565F363E3222B950AF0BE3EE9E467A8C57FA0C7EC59FB627C22FDBDBF674D1BF688F831239D37550F05CD9DC81F68B1BC8BE59ADA75E9B90F1FDD65C11C1A125D8C6AD5CDB249A93ABCF4FE6D7A6BB7C8FF00259322F1B4F6A70C7506BF6DFF';
wwv_flow_imp.g_varchar2_table(206) := '00E0BDFF00B06E8FFB157EDB13EAFF000F6CD6CBC19F11A07D734CB788622B4B8DFB6EED97B05593E741D9180AFC4921578AC9E87EA181C5431387857A7F0C969FE5F21D80781C52A12A714DCF39A00279A93B0B62A40303774AA9B881B57A51B89C503B';
wwv_flow_imp.g_varchar2_table(207) := '96D5F153873C76154132391576305FDE8B01751B231DEADC639058D52180303AD5D8065B71A96522C6A0DE4E972B7A8DBF9D7270E00C8ADDF10CC23B28EDFF00BED9FC0573492109D69C76224F5387F8C166BA8FC36D5219067CA8C4CBEC6339AFCE0618';
wwv_flow_imp.g_varchar2_table(208) := '623D2BF51F5FB74BFF000FDED9BF3E6DBC8B8EDCA9AFCB9618383C62B6A5B1F92F88346D8AA553BC6DF73FF82368A28AD4F800A28A2800A28A2800A28A2803D87E06EB1FD99E3D82D5BEEDF235B9E7032795FD457DCC00DA0D7E64E917F2697AADB6A517';
wwv_flow_imp.g_varchar2_table(209) := 'DEB795241FF0120FF4AFD308A78EE2259A320AB80CA474C37231594CFD3F81315CD42AE1DFD969AF9FFC31273415DDF785372A3B534E3AD41F7649809D28740EBB587CA783F43C1FD29A07152E3E42A681B573F35FC57A5FF62F892FB4AC60413328FA67';
wwv_flow_imp.g_varchar2_table(210) := '8FD2B9FAF6CF8F9A70B3F1EBDE274BC86397A77C60FF002AF13ADD6C7E039961FD862AAD1ECDA0A28A299C414514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001';
wwv_flow_imp.g_varchar2_table(211) := '451450014514500145145001451450014514500145145007FFD4FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(212) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AF66F813A7C77BE3E86490644113C83D8F007F3AF19AFACFF00666D29F66A9ABC880A1F2E146F4232C7F422A65A23DCE1BC3FB6CCA843CEFF0076BFA1F5CA';
wwv_flow_imp.g_varchar2_table(213) := '60A051D3155E4E1A83294E07A5567720726B9CFDE8EE3439CC9A61898FFAA6231F5AA17A064B0AA3E1E9F124D6FF00DE507F2AB97790483499A476321DC839AA8D21CF1534870DCD53C8EB4EC26C937607D298F211D3BD349201C542EF81CD2B124BB88A';
wwv_flow_imp.g_varchar2_table(214) := '733015595AA40714EC4A2450053547514D1F7B8E28248E94211FD347FC1AC1E01D03C4DFF0500F13F8A355B712DD787BC17713D93F4F2DEEAE63B7908FAC648AFE8CBFE0E33F8AFE24F849FF0004BDF175AF84E56B793C537FA7E833C887045ADD4A3CE0';
wwv_flow_imp.g_varchar2_table(215) := '31FDE51B6BF9EDFF008352353F23F6E2F88719FF00A117FF006FE2AFE817FE0E32F867F113E317FC13AA7F08FC2DF0FEA3E24D54F89349996CF4BB67BA9FCB8E4CB36C419DAA3A9ED5B43489F97E72E2F88E8A97C3781FE6F2B7224CEEEB559D371F96BE';
wwv_flow_imp.g_varchar2_table(216) := 'A9BAFD847F6DAB7196F83FE351FF00704B9FFE26A2B3FD897F6D2FBB27C21F1A7FE092E7FF0089AC9B47E94B1145E929AFBD1F3658C8F03ACAA4A1520865E0823A11E8476AFEA5FF0065BFF83A3BE327C22F86763F0FBF687F02C5E3FBCD2ADE3B5B7D62';
wwv_flow_imp.g_varchar2_table(217) := 'D6F0595D4D1C4A157ED0AC3633E072EA7E6EE2BF02A5FD887F6CE11FCBF083C69FF824B9FF00E26B94B8FD897F6D112FFC921F1AFF00E08EE7FF0089A51958E0CCF0D80C5D38D3C472C92DB5DBEE3EEBFF00829AFF00C15E7E3E7FC14D27D2FC3DE2CB0B';
wwv_flow_imp.g_varchar2_table(218) := '6F0B782B43B86BAB1D12C9CC9BA72BB44D7121C798EAA485006D5C9C57E479F93E45E2BEA1D3BF626FDB48A73F087C6807FD80EE7FF89A82F3F629FDB2236C1F849E3307FEC0973FFC4D1CC6D878E0E8518D2C3B8C62BA268F98B7123152271F2F6AFA3E';
wwv_flow_imp.g_varchar2_table(219) := '1FD8B3F6CACFFC923F199FFB825CFF00F1352CBFB1A7ED850AFCFF00097C643FEE0973FF00C4D0E48DE35E97F3AFBD1F3717DA3154A4DC7815F42CBFB1F7ED87D17E13F8CB8FFA825CFF00F13572CBF630FDB1A63FF2497C65FF00824B9FFE268D09FAC5';
wwv_flow_imp.g_varchar2_table(220) := '26EDCEBEF47CDA96EB20F9857F453FF04E9FF8386BE357EC41F0874EFD9FFE27785A2F883E16D093C9D224FB4FD9750B283B43BC82B244BFC00E0A8E3A0AFC8A4FD893F6C8D995F847E33E3FEA0973FF00C4D731AA7EC63FB6446D86F849E331FF00704B';
wwv_flow_imp.g_varchar2_table(221) := '9FFE269C6671E6186C162297B3ACE325EABF43F573FE0A53FF0005EAF8E1FF000502F87D3FC0AF0EE830F81BC09773C73DE5A4539B8BCBEF24EE449E418511AB00DB178240CF4AFC1DB8CC8DB857B7C5FB1B7ED8E8D91F097C67FF00824B9FFE26B66DBF';
wwv_flow_imp.g_varchar2_table(222) := '63CFDB0C8DADF097C67FF824B9FF00E2686FCC3011C1E1A97B0A1CB18FA9F31DC4448E074AFEC5FF00E0D1EF89FE2587C67F18FE09DC4CEDA4358E9BAF430FF025D8692DE461E85E35407FDDAFE65FFE18A7F6C7946F5F845E3423FEC0973FFC4D7F50DF';
wwv_flow_imp.g_varchar2_table(223) := 'F06B9FC08F8E1F08FF00685F8AFA97C58F04EB9E16B6BAF0DD8C36F2EAD612D9A4922DC484AA1900048041C0ED55092BA3C8E27F632CB6B5A69BB2EABBA3EA0FF83ACBC1DA66A9FB22FC3BF88B3A8FB6E91E2D6B285B1D23BEB7F9C7FE4215FC1F9CD7F7';
wwv_flow_imp.g_varchar2_table(224) := 'D1FF000752DC087F602F09427827C7365FFA225AFE0637E69CF72F82E57CAA2BB36318E1BE5A553D8546F8C9C7150EE653C1A83EB13345760E2863C64567890A702A54978C503B97971C01D2AEC671F3567C670B538391C76A48699A61B278AD4B3F99C6';
wwv_flow_imp.g_varchar2_table(225) := '6B1226F9856D5A82B838A991A45989E2893FD2E3817F813F9D60C79CE0D4BABDC1B8D4A693B038FCAA8AB11D2A96C6327A9A0A41F91FA1E2BF327C5364DA7788EFAC9C60C73C8B8F6DC71FA57E962B678AF81BE335A35A7C45D47E508B232C8A07A151FE';
wwv_flow_imp.g_varchar2_table(226) := '1574B768FCF7C40A37C3D1ABD9DBEF5FF00F2DA28A2B73F2B0A28A2800A28A2800A28A2801470735F7F7C29D49B56F02E9F33F0628FC9FFBF476D7C015F61FECF17C27F0DDD69E5B2F04F90BFEC328FEB513D8FAEE0AAFC9987274926BF5FD0FA01B03B5';
wwv_flow_imp.g_varchar2_table(227) := '1861524832BEC2A36E063A5647EB646AC7B54A09DB50AFDDA7A10465A82CF97FF68EB3DDFD95A92AF41242C7F1C8FD2BE5EAFB4BF680B2F3FC1315D22E45BDC2927D038C7F4AF8B6B586C7E35C5F47D9E6737DD27F87FC00A28A2ACF980A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(228) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(229) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AFBB3F678B06B1F00FDAC9E2E';
wwv_flow_imp.g_varchar2_table(230) := 'EE247C7A6CC27F4AF8517A815FA1DF09EDA2B0F87FA6470F1BE212303EAFC9A89EC7DA702D2E6CC1CFF962FF00447A64D2753D2A896E726A56914D5762A4FA56291FB0366BE89284D4E239E09DBF9D7537E8B93FCAB8012344CB227F0907F2AF48BB2B2A';
wwv_flow_imp.g_varchar2_table(231) := '0957A100FE752D9A53D558E466E2AA3F6AD0BA45C902B29CAAF5AA131CF20E9554B7A76A94F4C8AAEFD38E2990337906A42E57155F9ED4E5F4F4A44EA59DE78A63138A8C9CE29A5C91ED401FD417FC1A916CF73FB74FC4203FE844FF00DBF8ABFBDDF14F';
wwv_flow_imp.g_varchar2_table(232) := '89FC31E04D1FFB6FC59AADAE8F6619633717932DBC7B9BEEAEE62064F615FC1C7FC1A70CBFF0DCBF113DBC0BFF00B7F157EECFFC1CDF702DFF00E099733360E7C53A47E9256B07EE9F93710E116273D8E19BB2972AF4D0FD929FF69CFD9FA007ED1F117C';
wwv_flow_imp.g_varchar2_table(233) := '3A98FF00A8AC23FF0067AC87FDADBF6688B86F897E1C1FF7168BFF008BAFF22496F4339F957F2159F2ADB4872624FF00BE451CE7B0F80A82FF0097EFFF000147FAF4AFED79FB32BF0BF133C37FF83687FF008BAB03F6AEFD9B99770F893E1CC7B6AD0FFF';
wwv_flow_imp.g_varchar2_table(234) := '00175FE40E905AA9C9893FEF91FE153B1B750008D3E9B451CE2FF50E8FFCFF007F723FD7ACFED6DFB3421DA7E25786C7D75687FF008BA993F6AEFD9BA51FBBF893E1C3F4D5A1FF00E2EBFC81BF704FCD127FDF2283E46702341FF0114738BFD43A3FF3FD';
wwv_flow_imp.g_varchar2_table(235) := 'FDC8FF005FAFF86ABFD9C17AFC48F0E8FF00B8B43FFC5D31BF6B0FD9B13EF7C49F0E0FFB8B43FF00C5D7F90291083C22FF00DF229CA613C08D7FEF9147387FA8747FE7FBFB91FEBE9FF0D65FB341381F12FC3BFF008368BFF8BAB71FED4FFB39BAE63F89';
wwv_flow_imp.g_varchar2_table(236) := '1E1D23FEC2D0FF00F175FE4128B6E39D8BFF007C8AB2B25BFF00717FEF91473F90D70150FF009FEFEE47FAF53FED5BFB38C63E7F891E1D1FF71587FF008BAAFF00F0D69FB34375F899E1B18FFA8B43FF00C5D7F90DBC76EDC18D3FEF91FE152C096D1FFC';
wwv_flow_imp.g_varchar2_table(237) := 'B24E3FD91FE147B41FFA8347FE7FBFB91FEBB327ED75FB304232FF0013FC363FEE2F17FF0017447FB5EFECB920F93E27786CFF00DC5E2FFE2EBFC8A6E05AB8FF00551FFDF23FC2AA47059F4F2A3FFBE07F850AA03E02A2BFE5FBFB91FEBE307ED63FB354';
wwv_flow_imp.g_varchar2_table(238) := 'DF2C3F12BC3673FF0051687FF8BAEF7C13F17FE177C48BAB8D33C03E29D2F5FB8B68C492C56178972D1A1E031542703B66BFC764ADB20F962418F451FE15FD5FFF00C1A69207FDA57E2E10A148F0D69FD063FE5E25A719F43CDCDB83E960F0B3C446B36E';
wwv_flow_imp.g_varchar2_table(239) := '3D2C7E8AFF00C1D6A4AFEC21E0D5EC7C7367FA5BCB5FC12C6C7657F7CFFF00075743E67EC0DE127FEEF8EAC7FF0049E6AFE0500C0E3A544CFA6E0BFF00916C7D58E320CF350F5E6948E05301C73508FAF254EF9A940F4A606A915B078E29816938153296';
wwv_flow_imp.g_varchar2_table(240) := '2462A92B375E82A50C5B8ED4AC5A3560E7DAB72371146CCDC055CFE55876E39C55AD4A5FB3E972B7761B7F3A9922D35638B67DCDBC9E4F340248E2AB0EB5347E82A8E6B96A35E99AF8E7F68AB1787C6305F630B3DB201F54241FE62BEC84C6DE7AD7CC3F';
wwv_flow_imp.g_varchar2_table(241) := 'B485B4B2C3A55FFF000A79B17E7861FCAAA1F11F2BC67479B2B93FE569FE9FA9F2A514515B9F8C051451400514514005145140057D1BFB395FAC3AF5FE9C7ACB02B8FF008037F81AF9CABD93E04DC2C1F1022898E3CE8654FC9770FE55325A1EC70FD5F6';
wwv_flow_imp.g_varchar2_table(242) := '798D097F792FBF43EE4908C60D42D9F4E94E6E82A2938E45628FDC9AD46014AA32D485727E94F4C2D00707F1574DFED2F87FA8C39C6C412FFDFB35F9F95FA49E2B80DDF85F51B55EAF6D20FD3FFAD5F9B95AD3D8FCBB8EE9A58AA53EF1FC9894514559F0';
wwv_flow_imp.g_varchar2_table(243) := 'C14514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007FFD6FF003FFA28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(244) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28024863696458A';
wwv_flow_imp.g_varchar2_table(245) := '31966E00F73D2BF4B749863B2D3A0B5857688A3550076C0C57E7C781EC65D47C5DA759C2BB8B5C4671ECA413FA0AFD175523A56733F47E00A3FC7ABE8BFAFC0702CC734FDF8EB51F43B45479C7CCD599FA426487835DF585C09F4988F751B4FE15E76586';
wwv_flow_imp.g_varchar2_table(246) := '735D6F87670F67341FDD6C8FA1A5634A4ED2B0B7670702B31C0038ABF77C726B21CE1A845C912103155DBE538A76F3EB50BB8A08B95D8F3CD3E36C0A8CA7CD834E1C7DEE28250F62075A858FCB8ED528CFE550B004649A047F531FF069BFCDFB727C4761';
wwv_flow_imp.g_varchar2_table(247) := 'DBC0A3FF004BE2AFDC7FF83A165F2FFE099E8BFDEF166923FF001E35F86BFF00069B71FB71FC4751FF004228FF00D2F8ABF73BFE0E828D5BFE099C09FE1F156927FF001F35AAF84FCD332FF929697AC7F23FCE7DDB0DC5391B753D82F41D0545BB61ACCF';
wwv_flow_imp.g_varchar2_table(248) := 'D23A8F240151799D8D46D201DEA02D938A01929703A5287C9AAC570714E4C0381408B00E69509A8F3E940639C5034C9FA8CB54665D9D69DBB81CD7D47FB1CFEC6FF1B7F6EEF8E9A67C03F813A71BBD4AF5B7DCDCB822D6C2D5787B8B871F76341F8B1C2A';
wwv_flow_imp.g_varchar2_table(249) := '8C9A118D6A91A707393B24787781FC13E3CF8897B3E9FF000FF42D435E9ED2233CF169D6D25CB4510EAEE23076A8F53594E8524313294653B5948C15238208EC47A57FAB17FC13F7FE09CFF047FE09C9F01EDBE15FC26845C6A53A2C9ACEB72A0177A9DD';
wwv_flow_imp.g_varchar2_table(250) := 'E3E66723958C1E23881DA8BEF927F87BFF008391F40F805E0BFF00828AC56BF0512C6DB52BCF0F5B5CF8A6DF4F0AB1C7AAB4D281BD53E5595EDC44CE001D413C9AB942C8F9ECA389E9E33172C3421EEA5A3F4F2E9E47E0BC836FDDAA8EEC29C6E3CD1556';
wwv_flow_imp.g_varchar2_table(251) := '56C7359EC7D4BB3D895663D4D7F595FF000696E5BF698F8BA7FEA58B0FD2E24AFE4B11813CD7F5ADFF000694EDFF008697F8B9EFE18B1FFD2892AE3B9F3DC4DFF22CADE8BF347E9B7FC1D4801FF827EF8589FF00A1EAC3FF00444D5FC03B10A2BFBF5FF8';
wwv_flow_imp.g_varchar2_table(252) := '3A95B6FF00C13F3C2BFF0063CD87FE93CD5FC029E99A27B9CBC16FFE1317F89FE834B60F34D385073431E3DAA22C3A1AC8FAE8B24C9A910E4673502B6796A99179AB196941C66AC22F71D2ABC6722ACA9A452352DC74A83C4126DB58EDD7F88E7F2AB36D';
wwv_flow_imp.g_varchar2_table(253) := 'EFD2B1BC42EAD7891AF48D3F9D013959185C2FD6A453C545B97140619A0C2E5C078F96BC3BE3EDA3DCF8362993A5B5CAB1FA302BFD457B72F5E6BCEBE305A4977F0F75058BAC61253F48D81A71D1A3C8CFE9FB4CBABC7FBAFF000D7F43E05A2948C1C525';
wwv_flow_imp.g_varchar2_table(254) := '741F84051451400514514005145140057A17C2AB9169F1034C948EB2ECFF00BEC115E7B5D2F8364F2BC57A6C98076DD4271FF02149EC74E0A7C95E9CFB35F99FA340E50114D6E9C54982ABB054780A2B03FA058878F634211D69A578E6914761F9501D06';
wwv_flow_imp.g_varchar2_table(255) := '5D4692DACB1B1E191C7FE3A6BF33A64D92B27A122BF4E4AE633DBFCE2BF3575A8C43ABDD443F86571FAD694CFCEB8F61FC097AFE865D14515A1F9D0514514005145140051451400514514005145140051451400514514005145140051451400514514005';
wwv_flow_imp.g_varchar2_table(256) := '1451400514514005145140051451400514514005145140051451400514514005145140051451401FFFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(257) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803D6FE09E9EF7BE3DB7957A5B23CA7F01B7FF006615F760202E3F2AF923F674D35E5D5B52D557A4102464FF00D756F4';
wwv_flow_imp.g_varchar2_table(258) := 'FF008057D5DE61158CCFD7781E8F265EE7FCD27F8591231C7155A49314C79CE4E2ABBC9B8D49F5ED8F2DCD6FF86E7D9A818BB48A47E55CC83C6DAB9A75D2DB5FC329FE161F91E281465668ED2F546EE6B1250558D7457A0678AE76607BD49D6CA8EE41C5';
wwv_flow_imp.g_varchar2_table(259) := '35B18E698C41E0D27278F4AA330E40E6941FD2999206DED516FC7E1488B9313934DE3EED43E601F535134B4215CFEA93FE0D3651FF000DBDF124FA78147FE97C55FB91FF00074336DFF826601D33E2AD27FF004235F865FF00069737FC6717C4953DFC08';
wwv_flow_imp.g_varchar2_table(260) := '3FF4E10D7EE2FF00C1D23F27FC133A2C7FD0D9A4FF00E846B68FC27E67997FC9494BD627F9D53B85F956AB3C98A87CDEF513BF18AC8FD26E0CFF00360D4D164F159E0F735ED7FB36FC289FF680FDA27C03F016DAF069EFE36F1169BA10B9237083EDF3A4';
wwv_flow_imp.g_varchar2_table(261) := '3E6638CED0D9C506539A8A7296C8F2868FB7A546AA0722BFD29BC57FF06EA7FC137B5DFD9D27F825E1EF0AB699AC2DB916DE2E133C9AC25D01F2CD21DC2375CFDE8B604DBC0C75AFE047F6D8FD893E39FEC13F1C751F817F1CB4FF00B35DDBFEFACAF63C';
wwv_flow_imp.g_varchar2_table(262) := '9B5D46CC9C25C5BBF746EE3AA37CAD822A9C6C79196F106171CE50A3A35D1E975DD1F28819E314AB093C8AA30DE0DDB6BE85FD9CFF0067CF8B5FB55FC5FD17E057C0DD224D6BC45AECC228208F848D07DF9657E91C51AFCCEED80A054D8F6B9E0A2E7276';
wwv_flow_imp.g_varchar2_table(263) := '48D9FD93FF0064EF8CBFB68FC6FD1FE017C0CD38DF6B3AABE5E420882CEDD71E65C4EC3EE4518EA7B9C01C902BFD38BFE09B5FF04E1F823FF04D8F82917C37F86D18BDD72FD525D775E9500B9D46E9477FEE429D228C70A3DC935CDFFC130FFE0983F07F';
wwv_flow_imp.g_varchar2_table(264) := 'FE09ABF04D7C21E1458F56F196AC91C9E24D7D9312DDCE07FAB8B3CA5B44788D3BFDE6E4F1F17FFC16B3FE0B43E12FF827AF82E5F839F07A6B7D5FE306B96D9B6B738922D1A094605DDC8FEFF78213F78FCC7E41CED18D91F97E6F9AD7CDF10B0582FE1F';
wwv_flow_imp.g_varchar2_table(265) := 'E7E6FB25D0E63FE0B8BFF05A6D1BF61CF0ADCFECF5FB3EDDC17FF17357B7C4CEA44916816F32F13483A1B961CC311FBA3E7618DA1BFCE8BC47AE6BDE2AF105EF8A7C517936A3A96A1335C5D5D5C399259A590E59DD8F2493D4D6EF8AFC6FE2BF883E27D4';
wwv_flow_imp.g_varchar2_table(266) := '7C6FE39D427D5758D5AE24BBBCBCBA7324D3CF29CBBBB1E4926B9467E6B36CFB9CA727A180A0A9D3F8BABEFF00F03B21F1390A29CF2678AA6198600A9A26078A93D64EC5D8C71CD7F5A3FF000696B63F69EF8B083F8BC2F667F2B87AFE4BD1B8E6BFAC7F';
wwv_flow_imp.g_varchar2_table(267) := 'F834B1BFE3293E2BE074F0B5A7FE943D54773C4E24FF00916565E5FAA3F4CBFE0EB098C7FB02F84231FC5E39B2FD2DE5AFE0477E1457F7D1FF00075A0FF8C08F0737A78E6CFF00F49E5AFE027CC0B8C9A73DCE3E0E76CB57AB2E9606AABB67F0A5DC87A5';
wwv_flow_imp.g_varchar2_table(268) := '44CE17A541F55CC4BBF1CD5847E722B3430738157A3C6DC0A0A89751B180BD2AE4647415455BB0AB51641C8ED48DE26E5B6322B8FD42E84FA84ACBD3381F857549288E232FF756BCEC4A198BBF7E69995676B22F165C71C53D735543061F4A955F9C5065';
wwv_flow_imp.g_varchar2_table(269) := '72F479C7B56278C6CDB50F096A560832D2DB48A3EBB78ADD84E463B548EACDF229C6E0547E3C52EC6788A5ED28CE9F74D7E07E6037DEA6D5ED4ACE5D3EFE6B09F8781DA36FAA1DBFD2A8D749FCF4D6A145145020A28A2800A28A2800AD2D1E5306A96F32';
wwv_flow_imp.g_varchar2_table(270) := 'F0524423F06159B566CF8B9423B114150D1A3F4C6198ECA71E4E6AB5A61A25603018038F4E2AE05207B5739FD0B07EEA7E430FBF4A46E3A5485D318A8BA0E281922372AA78F997F9D7E6FF008A53CBF125FA641C5C48323FDEAFD1CFBA063D457E7378B0';
wwv_flow_imp.g_varchar2_table(271) := '63C4B7E3FE9E24FE7574CF81E3D5FBBA1EAFF439EA28A2B53F350A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(272) := 'A2800A28A2803FFFD0FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(273) := '0A28A2800A28A2800A28A2800A28A2800A28A2803EC7FD9D74F8E1F0A5F6A6DC19EE845F511A03FA6FAF6FB8C038AF30F83E62D3FE1CD8463EF4CD34CDFF00027DA3F44AF41925676CF6AC24B53F70E1CA6A9E57423E57FBDDC46619A8F201A45273CD31';
wwv_flow_imp.g_varchar2_table(274) := 'C8039A47B03DA46ED4CDE3AD55326DA723719A08E63D5CC867B68E75C61941AC2B83D8549A4DC0934844CE7CBCAFE5D2AA5CBB6781C5076A95D26527C9E053490053247DB555A4C1E6822E4D249E9C5566727818A82490E6A3DE3763FF00D5419391615F';
wwv_flow_imp.g_varchar2_table(275) := '9C53B853557CC03001C629AD260673413CC7F555FF00069831FF0086E5F88CBD3FE284FF00DBF8ABF723FE0E963FF1AC9889EBFF00096E93FF00A11AFC2AFF00834B27C7EDC3F121DBF87C0A07FE4FC35FB9DFF0749665FF008266C0077F16E95FFA11AD';
wwv_flow_imp.g_varchar2_table(276) := '23B1F9BE63AF11527E713FCE74B01D3B557665DD93D2A77F91B03B555908C1ACCFD1B6103166F615ABA3EAFAB787758B4F10E81752D8DFD84D1DC5B5C5BB98E5866888647465C15652010474AC80C55703A523BFCD9E940BA1FE8A3FF043BFF82E1E89FB';
wwv_flow_imp.g_varchar2_table(277) := '6869365FB35FED2B7B0E9DF162C61D96974D88E1F10C512F2C8380976A06648C70E3E64EEA3F57BFE0A2DFF04F1F819FF051BF80B73F09BE28C22D351B60F3E87ADC280DE695784603A1E3746DC0962276BAFA10A47F92CE8BE29F11F8435DB2F13F852F';
wwv_flow_imp.g_varchar2_table(278) := 'A7D3B52D3A68EE6D2EAD9CC52C13444323A3AE0AB2900823A57FA1A7FC10CBFE0B91A47EDBFA3D9FECD5FB4C5D41A7FC5BB08B6DADD1C450788218979741C05BA5033244387FBC9DD46B1775667E719EE493C255FAF6034B6AD2E9E6BCBCBA7A6DFC527C';
wwv_flow_imp.g_varchar2_table(279) := '62FF00826D7ED87F063F6C48BF620D6BC29737BE39D46E561D263B452F6FA95BC8484BAB793001B720166738F2B043ED2A457FA21FFC1207FE0953F0DFFE09A7F05C5B4DE46B1F11FC430C6DE23D6F6F27B8B5B62795B78CF4E86461B9BB05FD68BAF057';
wwv_flow_imp.g_varchar2_table(280) := '83757F11D9F8EAEB4FB49756D3E096DADAF5E146B98629F6F991C7211B955F6AEE00807033D2BF1BBFE0B15FF0574F877FF04C8F862345D0041ADFC52F1040C743D199B2B021F97ED974072B021FBABC19586D5E03156958F3B159CE2F3550C2528DAFBD';
wwv_flow_imp.g_varchar2_table(281) := 'BAFF00924637FC167FFE0B15E0BFF826F7C391F0E7E1A3DBEB3F17FC456C5F4BB17C3C5A5DB3E545EDD2FA647EE623FEB187F754D7F9B07C45F1D78D7E2BF8E355F897F12754B8D6F5FD6EE5EEEFAFAEDFCC9A79A4E59989FD07403800000549F157E337';
wwv_flow_imp.g_varchar2_table(282) := 'C4BF8F5F13359F8C1F183579F5EF127882E1AEAFAF6E4E5E491BDBA2AA8C2A2280AAA0000015C3F9B9009EF59C9BB9F7D9264F470143963ACDEEFF00AE88674E951B3F3E94E39EDDAAB338DD9A93D9428258D4D1B05E954B791F76A44639CD0335D64CFC';
wwv_flow_imp.g_varchar2_table(283) := 'C3815FD677FC1A5054FED43F16980FF995ACFF00F4A1EBF92A888E95FD6DFF00C1A4F85FDA5BE2DB63FE659B11FF00930F551DD1E2712FFC8B2B7A2FCD1FA4DFF075A1FF008C05F07FFD8F367FFA4F2D7F9FFB30DB815FDFBFFC1D7ADB3F607F070E9FF1';
wwv_flow_imp.g_varchar2_table(284) := '5C59FF00E93CB5FC00860792714E7B9C5C20FF00E1352F3659DC3151B720547BB9E2957D3A541F54891720EE157138C638AA6B956C0E9DAA757D9C1A0D22CD2423EEF7AB501ED54633C8357A104B0F6A0D506AB39834B908E338518F7AE2524E2BA9F123';
wwv_flow_imp.g_varchar2_table(285) := '848228BFBCD9FCAB8F0707038A673E225EF17D1F3D2AC2E475AA20FA55D539183C629128D085FD2B423F9C8C76FE95805B6E0835A16B7046050D685C65D19F05FC54D325D23E216AD6737DEFB4BC9F84BF38FD1ABCFABDEBF68DB09ADFE23C97F2F4BEB6';
wwv_flow_imp.g_varchar2_table(286) := 'B79D4FA8D9E5FF0038EBC16B78EC8FC0F32A5ECB15569F6935F88514514CE20A28A2800A28A2800AB564337483DC555AB563C5DC7F5140E3B9FA49A57CD611E7A85033F8568E703159DA48C58C78FEE8FE55A18E6B9CFE82A3FC287A2232691739E68208';
wwv_flow_imp.g_varchar2_table(287) := 'EB4E41CF341A0EDB9C03EA2BF3AFC6C53FE12ED4BCBFBBF68931F9D7E89CC59132057E6DF8825F3F5CBC9718CCCFFCEAE99F01C792F7282F5FD0C7A28A2B53F370A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28';
wwv_flow_imp.g_varchar2_table(288) := '00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(289) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2BAEF03780BC6BF133C5167E09F879A4DDEB9AC5FB88ADACAC216B8B895CF4091A02C7F015FD247EC89FF06B67EDBFF1C2DEDBC47FB436ADA4';
wwv_flow_imp.g_varchar2_table(290) := 'FC23D1EE104822D41BEDBAA6D20119B485804FA492291E9513A9082F79D8D29D19CF4823F98AC7A53B637A57FA417C07FF0083577FE097FF000DE182EBE34F89FC41E3FBB08BE6C72DD0D3AD7781CEC5B651205CF6321AFD32F86BFF000477FF0082347C';
wwv_flow_imp.g_varchar2_table(291) := '208043E1EF84BE1BBB2001E66AB1CBA939C7BDC33FF2AE5963A923AE397557D0FF0024C1193E83F1A3CA6F6FCC57FB32F84FF652FF008272F821367843E19F8274E1C7FA9D12D97A7FDB2AF408FE11FEC5109DC3C1DE121E9FF128B6FF00E3352B1F4CBF';
wwv_flow_imp.g_varchar2_table(292) := 'ECD9FF0048FF0015C109F55FCC5384583C91C7B8AFF6B9B5F06FEC9D649E5E9FE1DF0CC2BE8BA75BA0FF00D142B76C3E19FC03D5A50749F0EF87A471C8F2ACAD89FD1293CC208A8E592EFF0081FE441A6E9777A268DA7692E8C0DA58DBABFCB8019903B0';
wwv_flow_imp.g_varchar2_table(293) := 'FC0B115AF677569712797E7465C7F08719FCB35FEC59A4F83FC2F6D079074CB3080636FD9E3C6076C6DAE13E24FECFDFB367C53D15FC3FF143C03E1DF10D9B7261D434CB799323A1E529FD69347DC60F89A3878428FB1BA8A4B7ECADD8FF002229A310FD';
wwv_flow_imp.g_varchar2_table(294) := 'EE2B22699777CB5FE849FB5DFF00C1BA7FB077C78B0BBD4BE06C175F0ABC42E8C616D298CFA5990F4F36CE5246DFFAE4F1E074AFE327F6E4FF00826A7ED43FF04FAF1BA7873E3969226D1EF9D974CD7EC374BA65F05FE1572018E503AC3200E3B64734E9';
wwv_flow_imp.g_varchar2_table(295) := '5784F447D361739A18A6A34F47D99F05EEC9CFE94E1263F0A8A7FDCB6DE9506F046456C77BD343B4F0EDC6F59AD9BB6187F2AD2B8C5725A04FB3520878DEA56BA998AF2283A68CBDD3326EBED555B9E7B0A9E4D8A6AA48C4F1D2828A92BF3E94D8F1DE96';
wwv_flow_imp.g_varchar2_table(296) := '4031CD47BFF84628306293E94DDD85E2A2727B509CE077A08B9FD577FC1A4968F71FB6BFC4F61FC3E074FF00D38435FBABFF000747AE3FE09A16DEDE2CD247EAD5FCF07FC1ACFF0015AC3E1E7FC1476F3C0978517FE138F0ADEE9F11638FDED9BA5D051E';
wwv_flow_imp.g_varchar2_table(297) := 'E4290057F58DFF0005DDFD9A7C5BFB56FF00C134FC75E17F005AB5FEB9E1E6B6F11E9F6F1026498E98FE64B1A01D59A20C147AD6915EE9F9DE6DFB8CFA8CEA68BDDFF23FCBC2E36E78ACD7618C5536BF12C9953943CA9F51DA9E2404605458FD0E551363';
wwv_flow_imp.g_varchar2_table(298) := 'CB12B8A42E318A0AB6DE29888334822EC34465BAD6E786B5ED73C1BAF59F8A7C2D79369BA969D325CDADD5B398A6866888647475C15652010474ACD446E87A5122601ED4D0E5056B9FD73FC1CFF83B23E33F83BE012F833E25FC3CB7F13FC41B2B236D6D';
wwv_flow_imp.g_varchar2_table(299) := 'AF8BB16F677132AED49EEAD826E2DDDC46CA1CF4DB9E3F97EF8F1F1B7E287ED29F14F5AF8DBF1AB589F5DF12F882E0DC5EDE4E7927A2AA28E12341858D14054500015E1EA555AB4E1C328239A6DB3CEC065B85C34A72A34D272FEB4ECBC91576F96411DA';
wwv_flow_imp.g_varchar2_table(300) := 'A647FEFD3DD71DAA9FCC948F43E12F96C8E2AB1233B699E680290FCC72BD2915CC9EC28EB814F018714E48BD6A095BCB18A07B6E5B1373C57F5B7FF068FDC093F69FF8B7167FE656B238FA5C3D7F20771787A257F723FF00068B7ECE1E24D1BC1DF13FF6';
wwv_flow_imp.g_varchar2_table(301) := 'B2F105B3C361E2292DBC39A43B8C0992C4B4970E9EAA247099F5522AE2B53E77897111597D58BECBF347D27FF075EC25FF00605F06C9D878E6CC7FE4BCB5FE7FDF7570B5FDDEFF00C1DA9F12B4AD1BF66BF85DF0659D1AF75DF135CEAA1030DC90E9D005';
wwv_flow_imp.g_varchar2_table(302) := 'DC57AE19A5C03D322BF83CB86DA06294F7278460D657193EEC919BA6280F9C7B55556CF5A917701F2D49F4A997437F0D4CBF33735510FF000D4C1F0699A234A3638E3B56ADB35614528071D2B4A371C0A46CA464F892E8BDE2443A227F3AE6CB64E734DD';
wwv_flow_imp.g_varchar2_table(303) := '4EE7CDD42565E9BB03F0A8124CD070CE57932F23F3576371EB598BBB1835E87F087E147C55F8F5F11F4DF845F05741BBF12788F5793CBB5B0B28F7C8DEAC7A0445EACEC42A8E49140A53E4577B1CFF00945C702A19DD6D5C0959633D83102BFB71FD80FF';
wwv_flow_imp.g_varchar2_table(304) := '00E0D8FF00859A068D6BE34FDBF75B97C41AB4A8AFFF0008E68770D6D636E4FF000CD749896761D0F97E5A7BB0AFE923E107EC45FB17FC00B35B3F827F0B7C31E1DDAA019AD74E87CF6C742D2BAB3B1F726B2F6D1E87818DE29C2D27C94A2E4FEE5FD7C8';
wwv_flow_imp.g_varchar2_table(305) := 'FF001C4FDA3AC25B99F42D700E27B4783DB30487A7E120AF9A45A4BE95FEE41E22F879E06D7248DB58D1B4FBBF286D4135AC4E147A0CAF15C26A3E0DFD9FB4D5369AE689E1F8B1FC12D9DB647E1B2A163A2B468FCF31D43EB55E7888E9CCEF63FC459A02';
wwv_flow_imp.g_varchar2_table(306) := 'BE83F114D117B8FCEBFDABAFFE1CFEC6BAB2917DE16F0B4FFEF6976CDFFB4AB89D4BF67FFD83B50458EF3C07E0F9154E403A35B7F48A9FF6853397FB325FD23FC61DA2207149E53F718AFF0062FF0012FEC4DFF04CDF1AAECF127C2AF055E0031F368D00';
wwv_flow_imp.g_varchar2_table(307) := 'FE518AF9A3C67FF0464FF823778FE06B7BEF849E1EB312725B4E596C9BF030B2E285985313CAEA743FC9908C5257FA257ED4DFF06B27FC13B3E20E9F73AB7ECEDE32D5FE1DEA21731C32B7F6A58023D5240B281F4978AFF3DAF19787D7C27E2ED53C2C93';
wwv_flow_imp.g_varchar2_table(308) := '8B95D36EE6B51301B44821729B80ED9C6715D34ABC2A7C07257C2CE95B98E6AAEE9CBBEFA14F5751FAD52AD3D19776AB6CBEB2A0FF00C7856C6315AA3F4AAC2DD6DED5211CED503F4AB3E5A5450210984E17B55A58C91835CE7F41C15A297915CA2F6A54';
wwv_flow_imp.g_varchar2_table(309) := '40879FC2A768F0326A02A73491613051164F6C9FC857E64EA6DE66A33C9FDE918FEB5FA53AB4A2DB4BB89D8EDF2E276CFA6057E66CEDBE677F524D6B4CFCE78F25EF508FAFE84545145687E7A14514500145145001451450014514500145145001451450';
wwv_flow_imp.g_varchar2_table(310) := '014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007FFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(311) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AFD18FF00826FFF00C135BE38FF00C148BE332FC39F8651FF0067E89A7ED975BD767426D74FB73F4FBF2B748E3072C7D00C';
wwv_flow_imp.g_varchar2_table(312) := 'D7C3FF000D7C03E23F8A7E3ED1BE1BF84206B9D535DBC86C6D63452C4C93B051C0E7033CFB57FAC07FC13EFF00630F87BFB04FECC1E1FF00801E06862FB459C4B36AF7C8A03DF6A2E3F7D2B1EE01F95076402B871D8BF630D37677E0309EDA5797C28E13';
wwv_flow_imp.g_varchar2_table(313) := 'F607FF008262FECB3FF04E7F043687F0534BFB4EB9768ABA87882FC2C9A8DD903A6F03F751E7A451E17D7279AFBBE668D4E455FB99413C573D70E32735F3339CA4EF267D4538462B962AC87DC5DED5F96B9EBBB80D534B29C605654BF7B350D1BA185DB1';
wwv_flow_imp.g_varchar2_table(314) := '8A6093029A793C537A0A928A972778C1ACEB747B59FCDB7628C3A1538FE55ACC030CF4A8CC39E6A1A2D33DC3C13F1AFC4BA02A58EAD21BFB51C61CFEF147FB2DFD0D7BE278C74FD72D16FF004C937C6DF983E847635F08E4A8F4AEB3C1BE2797C3FAAAB4';
wwv_flow_imp.g_varchar2_table(315) := 'A7FD1E5F9645F6F5FC2BA69E21DB959CB530D1F8923EC28F52C9C835E6BF1CFE197C29FDA1BE156B1F067E3369106B9E1ED72030DD5ACC07FC05E36EA9221E6375E548ABD36A8A07EE8F158F36A2CE7935BFB4E5D8CA30774FB1FE697FF0531FD82BC75F';
wwv_flow_imp.g_varchar2_table(316) := 'F04FCFDA22EBE1AEACF26A3E19D4F7DDF8775665C0BBB3CFDD7C70268BEECABEBC8E08AFCFB8F2066BFD20FF00E0ABBFB18691FB6B7EC79E23F0A436C1FC4DE1D864D6FC3F32AEE916EED50B342B8E713C60A151D582D7F9C35D5BC967235BDCA98E48C9';
wwv_flow_imp.g_varchar2_table(317) := '5746E0AB2F0411EC78AF6B095FDA435DCFBACB715F58A7CD2DD6E3ED6736F7514A7F8587E55DBDD30DF5E68D2EEFBB5DD24EB3C0928FE2515D47A7427BA2373C9AAAEE3A5492C98E3D2B35DF393D00A0DB987B3E78E82A0723AD30BFAFE14DDE450663C5';
wwv_flow_imp.g_varchar2_table(318) := '2AB1539151EFE2A12E7395ED412D9EF9FB3CFC7DF1A7ECCFF1AFC2BF1F3E1D4823D6FC25A941A95A6EFB8ED09E51BFD975CA91E86BFD5E3F625FDB3FE0D7EDE3FB3AE89F1F3E0CDDA4B65A8C623BDB12C0CDA7DF003CEB5997B321E991874C11C57F902B';
wwv_flow_imp.g_varchar2_table(319) := 'C9BBBD7D9BFB0FFF00C1407F6A0FF827B7C51FF8595FB396B7F645BB28BAA695743CDD3B52850F093C591C8FE19176BA7F0915A41D8F9AE20CA7EBF18B8E938EDFE47F5F9FF053DFF8364F44F8F1E3ED53E3C7EC35AAD8F85357D5A57BABFF000CEA21A3';
wwv_flow_imp.g_varchar2_table(320) := 'D325B890EE792D658C335B973CB4651A3CF2BB79AFC16FF8870BFE0AC567A8CD627C07653AC2DB44D16AD6C637F75C9071F502BFA4AFD93FFE0E96FD8DBE26E8B6BA77ED3FA2EABF0E75CC849A5B78BFB4F4C3D3E612262641FEC98DB03B9AFD153FF05F';
wwv_flow_imp.g_varchar2_table(321) := '0FF823F24419FE34582E474FECFD4491F95A50D44F9DA78CCF30695295172B6CF95BFC51FC5A7FC4395FF055D23FE441B41FF715B5FF00E2AAB37FC1B8FF00F055E2DB8780ACC7FDC56D7FF8AAFED393FE0BEBFF00047C7381F1AF4C18FEF69FA90FFDB4';
wwv_flow_imp.g_varchar2_table(322) := 'A827FF0082FF00FF00C11E20E3FE175E9CDFEEE9DA99FF00DB4A7646DFEB0675B7D5FF00F2491FC5D2FF00C1BA5FF05604E3FE15FDA7E1AADAFF00F154B37FC1B9FF00F056095303C03683FEE2D6BFFC557F6723FE0E08FF00823C7FD168B0FF00C16EA5';
wwv_flow_imp.g_varchar2_table(323) := 'FF00C8956A1FF82FFF00FC11EE4E3FE17569C3EBA76A43FF006D2972C7B8DF116756B7D5BFF2491FC523FF00C1B91FF0565078F00DA7E1AADB7FF15562DFFE0DD4FF0082B2C1FF0034F6D9BE9AADAFFF00155FDB00FF0082F9FF00C11E88E7E3669A3FEE';
wwv_flow_imp.g_varchar2_table(324) := '1DA97FF22534FF00C17DFF00E08F6BD3E3669BFF0082FD4BFF009129D9111CFB395AAC37FE4923F8B24FF83763FE0AC327FCD3CB65FAEAB6BFFC55472FFC1B91FF0005633F30F01D90F6FED6B51FD6BFB4AFF87FEFFC11E3A37C6DD2FF00F05FA97FF21D';
wwv_flow_imp.g_varchar2_table(325) := '3D3FE0BF3FF04766381F1B34DFC34ED4FF00F90E972C7B94F8873A7A3C3FFE4923F89B93FE0DCDFF0082B506E3E1F5A1FA6AD6BFE3576CFF00E0DD0FF82B183FBCF87D6BF86AD6BFFC557F6D29FF0005E8FF008240C8B94F8D7A5FE363A88FFDB4ACCBAF';
wwv_flow_imp.g_varchar2_table(326) := 'F82FCFFC11FED723FE175E9671E963A8FF00F225165DC959F6731D7EADFF009248FE3057FE0DCFFF0082AE374F00DA2FD756B51FFB3564DEFF00C1B8FF00F0564EA9E01B46FA6AD6BFFC557F68E9FF0005FDFF0082414E463E36694BF5B1D487FEDA56BC';
wwv_flow_imp.g_varchar2_table(327) := '1FF05EEFF823D4A07FC5ECD2C9F6B1D471FF00A49472AEE54B88F3A968F0FF00F9248FE6B7F635FF008350FE38F89BC5B65E26FDB77C4961E1EF0E425649B48D067375A85C018FDDB4E5162841E85977B7A63AD7F6A7E1AF0DFC0DFD903E04DBF863C330';
wwv_flow_imp.g_varchar2_table(328) := 'D87833C09E08D34E01221B4B1B3B65CB3BB1F6E598E4B1F526BF1B3E3A7FC1CBBFF04C5F857A5CF3FC35D6757F8877F1FF00AAB6D1AC2482273EF35D88428F52158FB57F1E1FF053FF00F82D5FED4DFF000520965F036A213C17F0DD655923F0DE9F216F';
wwv_flow_imp.g_varchar2_table(329) := 'B494FB8F7B3706765EA170B1A9E8B9E6AA2D1CFF00D9D9AE6938BC52E4A6BCADF72EE79FFF00C160FF00E0A2137FC146BF6CBD4FE2B787F7C5E0ED0201A278662906D73610B9633B8ECD71213263B02057E5B9FDE605662EC4C60D5949FE601456723F41';
wwv_flow_imp.g_varchar2_table(330) := 'C2421469468C348A5645A58F68E2A745F2FEF5777F0F3E1CF8FBE2AEADFD81F0CB41D4BC497C300DBE936735F4A3EAB02395FC715D97C46FD9DFE3D7C2684DCFC4EF047883C3B1019326A5A5DD5AC607BBC91841F89159F3743B6F4D69CCAE78B85DA370';
wwv_flow_imp.g_varchar2_table(331) := 'E94C67FC298D27C8A460A9E411C83F4A8F7735487CC594973D3A8AD7B6976212DD87F2AC74071BA92EE7F2EC6439C1C629873591CBCADB98B8EA79A15B1C8A895C6768A97CB2C9F25070DFB1E97F0AFE1E78CFE327C43D17E14FC37B09354D7BC4177158';
wwv_flow_imp.g_varchar2_table(332) := 'D85A4432D24D29DAA3D80EA4F40057FA537FC1317FE0993F09BFE09BDF059347D2628355F1FEB70A3788F5FDA0C9349D7ECD03754B688F0AA3EF91B9BB01FCF7FF00C1B2BFB1F69222F137EDCDE36B612DD4170DE1FF000CF98B911617379729E8D82B10';
wwv_flow_imp.g_varchar2_table(333) := 'E380C48AFEC37FB789880FD2BCAC5621733A68F96CF31F5272F610D22B73AB5D51E0E4B53750F88761E1FB26BED4A5C22F0AA3EF31F415C25C6A4BE59773802BE53F15788EEF5CD65AE1C9F213E5897B63D7F1AF3A55B9363C285053DCF57F19FC57F117';
wwv_flow_imp.g_varchar2_table(334) := '8A8B450C8D676DD04519C1C7FB47A9FE55E2F3DB9793CC7F989EE69D04CCD806AC9E781CD71CE4E4EECECA7150568A161608368ABDE6FCA05500A41C5591D28432DC3260E0F4ADEB5B95400573D18CF1573CC603E5E315684D1E7DFB4378D0780FE0778C';
wwv_flow_imp.g_varchar2_table(335) := 'BC76A70745D0753BE1DB9B6B59241FAA8AFF00215D57519F57D52E355BAE64B995E57FF79CE4D7FA937FC156BC771F80BFE09C5F193C41248124FF00846AE2DA1CF1992E592103FF001EAFF2CB6E1B1E95EF64F1F764CF9DCEE5AC2236BA8F08C1F68F12';
wwv_flow_imp.g_varchar2_table(336) := 'E9F12F533C5FA30AE5EBBFF85D6A6F7C7FA55BE370370A48F65E7FA57B0795878F355847CD1FA23670931E48ABA2100E3D2AE4116D5E0548D1E315CA7EFB1335E20455430E0E16B58A9FE2E294419E94D03679E78F65FB0F83753BBCED2B6B2007EB815F';
wwv_flow_imp.g_varchar2_table(337) := '9B75FA0FF1D6F4E9DF0E6F510E0CE638BF02791FA57E7C7D2B5A7B1F9771BD4BE2E10ED1FD58514515A1F1614514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001';
wwv_flow_imp.g_varchar2_table(338) := '451450014514500145145001451450014514500145145007FFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(339) := '800A28A2800A28A2800A28A2800A28A2803FA28FF83663F67ED2FE2F7FC14397E206B9089ADBE1EE8D73AC44A7A7DADC88213E9952FBB07D2BFD155CEC1B7D062BF8B5FF008345ECAC8F897E37DFBA29B84B0D1911BB8469DB38FC857F6977581F357CD6';
wwv_flow_imp.g_varchar2_table(340) := '672BD77E563EA32B825875E667492F185AC7B820FDEAB72E6B32619F98D79E7A8914255F4ACD91706B5886271559E2E39E3149A2A266E298C001579A219C546D0D494511CF34EF9B1C54DE591D38A69E95361A2938C74E954A56C735A2CDB873DAAAB43B';
wwv_flow_imp.g_varchar2_table(341) := 'B1BA958699EA3E1CD665BAD2A2F30FCC8361FC3A5740B7654FCD5E6FA0B791018C0EF9AE97ED5838ADE0F43292E88EDED35836845CC5F7A221D47BA723F957F9A57FC1527E0BDAFECEFF00B7E7C4EF85DA4C4F0E989ABBEA1A707392D67A8013C47E8437';
wwv_flow_imp.g_varchar2_table(342) := '15FE8E3717E63CEC35FC46FF00C1C67E058345FDB57C35E3F8970DE27F0ADB79A7FBCFA7C8D6E3F24502BD1CBEA7EF397C8F4F276E155C57547E032FDECD75DA6B86D3D73FC248AE40B7A718ADED0DF7472467D8D7B67D4D195A56355F273548F278AB6D';
wwv_flow_imp.g_varchar2_table(343) := 'B9722AA31E72683A081B8E29BBC83D39A2473DAA16CF514C96C716078EF509E9B451B8E3E94A0F7A108842F385AB917CA7271509E299E66DE9408DC8AF362F1DA9AD7DBEB1BCDE306A2DC539ED4AC57B46683CC1B9AA79DCDC5572EC7A53F793F4A096EE';
wwv_flow_imp.g_varchar2_table(344) := '4FD69C8C054018E31D8534B1EF408D35B8C1F6A8E59771C567073DBA5395DCB5160E6648533C9ED576090263DAAB272BCD337B20DBD28B0A2F9753756F0636D64DC82ED512CB86ABAAA5D720516B1A393A9A19EB0608EC2AFC576B01C038A93C8F903370';
wwv_flow_imp.g_varchar2_table(345) := '0E003D073D057DF9FB317FC126FF006FBFDB05EDF50F843F0FAFE0D12E1B6FF6D6B2A74CD3546339F3261BDC7BC71B8A4E496ECC6AC961D7337647C2305EAC8768ADDD33C3FAB7897528340D06D66BDBFBA2160B5B68DA69E427A048D0176FC057F619FB';
wwv_flow_imp.g_varchar2_table(346) := '277FC1ADFF000FFC3AD6DE20FDB2BC7D3EBB32ED67D1BC2E3EC96DDBE57BB90195BD0EC58F22BFA57FD99BF63AFD933F642D11747FD9C7E1FE91E186C00F7914024BE97DE4B99374AC7FE055CB2C5C2F689E5E278968D38DA11E67F72FEBE47F043FB307';
wwv_flow_imp.g_varchar2_table(347) := 'FC1BEFFF000515FDA4FECFACEB7E1D8BE1BE8131526FFC50C6DE5319FE28ED1034CDF47F2EBFA20FD97FFE0DA5FD8BFE10A5BEAFFB41EA3A97C4ED5E22ACD148DFD9FA56E5C748223BDD73DA490F1C57F4C53DDC973932316CFAD64CB12AB7CB5CB5B113';
wwv_flow_imp.g_varchar2_table(348) := '9689D8F9AAB9E622A3FE55E479AFC24F857F0BFE06787A2F09FC17F0D699E12D3225545B6D26D63B54DABD33B1467F1AF55D4258F59B1934DD6E34BCB6994A3C53A8923653D41560411ED5490A818C54C1940CFA573C5CBB9E5D49733E67B9FCF7FF00C1';
wwv_flow_imp.g_varchar2_table(349) := '4A3FE0DFDFD9F3F699F0DEA1F12BF656D3ECFE1FFC428D5A65B5B6510E91A9BE3FD5CB12FCB048DD1658C019FBC08AFE0BFE24FC3EF1AFC22F1CEABF0D3E236993E8DAF68772F677D6374BB258268F82A47EA08E08C11C57FAEBDC5D6D8F15FC427FC1D1';
wwv_flow_imp.g_varchar2_table(350) := '3FB3B5E68BF1C3C05FB54693688963E28D35F40D4668D704EA1A79DF09931D4BC0700F5E315DB87C47BCA0CFA8C8333ABCDEC2ABBAE9FE47F2E11B03DEA9EB5204B3541FC67F954D106D8074ACAD6E4C98D3FBA335E81F5936F9599284F6E055C05D633E';
wwv_flow_imp.g_varchar2_table(351) := '50CB9E140EE4F02A809057B07ECF3E139BE217C7EF047822DC65B52D7B4F831FEC99973FA0A4F447239726A7FA567EC13F05B4DFD9D3F630F86BF08AD11165D3B41B496E990637DCDE27DA2463EFFBC0A7FDDAFAC5EEB0702B9B3751C1732DBDB0DB1248';
wwv_flow_imp.g_varchar2_table(352) := 'C8807408A70A3F000538DC835F30DDDDCF869B72939325F136A6F0E8734719C171B3F3AF0996101FA57A8F8A253258C6B9FE3FE95E7ED013C76AC6A15056451B7521B8AD14C11C546B1639E956106D5C56762EE1B452E29EAB914FF2FA55242110E0D5E5';
wwv_flow_imp.g_varchar2_table(353) := '8B70E2A905DA78ADBB3507834D01FCF4FF00C1CABF145FE1E7FC13ACF82E03B66F19EBF67619079F2AD834EFC7A1DAA2BFCF389C9CD7F613FF000763FC5D8EE3C6FF00097E03D9BFFC7858DF6B772B9E55EE5C411F1FEEC648AFE3D6BEA32C872D047C96';
wwv_flow_imp.g_varchar2_table(354) := '6D539B10D76B20AF6AF803682EBE23DB12B911472BFE4B8FEB5E2B5F49FECD167BFC537BA801930DB6CE9FDF6FFEB5774B60C9697B4C7D087F797E07DD1144360A73C40AFBD58419518A9447CE2B90FDC0C9F28FE5522C7918AD1F21A9E906D357D047CA';
wwv_flow_imp.g_varchar2_table(355) := '9FB4F5E9B7F0A5969FFF003DEE4B7E08B5F0F57D63FB566A3BB5BD2B465E90C0D2FF00DFC3C7E82BE4EADE0B43F1EE2AADED332AB6E965F72414514551F3C145145001451450014514500145145001451450014514500145145001451450014514500145';
wwv_flow_imp.g_varchar2_table(356) := '14500145145001451450014514500145145001451450014514500145145001451450014514500145145007FFD4FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(357) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FA73FF835AFF684D37E19FEDBBAE7C18D76E4C30FC42D11ADAD138DAF7D66C26881CFFB2180C77AFF0040D7649795E41E95FE365F0F3E20F8C3E1578DF4AF88';
wwv_flow_imp.g_varchar2_table(358) := 'DF0FEFE5D2F5AD16E62BCB2BA80ED78668886561F4C7E5C57FA1B7FC1307FE0BDFFB3C7ED81E17D33E1EFC7FD52CFC0BF13234482786F5C5BE9FA9C9D3CDB599B088CFD5A172B83F74E38AF0F33C2CB9BDAC1687D06558A8287B193B763FA0578158E7A5';
wwv_flow_imp.g_varchar2_table(359) := '5092D816C56F593DB5F5AA5F5A9F3619465244F9A361ECC32A47D0D5595ADD64C1615E31EDDCC56B7DBF31ED54E4878E6BA2636A47CCE07E35564FB28E432E3EB4C660887B638A5F22B58FD9FF00BCA3F1AAF23DBED20BAFE7498EE62CB175DA322A8347';
wwv_flow_imp.g_varchar2_table(360) := '91ED5AD2DC403A32FE74C8A38E538C8A9B146408371E956D6D40EB5BC9A7055DE78FAD35E2541C629D82E8CC8985BF0BC54C676EC6A9CCF99303B74A87730EB53734E52DB6E718AFE467FE0E63D3921F1FFC23D647FAC6D3752B6F6DAB36F1FF00A157F5';
wwv_flow_imp.g_varchar2_table(361) := 'D506335FC9B7FC1CD8106B9F0888ED0EA63FF1E5AEECBFF8C8EACBFF008F15FD6C7F2CC18915B1A3CA12EB61E370FE55CEAC9CD4F657263BA8D8F4DD8AFA1B33E929CAD247733CBFDD3549C83448F9FA5572C0533B98A4E460D464AE3278A63303D38351';
wwv_flow_imp.g_varchar2_table(362) := 'B363BF14CCDB1DBF6F069C0E7F0AAC7B669F9DBF28A09B8F2DCF146403F3547B87D29864DA714582E4BC67DAA26DD4D0FEB4D2C4F03A52B087A9E71D283C8E6A0CED229C5B03E940EE590428A1F18AAC18E053D581E94C10BC29E0D22B95FA53C44EC462';
wwv_flow_imp.g_varchar2_table(363) := 'BB4F877F0A3E28FC63F13A782BE11787B52F13EAD210A2CF4AB692EE519E06E58C1D83DDB68A5A04FDC5CCCE52072DC0A96485BCB2FD8753E95FD037ECA5FF0006DA7EDD9F189ED35EF8E92D87C2BD125C33AEA2DF6BD53671F76D613B54E3A6F938C722';
wwv_flow_imp.g_varchar2_table(364) := 'BFA65FD953FE0DFAFF008272FECF30DAEAFE35D0EE3E286BD0618DDF89583DA0718E63B28F6C200238DC09AC2589A71D99E5D7CE70D4A3DDF97F563F829FD9B7F632FDA87F6B6D762D07F677F046ADE2A77709E7D9C07EC919FF006EE1B6C2BFF7D7E15F';
wwv_flow_imp.g_varchar2_table(365) := 'B2BFF04A6FF8221E89FB765B789BC4BF16BC7FFF0008BC1E08D64E8FABE85656BE66A825519E6490F971A361954EC272A7A62BFBF8F0CE87E1CF0668B0F877C19616BA3E9B6EA162B5B1852DE1403A612300715F803F06FE197C4FFD91FF00E0B85F10B4';
wwv_flow_imp.g_varchar2_table(366) := '6F0AE8B792FC35F8EBE1D6F111BC861736765AA5A36F757900D88DE619942920959171C573CB1574EDA1E4C33BAD5635234BDC695D7CB7FC0FB9BF666FF8243FFC13A7F64C9ADF56F871F0F2D356D72DC0C6B1E2063A9DE0618E57CDCA274FE0518ED5FA';
wwv_flow_imp.g_varchar2_table(367) := '4370E93C4902E02200AA8385503A000703F0AE56D2F9A423CC35D2DAA994E315C3ED39CF02BD4A9297355936FCC85238D6A70C3185A2E20F2E179C90238865DCF0AA07A9E807D6BF34BE3CFF00C157FF0060CFD9E7C59A6F803C65F10AC750F106A9A8DA';
wwv_flow_imp.g_varchar2_table(368) := 'E991E9BA291A84D14B7522C4AD33467CA8914B0DE4BE40ED4945DEC90A9AF69F0A3F4FED9548FA567F8AF5CF0B782BC3F2F8ABC63A85A68FA65B8CC9797F3A5ADBA0F79252A9FAD7F3DDFF0005B2FF0082907ED8BFB0CF88FE1F7C3CFD9BF4CD16383E21';
wwv_flow_imp.g_varchar2_table(369) := '799691EBB7E3CD92DEF96558C44AAFFBA45DAE8DE6303807DABF2AFC53FB156A5F1BFF00699F0DFC0BFF0082B6FED46F77F10FC572470D8F85342692F96D26B98CB40B7375204B5B65738DAA919DDD3D2BA210F76ECDE9E039929CA565E4AEF43FB13F85';
wwv_flow_imp.g_varchar2_table(370) := 'BF1A3E15FC75F0645F117E0C6BF67E25D0679A6B78EFEC1FCC81E4B76D922AB607DD6183C57A3AB31E457F2B9FF06E5FC5FD77E1EF897E317FC139FE247FA1EAFE03D66EB55B1B590E1C2F9A60BC451E8ACAB2703A357F54830981DAB19C796562311495';
wwv_flow_imp.g_varchar2_table(371) := '39F2A23785D978AFC87FF82DFF00C13F0B7C62FF00827078EAC3C477F67A6DFE80B16BFA349793C76EB2DF581CF9285CAEE69232C02AE49C74AFD73F10F89745F06F84B54F197885BCBB0D1ECAE2FEE587510DB46647C7E0BC57F974FF00C140FF00E0A0';
wwv_flow_imp.g_varchar2_table(372) := '3F16BF6FCF8E7A97C54F1D5ECB1686B2BC7A168CB21FB2D8590388C2A74F31970CEF8C926BA30F4399DD743BB26C254AF5B9E2F9542CFF00E01F0F4AD190AD0F0AC03007A804715C6EAD36EBA38EC302B724B973F31AE36EE632CCCFEA6BD44AC7DCE22A';
wwv_flow_imp.g_varchar2_table(373) := 'DD6848B28AFBC7FE0975A1C1E26FF828B7C1BD12E07EEEE7C4F6A0FF00C072DFD2BE045E31B6BF47FF00E090FB24FF00829AFC11593A0F145B9FC95AA2B694DDBB1E7D47EE3F43FD1CEDA432C0931FE301BF3E69CF36CE95520997EC50B2F1FBB5FE550B';
wwv_flow_imp.g_varchar2_table(374) := 'BE79AF943E508F519DA78957A806B144448E2B45C39056A0E13AF02914914DA0DA6A3F2C8EB5BA9F662B92C291E2B665F95D7F3AAE526E62A861C74156A35DE3D2AC325BA0C6F14F592D94005C63EB4AC0316D877AB500D8D9C74A9A29ECF072EB91EF5C';
wwv_flow_imp.g_varchar2_table(375) := '5FC46F1DE8BF0D7E1F6BBF1275C9163B1F0FE9F73A94EDE91DAC6D237E8B5497444B67F9CBFF00C1C1FF0019D3E317FC14EBC6515A4AB2DB785ADED3428990E41FB2A65FFF001F735F8955EA1F1AFE22EA5F177E2EF897E286B0DBAE7C41A95CDFC87DE7';
wwv_flow_imp.g_varchar2_table(376) := '90BFF5AF2FAFB0A30E48463D91F11889F3D49482BED5FD97B4975D1352D5470269D21CFAF96BBBF4DD5F158F4AFD24FD9DB4A8ED3E1A59CBB76BDC492C8D9F4DD81FA0A73D8FA0E12A5CF9845FF2A6FF000B1EDD040702AFAC1CD5B8A018C0AB8B1E062B';
wwv_flow_imp.g_varchar2_table(377) := '92E7EB6B6328C041E3A542F16C5240FC2B70C64F154EF9C58C0D752101625321F4F9067FA55264B924AECFCBFF00DA1B554D4FE2A6A0913EF8ED7640A7FDC51FD6BC46B67C45A93EB3AF5E6AD275B899E4FF00BE8D63575A56563F09C656F6D5E757BB6C';
wwv_flow_imp.g_varchar2_table(378) := '28A28A67305145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFD5FF003FFA28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(379) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A504A9C8ED4945007DB3FB3B7EDCDFB617C19D6F4BF';
wwv_flow_imp.g_varchar2_table(380) := '0F7C32F899E24D134EFB446BF66B5D42558B692380B9207E02BEFD4FF82A3FFC14A5102C7F1C7C620607FCC49EBF153C0A33E32D2D7FE9E62FE75F6FCD65B5476AE7A94A1D628FD078368FB5A5579B5B347DA69FF0550FF8296C7F28F8E7E31FFC18B545';
wwv_flow_imp.g_varchar2_table(381) := '2FFC1567FE0A649D3E3AF8C7FF00062DFE15F10C96FCE31595347D40159FB1A7FCA8FAE9E0A9AFB2BEE3EE57FF0082AEFF00C14CBFE8B9F8C3FF00060D54CFFC1577FE0A644E7FE179F8C38FFA7F6AF851A2279A6795839347B1A7FCA8E678587F29F7D4';
wwv_flow_imp.g_varchar2_table(382) := '5FF055BFF82986DFF92E3E2DCFFD7F1FF0AFD25F0DFEDF5FB72DE78634DBEB9F8AFE2592596DA277637872CC54649E2BF9E0C00849AFD86F06DA799E07D1DD7BD941FF00A00AE1C6D384546C90A5420969147D6F6DFF000516FDBAF44944F69F1475D90A';
wwv_flow_imp.g_varchar2_table(383) := 'FF000CF30990E3D55860D7D09F0C3FE0B4BFB5AF85754893E2A5A695E34D3B77EF55ADC58DDEDC7F04D0E067FDE522BF35E5D2B70C95EB4D87448C1DC16BCFE48DB5473BC3C7AC4FEC2FF654FDB57E0B7ED69A631F01DCBD86B76F1EFBAD1AF70B7512F7';
wwv_flow_imp.g_varchar2_table(384) := '65C712C63FBCBD3B815F61CB179639EB5FC37F817C4BE22F86FE28B1F1C782EF25D3355D325135B5CC276BC6E3F983D0A9E08E2BFACBFD8F3F6ABD2FF6A7F84B178AE611DBEBBA730B5D5AD50F09301C3A8ED1CA3E65F4E476AE6A9051575B1E7E230EE0';
wwv_flow_imp.g_varchar2_table(385) := 'EF1D8FB0BCD298615FC9BFFC1CC8C64D67E12367FE596A43F54AFEAE95848335FCA2FF00C1CC881354F8447FE996A7FCD2B7CB9FEFD0F07FC689FCB074E94DC9041F4A09A01E2BE90F78EC8CA1A307D454249238AA96926FB75DDE98A796C1E4F4A676F3';
wwv_flow_imp.g_varchar2_table(386) := '0E2C3F8AA3248EB5199704E298CDC7B504DC7872401523103A553DD814F0E3E941372C824F5E94DDCA7DAABEE61F4A697C36DA6912D96B7291518201AAFE610769A40F4591372C5203E95097238351190A9148398D186232B08D0649200006492780001F';
wwv_flow_imp.g_varchar2_table(387) := '9015FB27FB2FFF00C107BFE0A2DFB4E4165E2083C223C13E1FBC0B22EA9E2793EC4BE59C10CB6E374EDC740552BF5C7FE0DC3FF8260F823C61E191FF000500F8E9A645AA325EC96BE0EB1B94DF0A35B1DB2DFB21E1983FEEE1C8C02ACDD857F64AD23BBE';
wwv_flow_imp.g_varchar2_table(388) := '6562C7D4D79F5F15CAF9627898ECE1D293A547747F333FB2DFFC1B23FB287C3416FAD7ED41E25D43E246A29B1DAC6CF3A5E9618609560A4CD2A76F99B915FD0DFC1CF825F05BF67AF0B45E0BF80BE13D2BC1FA5C281043A55B25B96518FBEE06F7E9D49A';
wwv_flow_imp.g_varchar2_table(389) := 'F4AF2D7AD337E381D2B865524F7678388C5D6ADFC595FF00AEC3E44476E7A9EF4C57F2F81C5445FB0EB47CAF59D8E52D7DA1B1B41AFCF7FF00829FFED0FF001CBF648FD8DBC51FB457C0AD22CB5CD47C30F6573796B7E19A3FECF33A25C3A2A919755618';
wwv_flow_imp.g_varchar2_table(390) := 'CF001CF6AFD0141B71ED583F113C0BE10F8B9F0E75DF857E39844FA3788AC27D32FA3F5B7B9431BE3D080723D0814E3157D470A8A124EDA1CB7C29F19E85F15BE19F873E2BF859C49A678974CB5D52D581C8F2AEA359179F6CE2BD305D4C903DBDACAB04';
wwv_flow_imp.g_varchar2_table(391) := 'AEA552461B846C461588EE14E091E8315F89DFF0459F8C77B61F067C6DFB0E78D818BC4BF003C4B79E1B65236F9BA5B48ED672804E4E4065CF4C283DEBF63A691665C7B5397B8EC8D2BD2B4DC5EDD3D3A1FC4D685AF7EDAFFF000529FDB17E26FECC5FB6';
wwv_flow_imp.g_varchar2_table(392) := '97C71D43C17A67C2DB1D4B53D4F4FD22D36C535A69526DB816D6D11442C2301F2FBB21857CD5F117E087FC139FE3EFEC15F14FC75FB0F78775ED33C61F07F51D2B54B9D57C477425D4F56D12E9BC87B858E3C2411A4C55B60CED23AD7DF7FF000548D74F';
wwv_flow_imp.g_varchar2_table(393) := 'FC1357FE0AFF00F0F7F6FF008EC5EE3C1FE3CB296D7C476F1283E78117D93508F69C296784C52807A915E3BF04FE32F88FE2F685E35F837FF0484FD9263D3342F1F5ADC691AB78ABC4A64B833D85C67E52F2ED82245CEE455DFB1B1E95DEA5A46715A1ED';
wwv_flow_imp.g_varchar2_table(394) := 'B93714E9E91B2DAC92EE7DA3FB675ADDFF00C1467FE0819E10FDA46D7FD37C55E05B7B4D4EE254E65496C71677DEF918490FFBB9AF8D3E23FC7FFF0082507C6C7F86FF00B6E7ED27AF78B754F8B7FD83A45B6A7E0DF0A85895F53D102C715C4B72CA0A79';
wwv_flow_imp.g_varchar2_table(395) := '8115B6A162476AFDEBFF00824F7FC13DBE31FEC83FB1978A7F665FDA7EEF4CD6B4BF12DD5C491DAE9AEF2C76D06A1008AE6079580524B720A8C035F1FC3F133FE0913FF04D8BCF12FC2EFD92BC190FC44F8BBE1682792EB4A8A392FF0057FF004300DCEF';
wwv_flow_imp.g_varchar2_table(396) := 'BCB8431C7F678FE7658C13B471D2B38B4BDD89CD0AC9C9C217767A5B4D1F4F43E18FD89743FDB13F690FF82C97FC3C8FE157C21D4BC17E01D7AE644D60EB521B78CD95CC0219994B8479A5728AFB563DB9AFEC960B904150DB80E01E9915FC95FED17FF0';
wwv_flow_imp.g_varchar2_table(397) := '520FDBFF00F6C4FD8D21F8F1FB07E937DE15B2B7D426D0FC450D841F6FD4E22E0795369F305E62008590C6BB91BAF15FD13FEC277DF1E7C47FB227C3BD6FF699D2EEF47F1E49A3429ADDBDF051706E62F97CC70A480D2280C46723BD73D6E6767F232C74';
wwv_flow_imp.g_varchar2_table(398) := '2D6BE9D0F47FDA4BE1FEB1F18BF67CF1C7C22D1677B6BCF136837FA6DBC88DB489A78888C67B65B0BF435FE4EFAF7847C53E07F115EF823C61672586A9A3CEF61796D2AED7867B73B1D083D0823F2AFF0060348515B6B8AFCB2FDB6BFE08C5FB0DFEDD1E';
wwv_flow_imp.g_varchar2_table(399) := '2B9FE2778FF4FBEF0DF8C2E50473EB5A04A2092E768C29B889818A56038DC46EC715B612BFB3D1EC6B956634F0CDC6A2F75F63FCCEEE232916FF006AE29864D7F709F1EBFE0DA1FD9C3E1E7ECE1E3BF147C39F19F89BC45E33D3346BABDD1A2BA10436CD';
wwv_flow_imp.g_varchar2_table(400) := '716EBBC23471282FB9411D7AD7F0EFBDC9C32943DD48C153DC1FA1E2BD2A75633F84FA458EA188FE0F4F2B136D02BF45BFE0918E53FE0A69F044C7FF00433DBFFE82D5F9D032383D2BF473FE091B105FF8297FC1366FFA19EDFF00F416A2BFF0A5E82AAB';
wwv_flow_imp.g_varchar2_table(401) := 'DC7E87FA24D8DCCAD67083FDC5FE55A6930E14D65C6B1C5670ECFF009E6BFCABE29FDBE3F6C2F0DFEC47FB35EB7F1BF58885E5FC5B6CF49B2271F69D427E2243FECAFDE7F4515F2B08B725147CDF2B93B22D7EDBBFF0515FD9B7F60DF0A26A5F15AEE4D4';
wwv_flow_imp.g_varchar2_table(402) := 'BC417D1EED3BC3FA7B29BDB91FDE6CF10C5FF4D187FBA0D7F2C9F1FBFE0E1DFDB63C7FABCA3E09D968BF0F749C158D21B65D42F31FDE6B8B80D86FF7028F415F897F15BE307C46F8EDF11B55F8B1F153549757D775998CF757129EE7A2A0FE18D07CA8A3';
wwv_flow_imp.g_varchar2_table(403) := '800570E0B48315F4347034E0973ABB3DDC2E029463EF2BB3EFAD47FE0AD1FF000530D46ECDD37C6BF1440CDFC36F77E4A0FA2A000553FF0087AE7FC14BF3F37C73F1871FF5106AF837ECE7A537ECC6BA3D8D3FE5474AC2C7F951F7C0FF0082ACFF00C14A';
wwv_flow_imp.g_varchar2_table(404) := '8F5F8E5E30FF00C183548FFF000550FF008294BA823E3978C3FF00062D5F02AC241E9C55C1113D29FB187F2AFB8D16169BD3951F685CFF00C1533FE0A5AAC4FF00C2F2F197E1A9C82BCF3E2EFF00C149FF006F4F1AFC26D67C21F113E30F8AB5AD235787';
wwv_flow_imp.g_varchar2_table(405) := 'EC5716379A83C904E92FDE5653D46D078AF9D459F9A304715E17F192FE380D968309E4299E41DB2DC27E4A33F8D5468D3BAF751E167D18E170739F57A2F9FF00C03C2E8A28AEA3F2E1C80960057EC1780F401A1785F4DD17BDB411A13EA70335F977F0AF';
wwv_flow_imp.g_varchar2_table(406) := '406F137C43D23460A1849728581E9B13E66FD057EC45A5B222808368EC3D2B1AAFA1F7DC1387FE2D77E4BFAFC06ADAE4656A6101C64D69C706071CF4A77938381D2B94FD02E650873D3B5792FC75D70786BE17EABA80FBEF18B74FACBC7F2AF73108E82B';
wwv_flow_imp.g_varchar2_table(407) := 'E20FDB33C4296BA4693E1588FCD3C8F72FFEEA7CAA31F5AD29AD4F233BC4FB0C0D59F9597CF43F3E8F5A4A28AEC3F180A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800';
wwv_flow_imp.g_varchar2_table(408) := 'A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD6FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(409) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803A7F051DBE2FD2C8FF009FA8BFF4215F7DC8993CD7C05E0C38F16E9A7FE9E62FFD0857E89490E572DC56733F4CE028DE857F55F933979A3201E6B2A48B22BA89A05ED5932A7241';
wwv_flow_imp.g_varchar2_table(410) := 'E9599F6D381CEB4473C8C0AAED10038ADB963FE13545E3C70B41CD3818730C466BF6E3E1DE90F27C3ED09DD7AD85BFFE802BF156E603E59FA57EFF00FC35D303FC2FF0F311FF0030DB5FFD162BCECC5DA3138A6AC72EFA295ED50BE98B19E95EA32E99D4';
wwv_flow_imp.g_varchar2_table(411) := 'E2B267D3CF715E4737432B1E6B2D91C1038AFBAFFE09ADF14AEBE167ED2F61A1DC4823D2BC5ABFD9575B8E1564E5EDDBEA1FE41FEFD7C9B2590DF8DBD2B6FC2D7F2F84FC47A7F89ECBE49F4CBA82EE33E8F03AB8FF00D069CB58D8CE74EEAC7F6551C661';
wwv_flow_imp.g_varchar2_table(412) := 'F91B8AFE50FF00E0E64933ABFC245FFA65A97F34AFEADED6FE2D4F4EB7D4E1208B9863947FC0D41AFE4EBFE0E6163FDB5F0931DA2D4BF9A5565EAD5D23CAC1FF00191FCB8F5E3B52038E698BC75EB4B9E9E95F4A7BC6D69E41876E7806A69B820567D8BA';
wwv_flow_imp.g_varchar2_table(413) := '8765E82AFBED2699D1197BA349C0C8AAEE36D48C405E2A16C9F6A648F079E2933DAA204E36D00F1430E6246623815116EE294907F0A6F6C0A36336C4DD81CD1FEEF029A5877A84B62826E5B1D79AEA7C21E0FD47C77E2AD2BC17A2297BBD62F20B181475';
wwv_flow_imp.g_varchar2_table(414) := 'F32E1C22FF003AE30364715D57833C7FAD7C39F18E91E3DF0E3795A86857B6F7F6CD8C812DB389178FA8A4D69A0DC925A9FEB63F00FE0C782BF667F831E19F80DF0EAD12CB46F0AD843A7C11C7D0B44BFBD73EF24BBDDBDDABD8849919AF0BFD9EBE3478';
wwv_flow_imp.g_varchar2_table(415) := '7BF68EF82BE14F8EBE1660DA7F8B74BB5D561C7F09B940CE9FF00937A7FC06BDBC0EDE95F3B3DCF849DEEF9B72C79831814CE02E6A1E9ED4BE83D2A481D8078A1401ED519900F94D30BF1C5170B169980EF54E69F6295ED4BB81FBDDAA197630FE54EE24';
wwv_flow_imp.g_varchar2_table(416) := '8FC53D4BE0F7C51F813FF059ED33E39781B4F79BC03F1CBC35268FE2696303CBB6D6F474DF6B249C8C195140423A9661DABF67E281A14F98735F959FF0590F833F14BE27FEC45ABF893E03BDEC7E37F01EA361E29D17FB3CB89DE6D3E41BD02A72F98D8B';
wwv_flow_imp.g_varchar2_table(417) := '6DEFB7A57E8B7C0EF1CEB7F153E07783FE25789B4C9F46D535DD1ECEF6F6C2E53CB9ADAE658D4C91B29E843678F4AAE56D2933AEBCB9A9C26BD3EEDBF03C63F6B3F87BFB3E6AFF000EA5F8C5F1FBC116DE37B7F86F6F7BAF595B4B6CB75344F145FBD304';
wwv_flow_imp.g_varchar2_table(418) := '6DF2B398D7183C607B57F3E9E1FF00F82CD7EDCFFB63CB2FC3DFF8259FC086834CB32B07F6AEA11A4F159F031945F2ED21207386C903B57F539AD41697B6B2586A5109ED26568A78C8C8789C6D75C7BA122BF87FFD947E0D78EBE1F7ED0FFB53FF00C11A';
wwv_flow_imp.g_varchar2_table(419) := 'EF7C42FE1483C73633EA5E1BBE7B96B6B78350D2E559EDA467565C457368C1643E8BED5AD08C5DEFBA37C2A4E0D35DBEEF43B0F18FC6FF00F8297FEC3BFB637C1BFDA47F6D1F89F1F8C7C3DE26D665D0F52834AD496F34DB38CB2C373693470E2049620E';
wwv_flow_imp.g_varchar2_table(420) := '9280BD00AFD12FDB8FE1C7C75FD9F7FE0A55E04FDAEBF64AF828BF12D35AD1EE21F111B340AF2B07D8EC64DCA914B2DA90A2439120E0D7E517ED15F053F669FD96BFE0957E29FD8FFE2CFC67F0E78CBE285CF8A61F16689A7F85C497F1D95CF96B04F03D';
wwv_flow_imp.g_varchar2_table(421) := 'C676AF9884B33E7A80315FAD77E7E3BFFC149FFE085DA3C9F03A5D460F88D6B05859CB0C13BD84D777BA24BE5489E61DB949530E0E769C56D26D5A5F2EC75C9A8FBD6D36DADA1F8A9E16BEFDBFFC1FF14FC75FF04AFF0080BA3CBE154F17EBD36AD2C32B';
wwv_flow_imp.g_varchar2_table(422) := 'ECBCB0D3EE144A41BB8FE58AD95306668C7246057F44FF00F0441F88BF04FE1A278D7F621D1BE2ADC7C4DF18E9337F6FDE5C18E45D3213810CF6F6124E4CB308D86E958E064F031593FB337FC1373F689D77C51F07FF006A7FDADBC76FA47C64F8750B58';
wwv_flow_imp.g_varchar2_table(423) := 'DDDDE81B251AAE929FF1EF67A8330092491A1F2E49147CCA00EA335FA93F06FF00626FD947E02FC52D77E39FC2BF06D9E9DE31F125C5CDCDEEAFCBDCB1BB399113F8638CFF0071462B39D783BA5F81CB8CAF09C1C2DF7773EB1BDB808F59DF6B24617A54';
wwv_flow_imp.g_varchar2_table(424) := '573F31E7A5568D73D2B89B3CF8A5622B82CDFC21D7B8ECC3B8FC4715FE5EFF00F054CFD95A5FD90BF6EBF881F08ADE365D24DFB6ABA4B3107758EA39993A7F758B2E3D857FA8DC50A642C9C0381F4CF15FE5EFFF00056BFDA165FDA4BFE0A17F147E2119';
wwv_flow_imp.g_varchar2_table(425) := '375A41AB36916614E556DF4C1E42E3D8B0635E8E5C9F333D9C9A5FBE6BA58FCE554C30AFD14FF824FDC083FE0A4DF0508FFA1A2DBF9357E7034DCF15FA07FF00049977BAFF008296FC1588741E2580FE4AD5E857FE1CBD0F7EAD44A125E47FA1CAEB05AD';
wwv_flow_imp.g_varchar2_table(426) := '61D9FDC5FE55FC707FC1C43F1FF50F1AFED19E1CFD9EF4F99BFB37C1DA68BEB9456CA3DF5FF4CA8EF1C4B81E9BABFB1CD274C53676ED27F713F90AFF003A4FDBBBC78FF15BF6C9F897E3C998B8BBD7EEE28F77388ED488147D07975E26554EF579DF4479';
wwv_flow_imp.g_varchar2_table(427) := 'B96D153A8EDB23E308ED94462AD4509E95A1E50DDB7153C71015F4373DF8D2B14D623B69E22FEE8C55D5880E2A68D38E291B462505B7C702A74B619AD1488E78EB56520FEED052A6575B64084B100019CFA0AF84BC55ABFF006EF886EF545FB92C87676F';
wwv_flow_imp.g_varchar2_table(428) := '9070BFA015F5D7C54D7C7877C193985F6CF767ECE98EB870777E1B723F2AF896B4A6BA9F9DF1B632F561858FD9577F3DBF0FCC4A28A2B43E14FACBF646F0CFF6978E6EBC43200534EB721723F8E5F9463E801AFD2FB6832379ED5F32FEC8DE126D23E1A1';
wwv_flow_imp.g_varchar2_table(429) := 'D6665C3EA73997FE009F22FF00227F1AFAC9610B80062B96ABD4FD7386B0BEC7010EF2D7EFDBF0B1095C0F4A6AA55E685957A530458E9589EFD883CA25708393D2BF223F696F140F137C59D416060D069FB6D2323A111F5FD6BF597C5DAEDB784BC297FE';
wwv_flow_imp.g_varchar2_table(430) := '25BCFB9636EF2F1EAA3E51F9E2BF0A751BE9F53BF9B51BA3BA49DDA463EEC735D3451F0FC698AB53A7865D757F2D114A8A28ADCFCF028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28';
wwv_flow_imp.g_varchar2_table(431) := 'A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(432) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803A2F08F1E29D3BFEBE62FF00D0857E9348AAB95AFCD8F09FFC8D1A77FD7CC5FF00A10AFD2D9630F9ACA67EA3E1F7F0711EB1FC99CF5C4641CD64CCABD456ECEBC9';
wwv_flow_imp.g_varchar2_table(433) := 'C5644CA6A0FB992321D79A81E31F7AB45F24E2AB491ED18A0E59232A750148F6AFE893E1759EEF855E1AE31FF12BB5FF00D16B5FCEDDD1DA847B1AFE937E12D96EF843E172DC93A55AFF00E8B15E6665F0C4E1C42B588E6B0DA3E5158B756276F4AF4E96';
wwv_flow_imp.g_varchar2_table(434) := 'C4633587716433C8AF1CE4B9E6CF67D43567C966E729EA08AEFE6B1EB54C5865FF000AAB8347F53BF05B529F52F83DE18D4AEB97974CB627F0402BF988FF0083973E7D5FE133FF00D33D47F9A57F4BFF0002E4F2FE0C785E3FEEE9B00FFC76BF9A3FF839';
wwv_flow_imp.g_varchar2_table(435) := '586EBFF84CCBFDCD4BF9A56997FF00BC47FAE8793855FBF47F2DA1B1CD393E63CE2A162450B85E457D31ED791A16A56397F0C55D6930735971C98906EA99E5F98605345C5E962C34807DDA89A5278ED50679CD23363A530B96376E18A41C544294100F34';
wwv_flow_imp.g_varchar2_table(436) := 'ADD09B8FC8C73FA526769C9E9511931F76A167CFCA68B137263203D2A23D6A10D8033D29C0EDEB45886C56E46291632D8141271406C1E9486B7D4FE9AFFE099DFF0005F1D23F60DFD8D6D3F674F1AF82350F1B6ABA36AB772E95325E25ADAC3A75C84710';
wwv_flow_imp.g_varchar2_table(437) := 'B120BE526F308038C3D7EBDFECB9FF00073C7EC9FF00177C6967E06F8F9E13D4BE1AC9A85C2410EA9E7ADFE971EFC0533B00248973D5F0554735FC11A4C4023B556914B0C81D78AE7785A6CE2C46594277928EACFF0063C86F2CB50B68AFF4E952782745';
wwv_flow_imp.g_varchar2_table(438) := '92396360C8E8C015652382A47208E08A3760D7E1EFFC1BF5F19FC63F173FE0991E0D3E3290CF37866F350F0F5BCCC49692D2C5D5A1C93FDC593CB1EC8057ED9F99C0238AF126B966E3D8F98AB49D39383E85869189A8FCCC9A6120F35096C5499970953F';
wwv_flow_imp.g_varchar2_table(439) := '5AAED26063BD42CC43526738A0005C3AB8F63938EB81E95F977FF04EDF8DFF00B516A9F1F3E3E7ECCBFB585E5DEB17BE0AD7A1BEF0E6A9736FE525C68B7E0F9491B280AC13683EA3762BF515085E4F6AFC85FDAF6E7F698F867FF0518F807F183E0FDB6A';
wwv_flow_imp.g_varchar2_table(440) := '5ACF82FC45F6BF0878B6C2DD4C96B6F0CC4CB15DC8070863E0873D94AF7AA83B1D1422A5CD4FBAD3E47EC69489DB0718AFC06FF829A7FC115BFE1BCFF6A9F0DFC78F0DF8C61F04DAC3A30D335D96285A5BCB83039F24C414A8FF00544231638C015FBB71';
wwv_flow_imp.g_varchar2_table(441) := '4AEAC509CE38CD3E562FC1A98556B58934E52A52BC4FC9EFD943FE089FFB017ECCA2CF55FF00845CF8D35DB5C37F68F88184C0C831F32DBAE225F61CE2BF59BEC1A5D8E9E9A66956B05A5B463090C11AC51A8F655000A920C28E29F20DC3A628949C97BC';
wwv_flow_imp.g_varchar2_table(442) := '2A9565395E4CC7485227FF000ADB83EE8DBDBB56348DB5B8E31506ABAAE9DE1ED224D7F5EB9874FB0841325D5DCAB6F6EA07AC92155FD6B38AB6C27A9D46149E6ACA5A9EADC0AFC39FDA93FE0BF1FF0004F4FD99DE6D1F4AF114DF11F5E819A36D3BC2C0';
wwv_flow_imp.g_varchar2_table(443) := '4D1C6E9C624BA9310AFB63757F3C1FB517FC1CDDFB6AFC57FB4E85FB3B69FA6FC2DD1E4CAA4F6CBF6ED58A7A99E51B11BFDC5C576D2C2CE7AD8E9A397D7ADA41687F4CBFF05A9FF8282685FB057ECA3A8596993FFC57FE36B69F4CF0EDA7DD78F7AED96F';
wwv_flow_imp.g_varchar2_table(444) := '1C7511C2A7E53FC4F802BFCD019E59A769E791A5924259DDCE5998F2589F527935EA9F17FE347C57F8E3E267F1BFC61F126A5E28D5E5E1AEB53B86B897079C0DDC2AFB2802BCA6261F857A987A0A9C4F7B0B82FABAE4BDD8F285815FCABF453FE091FB6D';
wwv_flow_imp.g_varchar2_table(445) := 'BFE0A55F059BA1FF00849601F9AB57E789FBBC57E81FFC1299C7FC3C8FE0B2838FF8A9EDBF456AAAFF00C397A1D7522941BF23FD0E1B516B4D1D655FF9670647E095FE65BF11A69AFBE23788AEEE0E5E5D5B50763EED7329AFF4B79DD5BC37237FD3AB7F';
wwv_flow_imp.g_varchar2_table(446) := 'E815FE693E3E2ABE3FD7957FE8277DFF00A3E4AF2F28FB4659347DEA9F238E1104C01562350285C75A9A3F4AF64F752232A0F26A5554FA53F691C53955B1C76A0B45948FD2AD2C6AA37536DD3FBC299AEEAF6DE1AF0F5DF882F0663B48F7053FC4E7845F';
wwv_flow_imp.g_varchar2_table(447) := 'C5B03E94791752A429539559E8A2AFF71F247C74F1036A5E2C1A1C6D9874C5F2F03FE7AB60BFE5C2FE15E27562EEE66BCBA92EEE1B7492B17627B93D6ABD6E95958FC1B1D8B9627113AF2FB4FF00E1BEE0AD4D1349BAD7757B6D1AC4666BA912241EEE40';
wwv_flow_imp.g_varchar2_table(448) := '15975F5D7EC79E037F12FC446F134CA7C8D1504808FF009ED27CA9FA64FE0286EC8581C2BC4578518F567E98F84BC3969E19F0FD9787AC71E559C2912E380428033F8E2BAA48369C11F4AB76F6C463D855E100CF35C6CFDBA942308A8C765A18ED06EE7F';
wwv_flow_imp.g_varchar2_table(449) := '4A89ADD97951C56E1B72AD8A7FD9C9C60649C0F6F6A10DEE7C33FB67F8C1F43F87B69E15B66DB26AF37CE3FE9943FCB2C7F4AFCB5AFA47F6A9F1DC7E37F8B97A964DBAD34B02CA13EBE5FDE6FC5ABE6EAEB82B23F1FCFF0019F59C6CE6B65A2F90514515';
wwv_flow_imp.g_varchar2_table(450) := '478C1451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007FFFD0FF003FFA28A2800A28A280';
wwv_flow_imp.g_varchar2_table(451) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803A3F078CF8AF4D1FF4F317FE842BF4B9';
wwv_flow_imp.g_varchar2_table(452) := '980523DEBF347C21FF0023569BFF005F317FE842BF49646CAFD09ACE67EA1E1FBFDCD7F55F93285C609F978ACB9172C4135A330E3359CCD938038A83EED94D93BF4159B3B01C5694BCF159920F9B8A0E79E8664C43A953E95FD3C7C1EB34FF008535E15E';
wwv_flow_imp.g_varchar2_table(453) := '39FEC9B4FF00D16B5FCC732019CD7F535F08AD147C18F09B6383A459FF00E8A5AF2B34F86279989D82E2DF1D05644B6FBABB8BAB5CB6318ACBFB1F3815E31C773839ACFA802B3248563C9C73835DF5C58E011D3158173625D8851DA98EFA1FD157C11BB5';
wwv_flow_imp.g_varchar2_table(454) := '6F847E190BFF0040E83FF4115FCE0FFC1C9E14CFF0949EC353FF00D92BFA35F82B17D9BE11787323A69D07FE835FCD37FC1C99A8B3DC7C29C76FED2FFD92B5CB7FDE62BFAD8F328695B9BB1FCC2CBF31C0A390BB40AF4AF01FC19F8ADF10886F0A683757';
wwv_flow_imp.g_varchar2_table(455) := '519FF96AC9E5C5FF007D36057D55E1CFD81FE245FC2971E24D5B4FD2C1EB1AEEB8917FEF91B6BE96538ADCFA7C2E5B89AEB9A9D376FB91F03EF3919ABBC83BABF4A60FF827F78663933A8F89EEA63DC476E883F9D77167FB097C2854C5CDFEA2E7A7122A';
wwv_flow_imp.g_varchar2_table(456) := 'FF004A9F6D13AE1C3F8D6F58A5F347E4F39E720D3010BC9EB5FAEE9FB077C1962375DEA79F6987F856927EC03F05643CDDEABFF7FD7FF89A3DBA35FF0057319D97DFFF0000FC7A539C11C7B52B2E4D7EC8A7EC01F0580C0BAD533FF5DD7FC29FFF000EFB';
wwv_flow_imp.g_varchar2_table(457) := 'F83A7EE5C6AA3FEDBAFF00851EDE21FEADE33CBEFF00F807E36F0060554931BB9AFDAFB5FF008276FC189C7CF3EAC7FEDE147F4AB9FF000EDBF836E789F551FF006F2BFE14BEB1125F0E633CBEFF00F807E1E1049C671530519EB9AFDC583FE0995F0825';
wwv_flow_imp.g_varchar2_table(458) := '5CFDA356FF00C085FF000AD08BFE0987F0888DA6E3551FF6F2BFE14BEB312570D62FFBBF7FFC03F0B481D41A6302457EEEC7FF0004BAF849270B3EAC7FEDE93FC2A55FF8258FC2B3F2ACDAA67DEED3FC293C540AFF0057317E5F7FFC03F05FCDDA79ED5F';
wwv_flow_imp.g_varchar2_table(459) := '577ECA7FB1F7ED13FB67FC46B1F863FB3EF862F35BBCBA956396E56265B2B34E374B71391E5C688393CE71D057EA6DA7FC126BE19DD0CF9BA91FFB7C41FD2BF7E3FE0939E2FF00097FC13BBE0FF88BE076A11DECDA4EA7ABAEAF6E5A759C8964884528E0';
wwv_flow_imp.g_varchar2_table(460) := '0C2FEEE3201EF9ACEA6362A3EE6E71E2F24CC295272A51527D933F683F62DFD927C33FB14FECBBE0EFD9B7C3530BE5F0DD9ECBABCDBB3ED57933192E26C760D231DA0F21028AFA84A915F1437FC142BE0EDC47B8DBDD7E42A2B7FDBE3E0F4C70B15C7E20';
wwv_flow_imp.g_varchar2_table(461) := '579124DBE63E39E4199C9DE5459F6E2EEDBCF6A193F8B15F0FCBFB77FC284FB90CE7F2A6AFEDEDF0B4FF00CBB4DF98A9B07FAB998FFCF967DB8C840E691723AF3C715F104DFB7A7C300876DACDF98AE7EEBFE0A0DF0D6D8716339C7FB428B16B86B327FF';
wwv_flow_imp.g_varchar2_table(462) := '002E59F7BCCDF2E7A57CEBFB4C6A5F17F40FD9FBC6DAEFC0411378CACB45BCB9D19274F3637BB813CC4564E036769017A138AF9BEE7FE0A2DF0D14E3FB3EE3FEFA15D1787FFE0A0DF0AAED834B613E4104723B52E5D4BFF57332A7EF7B17F81D1FFC1337';
wwv_flow_imp.g_varchar2_table(463) := 'F69DD63F6D2FD8B3C1DFB4078B2086D7C437B14B67AD4102EC8E2D46CDCC536D4FE00C46E0BD81AFB5EF3F7470457E0AFF00C13CBC6DA47EC6DF127E28F81E4265F869E2CD72E7C45A284F9AE6CE7B8C6E8760C008578FA8CF7AF74F8EDFF051CF895243';
wwv_flow_imp.g_varchar2_table(464) := '3E99F02BC130C6FD12FF0056B856C7FB420438FC188AD2708DED136970C63E78871A74FDDD1A77496BD3E5D8FD78B4BA8FCA799D82C510CBB9C2A201DCB1C281F535F993FB557FC1653FE09E3FB25B4FA4F8E7C7D6DAEEB50654E8FE1CC6A7781876631F';
wwv_flow_imp.g_varchar2_table(465) := 'EE907B96E2BF9C0FDA96DFF6CAFDA9AEE683E32FC45F104BA5CBC7F6469D7C9A7E9EABFDD10C00647FBCC6BF3E53FE0977E1568F2A2F973D96EA303F90ADE951825EFB3D4A7C098BDE528FDFFF0000FD18FDA4FF00E0E8EF8B5E2659346FD927C0765E14';
wwv_flow_imp.g_varchar2_table(466) := '84EE51AA6BEC351BB23F859204DB121C7624D7F3B9FB477ED9BFB52FED53AB4BAAFC7FF1DEB1E26F35B77D9AE6E185A27B25BA6D8801DBE5AFD19B4FF8264F82601B66FED2FF0080DD27F85437BFF04D2F87F18CB1D507FDBCA1FE95DB07461F0A3D5A5C';
wwv_flow_imp.g_varchar2_table(467) := '235A9C6D151BFA9F8910272117A0E800C01F4157C86033FA57EC71FF0082777C2DB2F9EE64D563FACCB8FE558BA87EC1BF08D4158AFB538CFF00D7453FD2B7FACC0EAA7C338B8C7A7DE7E3E5C48385F6A744C40C57E9DEA1FF0004F7F06CEC5B4FF125F4';
wwv_flow_imp.g_varchar2_table(468) := '07B0785241FCC5705AEFFC13EBC77668D2F85F5DB1BE503E549D5A073F8F2B55EDA272BC8B1C9DDD3FB9A3E0392760BF2F18AFBB7FE094F3BBFF00C149FE0AE0FF00CCCF6FFC9ABE67F1EFC00F8D3F0FB33788B40B816EA3FD7DBE278B1F54E9F957D4DF';
wwv_flow_imp.g_varchar2_table(469) := 'F0494B4127FC14AFE0AEEE31E28B6047A1C352ACD3A52B763C3C752A90F76516BD743FD07E6674F0AB8039168DFF00A057F9ABFC4023FE1616BC3BFF0069DEFF00E8F7AFF4CFD4ADE087C27306C0FF00446FFD02BFCCAFE20BA3FC43D79D3FE8277BFF00';
wwv_flow_imp.g_varchar2_table(470) := 'A39EBCCCA15B988C9E5773F91CFC5B7A1A981E768AAF1B01CE054DBB8C0AF60F7D1264E702ACA0F94556538AB2A0EDA46891A76CA0257CBFF1E7C66F757B17842C9C88ADF12CE0746908F947FC041FD7DABE85D635FB4F0E68F71ACDF60476E85B1D32DF';
wwv_flow_imp.g_varchar2_table(471) := 'C2A3FDE3802BF3EF52D42EB55D426D4AF5B74B3BB3B1F76ABA6B5B9F19C6B99FB2A11C1C1EB2D5FA2FF3FD0A3451456C7E5E28193815FB55FB2DFC381E07F84D62F711EDBBD53FD326C8E71201E58FC131C7BD7E5BFC04F87727C4FF008A7A5F8588FF00';
wwv_flow_imp.g_varchar2_table(472) := '463279D727A6D822F99BE99FBA3DC8AFDF98AD1563C222AA8180AA30001D001ED58D57D0FB6E0FC15E53C5496DA23122B5C638A9BC955ED5B2B0530C25BE41DAB9EC7E84B632C468DF78579A7C5FF195B7C3AF873AAF8B66215A085921CF433480AA0FCF';
wwv_flow_imp.g_varchar2_table(473) := '9FC2BD956CF239AFCB5FDBCBE27A5E6AB65F0B34A7FDDD962E6F31DE561F229FA2F3ED9AAA71BB3C9CEF1CB0B849D4EBB2F53F3B2E2692E277B894E59C9627DCD434515D87E3A14514500145145001451450014514500145145001451450014514500145';
wwv_flow_imp.g_varchar2_table(474) := '1450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007FFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(475) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803A5F068CF8B74C1FF4F317FE842BF47E421495F7AFCDEF0836CF1569ADE97317FE842BF47A73C9FA9ACE67E9';
wwv_flow_imp.g_varchar2_table(476) := 'FC01FC1AFEABF22ACDB4D673B0EF53CC7903B567CEC31B2B33EEE4EC57739638E9549C71B855A6C0AA923057E29DCE79159C614FD2BFAB1F83F196F82FE1307FE80F67FF00A296BF947B890E3F035FD627C148BCCF829E1123FE80D65FFA296BC9CD3E18';
wwv_flow_imp.g_varchar2_table(477) := '9E6E24DA9ED09623B567CD6A1315DC35B01585790578A701CA496FBBE9509D3401BC0ED5A3318EDB7492908AA0924F00015F247C52FDA32CD44BA0F84240B12E564B9F5F64F6F7ADA8D29547689D983C0D5C4CF929EDDFA23F75FC4DFB6AFC1CFD9F7E18';
wwv_flow_imp.g_varchar2_table(478) := '683A0EA939D5F5DFECD836E9B66C0B21D9C79AFD231EDD7DABF12BF6A4F8EEFF00B52F8B74AF14FC45D2F4F55D00CDFD9B0AC7B85B8988DDCB7DE3C0E48E2BE05D6FE24032BBC2DB9C9C93EF5C35EF8FF51BAE0B6057AD43051A6F996E7D4E0728C26175';
wwv_flow_imp.g_varchar2_table(479) := '4B9A5DDFE88FB397C71A55843E5971B57803B0FC3A5721AAFC61D3AD81488E715F1BDC7896EDF93213ED5CF4FAAB48DCB66BA95047B5F5E925647D6F27C5F0D978D7E94CFF0085D13C406DC57C8E35331F01AA093576F5A7ECD19FD665DCFB08FC70B94E';
wwv_flow_imp.g_varchar2_table(480) := '8141FA539BE3CEAA9C21515F1936ACDD37537FB6A4CF5E9D293A7D89FACCBB9F65B7C7ED641055C53A3F8FFAC96FBE2BE2EFED86241F4A51AC30A3905F599F73EE8B7FDA1F58886E561C5595FDA475C538C8AF8406B4E3DAABB6B326721A8549760FAD4B';
wwv_flow_imp.g_varchar2_table(481) := 'B9F7CFFC34FEBD1B6108E28FF86A8F11A371818AF804EB529E87BD27F6C49D09A7EC63D83EB53EE7E8227ED61E268FEEEDAB03F6B6F1486E768FE95F9EABAB3E383C52FF006B3AE39A5EC23D87F5A9F73F496CBF6C2F14C032BB454F75FB6278B24E4B0F';
wwv_flow_imp.g_varchar2_table(482) := 'C2BF353FB6E55E11B8A47D7255E734961E3D85F5997467E91C5FB6378B530377EB52FF00C36478C55B2AC07E35F9AC35B97239A9E3D624F5A7EC102C44BB9FA4DFF0D9DE36380587140FDB37C699CEE02BF387FB5D97041FC2A16D65F18CD2F6085F5892';
wwv_flow_imp.g_varchar2_table(483) := 'EA7E95AFED8DE307EAF8FC6A393F6B9F14B9C33FEB5F9AEBAD498E1BA548BE209F270DC51F57896B132EE7E8A4BFB56789587DE1F9D5EB4FDAEBC5364328C057E712EB921EA690EB92AF20D2F6111FD6656DCFD2D7FDB47C66B16165AC83FB64F8C47258';
wwv_flow_imp.g_varchar2_table(484) := '57E709D6A5C001A98DAC3AF19AA5868F627EB2FA1FA1777FB5CF8A2E7EFE2B3D7F6AAF1486DBB8002BE054D55C9183537F6A3AF534FD847B07D6A7DCFBF47ED55E24C751FCAAA5CFED4BE2493F8857C1DFDACFD8D34EAAEBC034BD847B0BEB72EE7DC0FF';
wwv_flow_imp.g_varchar2_table(485) := '00B486BB727F7E738ED5037C79BB987EF114D7C4C9ABB81906AE26AE54F5A7EC62BA0FEB73EE7DA56DF1B23271246326BA4B4F8C564E0095401ED5F070D572739A53AC4A48F2DB0052F6312D632696E7E87D8FC42D16EA41FBCD99F4AEBBE1BCDF0E7C09';
wwv_flow_imp.g_varchar2_table(486) := 'F1A3C31F1FF45D1AC9FC45E14BF8F51B4940F283CB1F41204C065FC335F9956DE23BC81F2921E2BB9D27E21EA36C361724512A5A58CE7563563C95629A3FAF9F861FF050EF849F18B49FF84575B90786B5C9A168D6DEE1B36F33EC3C452F4E7B2B60D7F0';
wwv_flow_imp.g_varchar2_table(487) := '6DE330C7C73ADBFF00D44AF7FF0047BD7E8AE91F11E39D952E9BAD72DF113E06F857E21DB49E22F0594B3D5C82CF1F48A73EFF00DD6F7E86B2C3D15464DAD99E17F60D3849D4C2EDDBFC8FCF856238153E78E2A7D5EC6EB45D425D335189A0B8818A3C6E';
wwv_flow_imp.g_varchar2_table(488) := '30548AA28F5DC71B567CA5D8F27AF15A118CAD66C6091F376AC9F1478A62F08F87A6D6E401987EEE153FC52B0E07D06327D852B5CCEAE26187A72AB51DA291E19F1D3C50F3EA89E11B57FDDDA61E7C77948E07FC041FCFE95F3FD58BBBA9EFAEA4BCBA62';
wwv_flow_imp.g_varchar2_table(489) := 'F24AC5D98F524F24D57AE88AB2B1F886638E9E2F113C44FAFE0BA20A28AF4FF839F0D750F8B5F1174DF03E9E760BA93F7B263FD5C2BCBB7E0A38F7A672D3A6E72508AD5E87E92FEC19F09DB44F065DFC48D4A3C5C6B07CAB7E395B688FFECEDFA28AFD06';
wwv_flow_imp.g_varchar2_table(490) := '587F82AD681E18D3FC3DA2DAE87A5C622B7B489628D0745540140FC856A1B320FCBC571CA5767EC396E1161B0F0A11E8BF13196D76F0454EBA7E3E6C56C456A73E957042A062A0F42F63CC7C75E25D33C01E0ED47C5FAB90B6DA7C0D2B7B91F747FC09B0';
wwv_flow_imp.g_varchar2_table(491) := '2BF9C5F17789B52F19F89AFBC55AC36FB9BF99A673EEC7FA57E9D7FC143FE2DC705BD8FC1DD1A5F9DF1777E075007FAA4E3D7EF11F4AFCA3AEAA31B2B9F9A715661EDB10A845FBB0FCFF00E06C1451456A7CB05145140051451400514514005145140051';
wwv_flow_imp.g_varchar2_table(492) := '4514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(493) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28037BC2DC78974FF00FAF88FFF004215FA313BE1CFA64D7E73785FFE464D3FFEBE';
wwv_flow_imp.g_varchar2_table(494) := '22FF00D0857E8BCBD5947A9ACAA1FA6F007F06BFAAFC995A4C9359D39F9B68AB523EDE0D5195FBF159A3EEA45576C0C77AA123D589BA71D6A83B28E0D51CF365699F21BE95FD727C0EB57FF851BE0E63D3FB16CBFF00452D7F22339F94E3BD7F631F022D';
wwv_flow_imp.g_varchar2_table(495) := '213F00FC18F8EBA1D89FFC84B5E566BF0C4F2B12CD59136FD2A81B6597823E95D05E5BE33C715F027ED95F1FA4F86BE1B5F87FE1C976EAFAC467CC753CC16A78247A33F41E82BC9A54DD4928448C3D0956A8A9C4F12FDA8FF68AB3BCBF9FC05E0A9B7DA5';
wwv_flow_imp.g_varchar2_table(496) := 'B929733C67895C7F0823F847EB5F9F97DE23BCBA73E6BF1E83A561DC5FA91C1AE7AEAE0EECE6BE8E8518D38F2A3ECE95385082A74F647412EA248C03551B5061C1AE61AE9FB546F72C6B6B20F687472DF16F6AA46E30D9CD6319F1C535AE7B0140B98D93';
wwv_flow_imp.g_varchar2_table(497) := '73C633545EEB07AFB5663DC7A9C55792E14F1E94B41739B1F693DCD34CFB7BD61F9C41A719D4F3E94EC2E7354DD639CD2FDACF5CD6135C6062A1371814590B9CDF376E4D42D74CD585F6820D2894F73411CE6F8B9618C54C261D4D73BF68C53D6E4F7342';
wwv_flow_imp.g_varchar2_table(498) := '1FB43A0337A5466E78C1AC5FB47BD4067279E94C3DA1BBF6825BE94BF68C9CE78AC059D8F7A5597D4F4A05CE6F89BD2A45BA0A6B9E5B820537ED3DA82B9CEA05E9270B4A6E09E4572E972C0D4FF6B23E53407B436BED0CA3AE29C2E171B8573AD39CE697';
wwv_flow_imp.g_varchar2_table(499) := 'ED24502F68747F6B1DA9AD72E4573DF6AC1005385C127E94AC3F686D79EF9F98D1F68239AC333923AD446E0F6ED4C9E73A75BBF4C0A7FDAF3DEB98FB4F3CD3D6E3D4E290BDA9D2ADE30E734E1725FA1AE744D85DB4F49F18C531F39D17DA4AF008A77DA8';
wwv_flow_imp.g_varchar2_table(500) := 'D73C6EB8F4C502E0F4A07CE7442E88E3B51F6C28C7D2B9EFB4353FCFED5361A99D125D67DAB423BD03BD7182E769AB11DD5162A35353BFB6D44820E715DC68BE31BED2981864FC2BC5A3BC3C027A568C576C3241A394DE356DB1E9BF12744D2FE2BE99F6';
wwv_flow_imp.g_varchar2_table(501) := 'EB70B06B96CBFBB7E82751FC0DFF00B29EDD2BE3FF00B33DBB98E652ACA4A90460823B57D1765A9490B0911B06B90F885A7C378C3C4B68A033E16E147AF40FFD0D25A6870E328A97EF63B9E5ABE5A4659FA28C9F602BE38F891E303E2AD708B463F62B6C';
wwv_flow_imp.g_varchar2_table(502) := 'A400F7F56FF817F2C57A9FC5AF1936996A7C33A73E26B85CCC54FDD8CFF0FB6EEE3FBBF5AF9A2B7847A9F92F16E71ED67F53A4FDD8EFEBDBE5FD6C145145687C4857ED37FC13EBE0B8F0D781AE3E27EB108FB66B7F25B6E1F325AC67B7A798DFA28AFCDC';
wwv_flow_imp.g_varchar2_table(503) := 'FD997E09DFFC76F8AD65E128C15B083FD26FE51FC16F191903DD8E157DCD7F4A5A6F87ACF49B1874DD3225820811638E3418554418000F40062B1AB2D2C7D7F0AE5FCD51E2A6B48E8BD7FE019621CAEDC74A4FB264F4ADF36657A5396D4EEC56163EF798';
wwv_flow_imp.g_varchar2_table(504) := 'C15B3CB6315E77F173C79A3FC22F00EA1E3AD771E5D9A7CA9FDF90F089F89FD2BDBA2B305B18FCABF0E7FE0A1FF1DD3C63E375F84DE1C983E9BA13E6E590FCB25D74238EA231C7D735708DDD8F3337CC56130CE7F6B65FD791F0178DFC61AD78FF00C577';
wwv_flow_imp.g_varchar2_table(505) := 'DE30F1049E65DDFCAD2B9EC33D00F603815CAD145751F93CA4E4EEC28A28A0414514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001';
wwv_flow_imp.g_varchar2_table(506) := '4514500145145001451450014514500145145007FFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(507) := '800A28A2800A28A2800A28A2800A28A2803A0F098CF89F4F1FF4F11FFE842BF44E63C9FA9AFCEFF07FFC8D5A6FFD7CC5FF00A10AFD0CB9FBC547A9ACAA743F4EE01FE0D7F55F9333EE38ACB91C0E95A571927E82B2A4F5A83EDA4CAD231CE0D557C77A9D';
wwv_flow_imp.g_varchar2_table(508) := '8375F5AAC4F341CECAEF1EE5C0F4AFEC53E024AABFB3D782437FD00EC7FF00452D7F1E7BD02F4EC6BFB11F827003F003C1214600D0AC7FF452D7959A7C113CDC52B58DAD7B58B0D1F4DB9D57536D96D6913CD2B0ED1C6A59BF415FCCCFC5AF895A87C53F';
wwv_flow_imp.g_varchar2_table(509) := '887AA78F2F8E0DF4C4C69DA385788D07FBAB815FB13FF0505F1FCFE06F80979A6D9B14B8D76E22B052A70550E5DFF02176FE35F810B7A15368A795D1B41D4F91EA6510518CAA7C8D89AF1C9DA2AA9B962306B224B862DC533ED0D5E99EB731A6F362A133';
wwv_flow_imp.g_varchar2_table(510) := '8EF59ED3E783504938E01A664E6697DA7D2A26B838C77AC937396FA54525C85393485CE6ABCDD8545E7601CD650BA5CF1511B8268B11ED0D6F3BBD2ACC3181591E701D3A52ADC718A62750D26900FBB55DA5C0CD5033739A61909E169589F6A5FDE4907A';
wwv_flow_imp.g_varchar2_table(511) := '530CD8183D056734B83F4AAED367A53B0B9CD54973D2A71310307B56279A29BE79C75A0154370CF93F4A3CE0C6B0C494AB2E38340B9CDDF3B1D3B533CD1D73598B38DBB4D35A6EC29A13A86A89C29C668F3C37B562F9F8FA537CD1CD217B53684E770CD3';
wwv_flow_imp.g_varchar2_table(512) := '84E4375AC2FB41C506E3BB0A760F68745F68279CD209C679AC25B82384A709CD20F686E895319068371D013589F6838A5171BA81FB435C4FD81A46938CE7A564F9DB4530CF83CD02F6A6C79E78029E2619C9158A93A91CF14E371E9D0501CE6F472F7ED4';
wwv_flow_imp.g_varchar2_table(513) := 'F3718FBB584B73DC5305C927AD057B437FED39E38A7ACD8AE796E368C9A9D271B680550DD12734F128CE0D62A5C6D5A3CFC8CD05AA86E6F07A76A50E47358A26ED56125CD068A46DA5C126AF453E4E0573EB281C0A9E199B34B42D4CEBA272A306B86F89';
wwv_flow_imp.g_varchar2_table(514) := 'DF11AC7C05E1C79E6459E7BA568A185BA31231938C70BFFD6AD1D5BC4361E1CD226D735662B6F6E32C40F5E807B9E82BF3CBC73E31BFF1B78826D66F09084ED863CF0918E83FC69C237DF63E5F8A78856068FB2A4FF7B25A792EFF00E5FF0000E62F2F2E';
wwv_flow_imp.g_varchar2_table(515) := '750BA7BDBB62F24877313DC9AAB4515D07E30DDF56152C104D7332DBDBA9777215554649278000A8ABF55BFE09C5FB2E7FC26DAE8F8E5E33B7CE97A5CA534D8D87135D2757C7F762EDEAFF004A4DD91D382C24F135634A1FF0C8FBC7F630FD9BD3E057C3';
wwv_flow_imp.g_varchar2_table(516) := '18DF598D7FB7F58D9737CD8E63E3E4873FF4CC1E7FDA27D057D8FF00643F72BA98EC10A018F6AB3F61DB8C0C5723773F55C352850A51A54F6471434E0074A67D8086C115DC259023691C5727E36F12F873E1EF85AF7C67E2DB8169A769F19966908CE147';
wwv_flow_imp.g_varchar2_table(517) := 'A0EE4F403B9A116EA24AEF647C5BFB69FED049F003E19793A2B635FD6C3C16201E6218C3CDFF0000E8BFED7D2BF9C3B8B89AEE77B9B962F2484B33372493DCD7BA7ED23F1C359F8FDF14EFBC73A8964B5CF936301E90DB27DD5C7A9EA7DCD782D7542364';
wwv_flow_imp.g_varchar2_table(518) := '7E679CE62F175EEBE05A20A28A2A8F2428A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00';
wwv_flow_imp.g_varchar2_table(519) := '28A28A0028A28A00FFD4FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(520) := '800A28A2803A2F089C78A74E3FF4F117FE842BF426461B9BEA6BF3D3C29FF233E9FF00F5F117FE842BF4127E2438E993594CFD2F811DA8D6F55F914E566E9549DBE5F9AACCCCA7A5512DF3671507DAB22933D7D2A8BF03E6EB56A46C0C5529980C81418C';
wwv_flow_imp.g_varchar2_table(521) := '8CEB898C6A76FA1AFEC97F67BB8175FB3DF81CE739D0AC7FF452D7F19D76C5A261EC6BFB16FD9C59A1F805E08C718D0AC463FED90AF2B365EE44F32BEA7E647FC156F52DBAA7843C348DC2C77574CBDB9608BF960D7E3E4AC55B1DABF55FFE0AAD745BE2';
wwv_flow_imp.g_varchar2_table(522) := '8F85E3238FEC8908FF00BFEF5F9353CD97C5756055A844F730B68E1E162E89BB0350B4A0D6699F6D42D377AEB29D4E86A2CA2A0925CD66BCDDC542D2EEE7D2821CCB6CE71906ABBCBC73CD5732122A17739A6912E65CF3FB8A4F378AA01FD2A169B1C31A';
wwv_flow_imp.g_varchar2_table(523) := '7621CCD513719F4A3CC3596650385A3CD3485CC69F980D377E7A76ACA69871409BB502E7340CA3EE9ED4CDC3BD67B4F8A3CDCF38A42E72F061FC349E66C1CD5133631815199FBD30E7347CE50697CC1806B28CD834DF3CE314589533616638E3A51E69F5';
wwv_flow_imp.g_varchar2_table(524) := 'AC7F37A0A71931D3B504FB4340C98EF4D1203DF1540BE4E5A981B070280E735778C75A63B9C819AA5E701C62A132E5A841ED0D747527683D2A6DF819CF4AC559477A7F9B9E0F6A2C353353CC63F4A50EC06056679DDA9BE69CE0134D681CE6979AC29A64';
wwv_flow_imp.g_varchar2_table(525) := '359DBC8FBD4D32E0F14C5CE6AF9BCE6A41211590B22F6A7F9D8F96907B4353CE0A05219075AC9F39B3819A53367BF4A2D62BDA1AEB273CD58594773588B3F14F33A83523533784BDB14E32803935809727800D58594918A0BE736524E464D5A8DF07AD62';
wwv_flow_imp.g_varchar2_table(526) := 'ACBEB56166C7038A0D2333A05604FD2A47BA82D2DDEE2E5C24718DCCC7A002B2E17DDF77A9ED5F33FC57F8971EAAADE17F0FBE6D94FEFE61FF002D587F0AFF00B03D7F88FB755185D9C19C6754B0143DA4BE2E8BBFFC039EF8ABF11A4F19EA7F62D31DD7';
wwv_flow_imp.g_varchar2_table(527) := '4CB73FBB53C6F61C6F23F97A0AF24A28AE84ADB1F8B62F1553135655AABBC985145755E0AF06788BE2078A2C7C1DE14B66BABFD42558618D7B93EBE807527B0A66118B7A23DA3F65AFD9D3C47FB4A7C4FB7F06E95FB8D3E0C4FA8DD91F2C16E0F38F576F';
wwv_flow_imp.g_varchar2_table(528) := 'BA83B9F615FD53F84FC07A17827C3B65E14F0C5AA59E9F6112C304318C2A228E9EFEA4F73CD793FEC8FF00B34E85FB36FC3087C276456E752BA227D46E82E0CB3E3181DF627DD4F6C9EF5F5A4560194715CD395D9FA1E4D97AC252BC97BEF7F2F23928AC';
wwv_flow_imp.g_varchar2_table(529) := '36F418C5583687AE2BAB36240381C62ABBDA0C0ED599EBF31CA4D6F0C111964C000649ED815FCDAFEDF9FB5E4FF1B3C5CFF0EBC0D7122785B4790A920E16F2E10E0C840FE05E880FD6BECEFF0082947ED9907876D2E3F67DF85B787FB4661B358BA85B1E';
wwv_flow_imp.g_varchar2_table(530) := '4C647FA8523F89BF8F1D071EB8FC13ADE9C3AB3E3B3ECD39BFD9A93D3AFF0090514515B1F2A14514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514';
wwv_flow_imp.g_varchar2_table(531) := '50014514500145145001451450014514500145145001451450014514500145145007FFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(532) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803A0F0A7FC8CFA7FF00D7C45FFA10AFD04BAC0723DEBF3F7C2233E29D387FD3C47FFA10AFBF276F9C8359C8FD23819FEE2B7AAFC8A528DD544F0368AB5260022A9BE719ACCF';
wwv_flow_imp.g_varchar2_table(533) := 'B77B14E4201CD5266054B55897A7154E4C2E71DAA8E69155E3F3236CFA1AFEC77F67EB53FF000CF9E086FF00A8158FFE8A5AFE3932769EC315FD95FC08658FF676F04EDE9FD8565FFA28578F9B7C3138AB6C7E39FF00C15763921F881E13D41BFD5BE9D3';
wwv_flow_imp.g_varchar2_table(534) := '443EA92927F9D7E47CD70BD56BF6B3FE0AC3E1C9EF7C03E1DF1A5BAE574CBF96DE53E8B7280AFE198CD7E1A2CE5BAF4AEBC06B4227650ADFBB51348CB9A6196AA7980F4A8CC98AEB34722E7984F5A69720722A9993BD31E66078A62E72E990557793D2A9';
wwv_flow_imp.g_varchar2_table(535) := '1988FAD26F14D11CE5BF32A067CF14C2CA2A277CE31D28B8B9C9FCC1D074A67984F7E95559C8E9511723E9488E734438EF51B4833C76AA224E2A3F30E69D89E72E19C6EC53BCC2B822B3B7739A619981DB4C9E735D6527AF6A84CB54564C1E698D2E2817';
wwv_flow_imp.g_varchar2_table(536) := '397839CE29BE60AA3E6F39ED48C4E73DA8B0B9CD11203D2944800F7ACDDF83B852EF18CE28B0731A424C9A69902F159E246FCA8DE0F278A5617358BED20E94D12AE3154B3C71406F4A2C2E72F8734E327E959A25C714866607140299ACAE40F968DF9359';
wwv_flow_imp.g_varchar2_table(537) := '6276EF4E1360F34245739A7B877A8CB0E0556F33919A6331CED14EC2E72D09429E6A4F3148E0D671215680E4702817317C3F34BB88154FCC07814E5738DB416A65D5908EB4D3211558311DF14BBFB0A91F316D5F9AB092156C56786EE2A75618A0D14CDA';
wwv_flow_imp.g_varchar2_table(538) := '5700E054CACCEE1231B998E001542D91A76D910DC7DBD07F85789FC40F89221DFA0F8566CE4149EE53BFAA467FBBEADDFB71D44AE70E679AD1C152E79EFD17713E25FC4698B4BE17F0FCB88FEE5C4A87EF7AA291FC3EBEBD3A578251456C958FCA31D8EA';
wwv_flow_imp.g_varchar2_table(539) := 'B8BAAEAD67AFE4BB20A28A50093814CE32DE9DA7DF6AB7F0E99A642D717170EB1C5146BB99DD8E02803A927802BFA79FD833F61BB2FD9FBC271F8E3C796E92F8C3538C197233F62898710A7FB5FF003D0FFC07A0E7CB3FE097FF00B063F83ED2DFF686F8';
wwv_flow_imp.g_varchar2_table(540) := 'B3678D5EE503691692AFFC7A46E3FD7303FF002D187DCFEE0E7A918FDB3FEC9C638E3A561527D11F6192658A9A55EB2D7A2EC71B6BA7671C715AAB6898E056F2D9796BC0A7476FFDE18AC19F4AA5D4E765B408BBABF22FFE0A11FB7A45F042DA5F843F09';
wwv_flow_imp.g_varchar2_table(541) := '67497C57729FE957230CBA7C6E38E3A79CC3A0FE11C9ED5E99FF00050DFDBDF46FD9DB4597E187C359E3BAF1B5E47F315C3269D1B0E1DFB79847DC4EDD4F1807F971D5755D4B5CD4A7D67599DEEAEEEA469669A56DCEEEC724927A935BD387567CDE6F9C';
wwv_flow_imp.g_varchar2_table(542) := '7B34E8517EF757DBC886FAFAF353BC9750D46569E79D8BC9239DCCCCDC9249EE6AAD1456E7C70514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(543) := '51400514514005145140051451400514514005145140051451400514514005145140051451401FFFD6FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(544) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803A2F089DBE29D38FA5C47FFA10AFBDAE0E5CFD6BE07F0A7FC8CDA7FF00D7C47FFA10AFBDA52727DAB399FA47037F06B7AAFC8A727AD5491C62A690139C55163C';
wwv_flow_imp.g_varchar2_table(545) := '106B33ED5B2063501008F7A7B103A8A8B3B0714CE7914A6DA8A40F4AFEC3FE05DF67F67AF0444BCFFC48EC7FF450AFE3B2EB98D80EB835FD817C075CFC04F04AF61A1D88FF00C84B5E466DF044E3A9ABB1E7DFB447C28B7F8D5F0BF5BF87531549751B72';
wwv_flow_imp.g_varchar2_table(546) := '2DE461C473A7CD137B7CC003EC4D7F2C7AB787F54F0D6AB75A06B70B5BDE58CCF04F130C1478CED20FD315FD88DD42AB2EFEC2BF2E7F6EAFD8BEF3E26C927C60F8476CADAE05FF0089858AE14DDAA0E1D3B79A00C11FC63DFAE19762BD9FB92D828CE319';
wwv_flow_imp.g_varchar2_table(547) := 'DA5B1F836CC53E5A80C83A0ABDAAD95D699792D96A113413C0C5248A45DAC8C38C153C83ED5CE3DC0DD815EEA3A672B1A2D2B0E0F15134DCF1CD54F309A8B7E5B02A918B9977CCDFC1A909C7154E36CFE14E7946322815F4276947434CF38F4C71550C9D';
wwv_flow_imp.g_varchar2_table(548) := 'E915B3C53D89B9699D40CD57691718A438E82ABB305A9173123498E07E142C83A0EB55FCCC8C76A5078FA55233E6B964B741D2A26EB8A8DA4C74A60724E4D2D47744BD299FCA98CE453778A68872242DDC54A0E401558E318A72FCA7140730F25B7519C7';
wwv_flow_imp.g_varchar2_table(549) := '7A43F30A85B238C52B8D32C6ECF5A518EF557CCD9C53D4F1C520E645CC8155C939A0B1C62A276DA7A53B13726046DCD37EE9AADBCE6901DDD2841CC8B4AC7A7A53FCC2319AA886A61814029167CDE3D29A643DB8AAE588E829A49E33C503E62C0938C1A4';
wwv_flow_imp.g_varchar2_table(550) := 'DCC3A543BBA63B534B0CE45342B97379C014F126391547CCFCA9C181E0503E634C367047E54B8C74155533B3DEA65393526C9E858439E94E9278E081EE2760A918DCCCDC2A8F527B555BABCB3D26C5B55D5A4F22D812A1C8C9661FC283F88FD381DF15F3';
wwv_flow_imp.g_varchar2_table(551) := 'C78BFC717DE256FB1419B7B08DB29083D4FF0079C8EA7F41D0538C6E78F9A6774B070E55ACFA2EDEA6D78CFE225C6A465D23C3F23C562E363B7DD69BD73E8BFECFE7E83CAE8A2B54AC7E6F89C554C454752ABBB0A28A960826B9956DEDD0BBB90AAAA324';
wwv_flow_imp.g_varchar2_table(552) := '93C0000A6738D4479184718C93C002BFA19FF82767FC12F66B54B0F8F1FB45D962660B71A568B30FB83AACD70A7BF748FB756EC2BD13FE0983FF0004BB6F0DC569FB44FED1FA683A9712E8DA35C2645BF713DC21FE3FF9E719FBBD5B9C0AFE805748C0C9';
wwv_flow_imp.g_varchar2_table(553) := '1CF7AC273E88FA8CA7294AD5AB2F4479B5868D15AA08D3E551D056A0D2F70E0576874BC745FA5656B179A4F86F4C9B59D7AE62B2B3B64324B34CC123445EA589C000563A9F49267252E99B3A8AFC52FDBE7FE0A71A17C214BBF849F002E21D47C53F3437';
wwv_flow_imp.g_varchar2_table(554) := '7A82E24B7D3FB109FC2F37FE3A9DF9E0783FFC140FFE0AD173E2AFB6FC1BFD962E9EDB4C3BA0BED797E596E074296DDD13D64FBC7F8703AFE043333B1773927A935B53A7D59F3798E7364E961DFCFF00C8D2D6B5AD5FC47ABDCEBDAF5CC9797B79234B34';
wwv_flow_imp.g_varchar2_table(555) := 'F3317791DB92589EA4D65D1456E7CBB6145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500';
wwv_flow_imp.g_varchar2_table(556) := '14514500145145001451450014514500145145007FFFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(557) := 'A2800A28A2800A28A2800AEB1BC38F71E125F13D972B0CBE44EBDD73CAB7D0F4AE4EBDB3E0D5C58DEDCEA1E10D5006875283807FBC9E9E871499DB97D08D6ACA83D39B45EBD3F1D0F13A2B7FC4DE1FBBF0C6B73E8D783E689BE53D997B11F515814CE5A9';
wwv_flow_imp.g_varchar2_table(558) := '4E509384959AD0E83C2876F89B4F3FF4F11FFE842BEF69C1527EB5F027868EDF10D89F49E3FE62BEFA9BE62463A1ACE67E89C0DFC1ACBCD7E451986462B365DD9ABF367BD51720FCC6B33ED194E563BB8AACC78DAB5664E4D54618ED41CD365493A118ED';
wwv_flow_imp.g_varchar2_table(559) := '5FD95FC0BB11FF000CFDE0A971FF00303B1FFD14B5FC6D48876FCBE95FD9B7C0D7C7ECF5E0A50303FB0EC7FF00452D7939AFC3138EA6889F518F6B122B90BDBA9205256BBAD44292735C06A516E629D2BC6465B9F24FC6EFD9D3E12FC6D8E497C67A520B';
wwv_flow_imp.g_varchar2_table(560) := 'D65DA2FED808AE971FED81CFD18115F9E3E28FF8263DB2DC34FE13F15B4717F0C7796DBDBFEFB4651FF8ED7ECA5E5B0E7B57277D013902BAE9E2AA4348B29C923F11AE3FE09D1F10E27217C41A7103FD8905553FF04F0F882393AF69FF00F7C49FE15FB2';
wwv_flow_imp.g_varchar2_table(561) := 'F7560305BA62B9AB98DD7A74ADBEBF5BBFE042936CFC02FDA1FE095E7ECD7A369DAD78BAFE3BD4D4AE24B68D6D10E55A350C49DC47182318AF925BE267848F016EBFEF85FF00E2ABF4E3FE0AB6A13C03E121EBA9DD9FFC851D7E2257B5847ED29294B73E';
wwv_flow_imp.g_varchar2_table(562) := '4738CEF1587C4CA9536ACADD3C8FA03FE165F854636ADD7FDF0BFF00C55467E2778701C247718FF757FC6BC0E8AEAE44795FEB263BF997DC8F771F13B413D629FF00EF95FF001A43F123C38DD56E07FC017FF8AAF09A28E441FEB1E3BF997DC8F71FF858';
wwv_flow_imp.g_varchar2_table(563) := 'BE1D1F752E3FEF95FF00E2A9E9F127C3E0E5927E3FD85FFE2ABC2E8A3910BFD62C6FF32FB91EE4DF123C3FDA39FF00EF95FF00E2A85F893A001C473FFDF2BFFC55786D1472A0FF0058B1BFCCBEE47B8B7C47F0F1FF009673FE4BFE351FFC2C5D073C473F';
wwv_flow_imp.g_varchar2_table(564) := 'FDF2BFE35E25451CA85FEB0E37F997DC8F705F891A103FEAE7FF00BE57FC683F12742CE7CB9BFEF95FF1AF0FA28E541FEB0E37F997DC8F705F899A22FF00CB19BF25FF001A67FC2C8D0CF58A61F80FF1AF12A28E441FEB0E37F997DC8F6A1F11B431FF00';
wwv_flow_imp.g_varchar2_table(565) := '2CA6FC97FC6A45F893A18FF96537E4BFE35E23451CA85FEB0637F997DC8F6F3F12F45C604337E4BFE34CFF008591A2139314DFF7CAFF008D789D147220FF005831BFCCBEE47B5FFC2C5D0BFE79CFFF007CAFF8D1FF000B1B42FF009E53FE4BFE35E29451';
wwv_flow_imp.g_varchar2_table(566) := 'C883FD60C6FF0032FB91EE0BF1234103FD5CFF00F7CAFF008D1FF0B2B431D219FF0025FF001AF0FA28E543FF005871BFCCBEE47B6B7C4BD1CFFCB19BF25FF1A8FF00E164E93DA19BF25FF1AF16A28E441FEB0637F997DC8F685F88FA3839314DF92FF8D4';
wwv_flow_imp.g_varchar2_table(567) := 'C3E246838C18A7FC157FC6BC468A39507FAC38DFE65F723DB1BE21F878F48EE3FEF95FFE2A9C9F117C3C9D12E3FEF95FFE2ABC468A39507FAC38DFE65F723DE47C4CF0D81811DCFF00DF0BFF00C5524BF14B4482DDA5B3B79659C63624802C79FF006B07';
wwv_flow_imp.g_varchar2_table(568) := '38F618FAD783D1472207C438E6ADCFF823675BD7F55F10DE1BED565323630A070A8BFDD551C281E82B1A8A2A8F1652727796E145281CE2BEBAFD943F627F8EBFB6178C57C37F0AF4C61611385BDD5AE1592C6D075F9E40396C748D72C7D314170A6E4D46';
wwv_flow_imp.g_varchar2_table(569) := '2B53E72F02F80FC63F133C5963E06F00E9B3EADABEA52886DAD2D937C9239EC00FD4F403AF15FD69FF00C13EBFE090DE12FD9F20D3BE2EFC7544D67C72B89A0B5187B2D318F4DBDA5987F7FEEA9FBA3BD7DD5FB08FFC13AFE0F7EC5BE1541E1F81756F15';
wwv_flow_imp.g_varchar2_table(570) := 'DCC78BFD7678C099F70E638473E5423FBA393FC44F6FD0D3A4EF0028AC253E88FA6C0656A95A757E2EDD11E650691B63F2C0E29EDA4951C0AEABC49A97873C13A2DC7897C597D6FA669F668649EE6EA4586289477666C002BF9E6FDB4BFE0BB1E05F09AD';
wwv_flow_imp.g_varchar2_table(571) := 'DF80FF00645B45D7B5001A26D76ED0AD9C47A6E823E1A523B3380BFEC9A8516F63D1AF8CA7457BECFD30FDAD3F6C5F81DFB1CF8417C47F14AF4BDEDC83F61D2ED70D7974C3FBABC6D41DDDB0A3EBC57F225FB637FC1467E3B7ED7DA8CDA56AF71FD85E14';
wwv_flow_imp.g_varchar2_table(572) := '59375BE8B66D88F03EE999F832BE3D70A3B28AF8EFE267C51F883F18FC6175E3DF89DAB5CEB5AB5EB6E96E6E5F7B1F403B2A8ECA30057035BC6091F318DCCEA56F75691EC14514559E585145140051451400514514005145140051451400514514005145';
wwv_flow_imp.g_varchar2_table(573) := '14005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFD0FF003FFA28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(574) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AD9F0F6B33F87B5BB5D6ADBEFDB48AE0762076FCAB1A8A0A849C64A51';
wwv_flow_imp.g_varchar2_table(575) := 'DD1F6B78F3C0DA77C42D022D534423ED4B1892DDBB3A919D87FA7A115F17DC5BCD6B3BDB5C294923255948C10476C57D69F013C442FF00429BC3B337EF2CDB7A03D7CB7F4FA1AD2F8A3F0AE3F162B6B7A0285D4917E64E8270A3FF00421DBD7A7A564A56';
wwv_flow_imp.g_varchar2_table(576) := '7CACFBBCCF2AFED1C24333C2AF7EDEF25E5DBCFF0043E40D3AEDB4FD420BE4EB0BABFF00DF26BEF9B4BDB7BDB38AFA06DC93207047FB4335F9FB2C32DBCAD04CA51D0ED2A460823B63DABDDBE157C414B344F0AEB0C0464FEE246380A4FF0009F41E9E95';
wwv_flow_imp.g_varchar2_table(577) := '535A6879FC279A430B5E546ABB4656F935B1F464A46DE2B2DBDEAFCE702B3A56038AC8FD3A4C858027355640472D5677639351300466839A68A85B0A4FB57F673F03E3DFFB3F78233FF402B0FF00D14B5FC5E4C485623D2BFB3BF803296FD9EFC0D8E9FD';
wwv_flow_imp.g_varchar2_table(578) := '8561FF00A2857939AFC3138EA1D16A10824F15C6DF4007415E857C8B939EBDAB93B98324F1D2BC68984DF63CF6FADC9EC2B98B9B5E0B57A35CC001AE56F6303766AC889E757F02E0D71F796A483C57A2DEDBB73915CEDC5AFC9C8AB43D9E87E26FFC1598';
wwv_flow_imp.g_varchar2_table(579) := '18FC19E0F8F181F6FBB3FF0090E3AFC40AFDD2FF0082BB4023F067839BFE9FEEC7FE434AFC2DAFA4CBFF008113F3CE207FEDD3F97E4828A28AED3C50A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800';
wwv_flow_imp.g_varchar2_table(580) := 'A28A2800A28A2800A28A2800A28A50A4F4A004AB9A7E9D7FAADE43A769903DC5C4EEB1C5144A5DDDDB80AAA3924F4000AFD29FD8BFFE0945FB547ED993DBEBBA069BFF0008E7849DBE7D7754431C057FE9847C3CE7D36809FED0AFEBE3F627FF00824C7E';
wwv_flow_imp.g_varchar2_table(581) := 'CC5FB185B5BF88B46B1FF8493C5A8B97D7B544569636EFF678FEE403FDDF9FD58D439A47761F2FA95357A23F007F602FF8217F8E7E223D9FC51FDB0229FC3BA1E56483C3E0ECBFBB5EA3CE61FF001EF19FEEFF00AC3FECD7F549F0D7E11F807E10784ACF';
wwv_flow_imp.g_varchar2_table(582) := 'C01F0D346B5D1345B11B60B4B4411C6BEFEACC7BB1C93DEBBBF8A1F12FE14FC15D024F167C5CF1069FE1CD3D14B79FA8CEB006C727683F339F6404D7E11FED3FFF000704FECE7F0F167D13F66ED1EE7C71A9A9282EEE81B2D3948EE3FE5AC83E812B3D59';
wwv_flow_imp.g_varchar2_table(583) := 'EED3FABE123BFF0099FBB77AFA7E87672EA3A9CD1DB5BC0A5E59246091C6A3F8998E0281EA4802BF19FF006B8FF82E2FECC5FB3EF9FE16F844A3E22788E2250AD9C9E5E9B137FB77007EF3E910FF008157F2EBFB557FC1473F6AFF00DAFA67B2F8A1E239';
wwv_flow_imp.g_varchar2_table(584) := '20D13CC2F1E8DA7FFA358A678FB8BCBF1DDCB57C29551A7DCE0C467327A52563EDAFDAE7FE0A07FB4B7EDA1ACF9DF1675931E8D0CA64B4D16CBF73616F9E988C7DF603F8DCB357C4B4515AA478B39CA4EF26145145048514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(585) := '51400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFF';
wwv_flow_imp.g_varchar2_table(586) := 'D1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803ACF04F89E7F0878';
wwv_flow_imp.g_varchar2_table(587) := '92DF5A886E443B645E9BA36E187E55F7CDADE5BEA16D1DF59B89229943A30EE0F4FF00F576AFCDAAFA2FE0BF8FBECCEBE10D55FF0076C736CC7B31EA9F43DBDF8ACAA46EAE7D9F08672B0D57EAB55FB92DBC9FFC1DBEE3BAF89FF0CA0F15236B5A2288F5';
wwv_flow_imp.g_varchar2_table(588) := '25FBCBD1671EFE8DE87BF43EDF20DCDADC59CED6B748639233B595860823B62BF46FE62777515C3F8D3E1CE89E35B7324DFE8F7AA30970A3F20C3B8FD476A8854B68CF733FE1655DBC46115A7D5747E9D99F3FF827E2A4DA7471E91E23CCB02E1639BAB2';
wwv_flow_imp.g_varchar2_table(589) := '0F43EABFA8FD2BE80866B7BEB75B9B67124720CA303C11ED5F1E78A3C1FAEF83EFBEC3AD43B376763AF28E07756EFF00CC7A558F0C78DB5BF0B379766FE65B939681F943F4F43EE2B470BEC78595711D6C1BFAB6353715A79C7FE01F5B3F1C55779547CB';
wwv_flow_imp.g_varchar2_table(590) := '5C6E8DE3FD075F8956393C8B8638F264EBF81E87F435D23310CD1E318E08F4AC9A3ED6963A8D78A9D192687C885A36DBDC1AFECCFE01AB0FD9F3C0BFF601B0FF00D14B5FC66AB80A50FA57F69BF01AC81FD9E3C08CBFF400D3FF00F44AD7939B7C3126A3';
wwv_flow_imp.g_varchar2_table(591) := 'D99D04B966208AC6BA87826BA7BBB7D996E95CE5D303D2BC5463B9C85E26DCAD729771726BB1BB19ED5CBDDAF3D315480E46EA215852DB966C575370B9ACF6838CF15A232923F10FFE0B0F6E20F01F8308EFA95DFF00E8A8EBF04EBFA03FF82C9448BF0E';
wwv_flow_imp.g_varchar2_table(592) := 'FC16E073FDAB763FF20C75FCFE57D365DFC089F9F67FFEF92F97E4828A28AED3C60A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A70527A576BE07B7F87F26A427F887717B1D9';
wwv_flow_imp.g_varchar2_table(593) := '47C98AC23433483D159FE54FA953F4AFBCFE197EDA5FB3FF00ECE17306ABF017E0E69BA8EB76B8316B7E2FB86D52E55C7464814476C847FB2948D2104F7762A7EC9FFF0004ADFDAFFF006B59ED353F09F87A4D13C3970413ADEAE0DB5AECF58D48F325F6';
wwv_flow_imp.g_varchar2_table(594) := 'F2D48F715FD3A7ECE3FF000482FD85FF00626D2ED7C7DF1F352B0F127882D944A6FF00C4934569A7C2C3BC16B2300D8EC5B79F4AFE713E297FC169BFE0A1BF136D9B4D87C6DFF08C5995D82DFC3F6D169CA17D331A86FD6BF363C5FF0010BC77F103517D';
wwv_flow_imp.g_varchar2_table(595) := '5FC75ACDEEB173212CD25E4EF33127FDE26A5C5B3B2957A14BE18DDF99FDC97C78FF0082E27EC25FB3B433683E08BE9FC7FAA5AA6D8ADB428C259023A2FDA6401540FF006233ED5F867FB467FC1C35FB62FC5433695F062D34FF00873A7302AAF64BF6AB';
wwv_flow_imp.g_varchar2_table(596) := 'EDA7FE9E26CED3EF1AAD7E04E692850489AD98559E97B2F23D0FE24FC5BF8A1F18BC432F8B3E2AF88350F116A539DCF71A85C3CEE4F4EAC4E3F0AF3CA28AB389BBEE145145020A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(597) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD2FF003FFA28A280';
wwv_flow_imp.g_varchar2_table(598) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A723BC4E248CED65390476C5368A00F';
wwv_flow_imp.g_varchar2_table(599) := 'B37E167C401E2DB03A7EA47FD3ED972E7FBE83F8BFC7F3AF5E2C17A57E72695AADFE897F1EA7A648629A239561FE7A57DABE05F1D58F8C74CF313E4B88401345DD7DC7FB3EFDAB9E70B6A8FD4F85B8816220B0B887EFADBCD7F99D7EABA7E9DAE583697A';
wwv_flow_imp.g_varchar2_table(600) := 'BC0B716CC7251BD7D41EC7DC57CBFE31F82DA9E981F50F0C13796E0FFAAC7EF907D3A37E1CFB57D5B18A9F6EDEB5319D8F6F34C8B0D8F8FEF15A5D1ADCFCDA659227DAC0AB29C63A608AEDF44F881AE690A20988BA8474593A8FA30E47D3A57D6DE2DF87';
wwv_flow_imp.g_varchar2_table(601) := 'DE1BF17266FE1F2E7E4FDA220164E7D7B30F4CF4AF9CFC4BF04FC59A3F9973A401A95B211F3443120CFAC7D7F2CD6CA5167E738CC8331CBA7ED28DDC7BC7F55FD23AAD33C75A16AFC79BF6593B24BC7E4C383F8E2BFB71FD987C59A56B5FB37F8264D2EE';
wwv_flow_imp.g_varchar2_table(602) := 'A1BA48743B08E430489288DC42B9562848520F638AFE01248A585CC52A956538208C118F6AF4DF865F1AFE2D7C19D5D75CF859E22BFD06E57F8ACE668C1FAAFDD3F88AE4C660BDB25676B0F0FC4D557BB5E37F4D3FE07E47FA015FCA857239AE3EE4124E';
wwv_flow_imp.g_varchar2_table(603) := 'DAFE61FE107FC16D7E3F785122D3BE2D68DA7F8B2DD700CE80D95DE077DD1FC8CDEECB5FA4FF000C7FE0B13FB2578F563B4F189D47C2376E39FB6422E2DC1FFAEB0F207FC02BC3A9975787D9BFA1EF61B3BC1D4D39EDEBA7FC03F4D2E39C802B97BA0776';
wwv_flow_imp.g_varchar2_table(604) := '2B9AF057C71F82DF152DD2EFE1D78AB4AD643E30B6D749BF91D3CB6DAFFF008ED77B796A221FBF431FA6E1B6B9395AD1E87AD1A9192BC5DD1C4CF904822B2A425B85E95BF796FC965AC511B0396A686EC7E2C7FC1659767C36F04E7FE82B79FA431D7F3E';
wwv_flow_imp.g_varchar2_table(605) := 'D5FD047FC167A44FF857BE06897FE8277C7FF21442BF9F7AFA7CBBF8113F3ACFFF00DF65F2FC828A28AEE3C60A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2A48E292460918C93C003BFD2BE80F875FB2CFC76F89F3';
wwv_flow_imp.g_varchar2_table(606) := '463C33E1EB9581F9FB45CAFD9E10BFDEDCF8C81FEC834174E94E6F9611BFA1F3DD5CB4D3EF6FE4F26CA269580DC428CE00EFC741EFD2BF409FE097ECA5F00EC8DDFC78F13CBE2ED7E3E3FE11FF000EB048D58769AE8E703FDCE6BE5DF893F1A2EFC6664D';
wwv_flow_imp.g_varchar2_table(607) := '1FC29A559F85741DC0C7A6E9ABB54ED1806590FCF2BE3AB31FC29266D530FECD7BED5FB2FEACBFAD0F189A1782530C98DCBC1C73FCAA2A28A673051451400514514005145140051451400514514005145140051451400514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(608) := '51400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(609) := '51401FFFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(610) := '0AD3D2358D4741BF4D4F4A94C3347D08F4F43EDED59945038C9C5A947468FB43E1D7C4AD3BC571AD8DDE2DEF907287A3E3BAFF00857AA965C57E6EC52490C8B2C2C559790470457D35E04F8C56D78174CF17B08A61854B8C611BB7CF8E87DFA5632A7D8F';
wwv_flow_imp.g_varchar2_table(611) := 'D2720E2D534B0F8D767D25FE67D0E3390474A962768D81EE3A11DAA38901557520AB0CA9041047B62A764C1ACCFBC5AEA8C0F10784BC27E2C1FF0013FB35964C604A9FBB907E23AFE35E0DE20FD9F2641E77856F966E7886E06C603FDE1F29FA6057D1FD';
wwv_flow_imp.g_varchar2_table(612) := '1B8AB71B6DFBD4F99A5A1E3E3B20C1631DEAD3B3EEB467E7CEB9E0BF14786DB6EB36524000CEE232B8FA8E2B99E57A57E97C9124D1EC60195B82A7907F0E95C26A9F09FC11AD3196EACC46E58B1680F96727E9C55AABDCF8EC6F03D58BBE16A26BB3D3FE';
wwv_flow_imp.g_varchar2_table(613) := '07E47C29677D79A7CEB756323432A7DD78C9561F42315F44F80FF6C1FDA6FE1A011F837C6FAB5AC631FBA6B8696320762AF918ADAD57F672B1906ED0F5268CE7EECE9918FAAD79D6A7F01BC7B6219ACE28AF141C0F264193FF000138AA7C925A9F3F5724';
wwv_flow_imp.g_varchar2_table(614) := 'CCF0DAFB397FDBBAFE47DB1E17FF0082B97ED6BA2058F5B9B4AD69171FF1F7649BCE3FDA4DA6BDBF43FF0082D078ED231178A3C0FA75C9EEF6D753427F05C902BF1C352F0A78934798C1A958CD0B2FAA1C7E638AC02A475AC6582A12FB08E659A63A968E';
wwv_flow_imp.g_varchar2_table(615) := '6FE7FF0004FD07FDB4FF006DBD37F6B4F0E787F4CB7D0A6D1AE347B8B899F74E268DD665451B7E50411B6BF3DA970692B7A74E34E3CB15A1C388C44EB4DD4A9B85145156621451450014514500145145001452ED6EC29769A02C368AD2B2D1F54D4B8D3A';
wwv_flow_imp.g_varchar2_table(616) := 'DA59F1FF003CD0BFF215E8BA27C0CF8BBE214F3349F0F5EC83D4C7B07FE3D8A0D69D0A93D2116FD11E51457D9BE19FD86FE31EB4126D58D9E970B0E4CD36E61FF01415EF7E1BFF008275D99C378A3C4DBB91F2DA418E3EAFFE151CF147A54721C754DA93';
wwv_flow_imp.g_varchar2_table(617) := '5EBA7E67E5C0527A0ABFA7E93A9EAB3FD974BB792E64FEE4485DBF2506BF777C1FFB13FECFFE1801EE34A935697FBD7D2171C7FB0B85AFA97C31E0BF0878562DBE1CD2ED34F48864986254DA07A9C703EA6A7DAAE87AD4784ABBD6ACD2F4D7FC8FC1FF00';
wwv_flow_imp.g_varchar2_table(618) := '007EC4FF00B4278FB64F0E8C74BB67C627D4585BAE0FB72DFA57DBDF0E3FE0971A7974B8F895E23698F07C8D3A3DA33DC6F7EA3FDD02BE9EF8B1FB657C10F846B25A5CEA035BD563181696044A41F4793EE27EB5F965F187F6F6F8D5F12D27D23C3F71FF';
wwv_flow_imp.g_varchar2_table(619) := '0008DE932829E45913E6BA1ECF2FDE3C7A6051EF326B61F2BC1E937ED24BA7FC3687E83F89B57FD8ABF62F4F22C34E8352F10221DB045B6EAEF3FEDC8D958BF9FB57E757C74FDB97E307C63864D02C26FEC1D0CE40B4B4621DD7FE9A49D4FD0607B57C65';
wwv_flow_imp.g_varchar2_table(620) := '3CF35CCCD7170E5DDCE5998E4927D4D4354A091E462735A9517B3A69421D968399998E5BBD368A2ACF2C28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2';
wwv_flow_imp.g_varchar2_table(621) := '8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFD4FF003FFA28A2800A';
wwv_flow_imp.g_varchar2_table(622) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803BEF087C47';
wwv_flow_imp.g_varchar2_table(623) := 'F11F83DD63B493CEB5CE5ADE4E53F0FEEFE15F52F867E2AF853C4E04425FB24FFF003CA62073FECB7435F0E515128267BF95711E2F0368C1DE1FCAFF004EDF9791FA5213279E2A4C11F29AF88BC2BF16BC57E1945B4320BCB55FF96537381FECB7515F44';
wwv_flow_imp.g_varchar2_table(624) := 'F86BE30F8375D0B0DD4A74F988FBB3FDCCFB38FEB58BA6D1FA1E5DC5782C4DA327C92ECF6F93DBF23D6D0AAE00AB71EE2A40FC2A9C3B25412C243A11F794865FC08AD58946DF6A83E9399495D0290A307AD46C133D2AD9886372D33CA53F7A8044220591';
wwv_flow_imp.g_varchar2_table(625) := '0A30E0F18ED59775E14D06F8797776504BFEF46BFD2BA058CA8E6A7442781D29AD0CEA51A75349C53F91E753FC1DF8777A9B27D2E341FF004C8943FA573973FB3D7C3E7045BADCC5FF006D7207E95EEF1213D7A55958F7718E94D49F73CEAB91E027F150';
wwv_flow_imp.g_varchar2_table(626) := '8FDD6FC8F99FFE198BC2D210C350BA41DF0A87F2A8A5FD95F48643F66D5A607B6F88631F857D5D04038ABE21284114FDA33865C3196BFF00973F8BFF0033E363FB27B31C2EB4ABF584FF004A88FEC9F28E3FB6D3FEFCB57DAA233DE9E6319C1A3DAB23FD';
wwv_flow_imp.g_varchar2_table(627) := '54CB3FE7DFE2FF00CCF8D2DFF6476931BB5B1F8426B6A0FD90B483BBCDD6E6E318DB6FFF00D7AFB0AD5188CD69C701E82AB9D8BFD58CB17FCBAFC5FF0099F2043FB20F84F70F3756BB93FDD8D16BACD3FF00650F8636CAA2F5AF672319CC8101FC8715F5';
wwv_flow_imp.g_varchar2_table(628) := '1C36EC4F4C56CC167FDE152E4CB8F0FE5D1DA8AFC4F9D74AFD9A7E105A901B4B6987FD35998D7A1E8FF05BE1A68D26ED3F45B55FF79377F3AF5682C718E2B5EDACBCC936A0DC7D00C9FD2936CE9A79660E1F0D18AF9229685A358E9ABB34DB78ED47FD32';
wwv_flow_imp.g_varchar2_table(629) := '4541FA0AEE21B212E0BE4FD4D72FAB7883C33E0DB5FB678AB50B6D3A30A5B37122A640F41D7F0C57CE9E30FDB83E13F85F7DBF85A1B8D76E1780C83C983FEFA6F9BF214D27D0CB158FC2E155AA4D2F2FF808FB72C6C942E08C0A8BC45E25F0B781ED06A3';
wwv_flow_imp.g_varchar2_table(630) := 'E2ED46DB4B80746BA9047D3D0753F80AFC7CF1CFEDDFF193C49BEDBC2BE4787ADD815FF455DF36D3D8C8FCF4F402BE40D77C47AFF89EF9B52F115E4D7D70E49324EE5DB9FAD5AA6FA9F318BE2FA51D30F0BFAE8BFAFB8FD7AF895FF050BF007867769DF0';
wwv_flow_imp.g_varchar2_table(631) := 'D6C24D7AE54E3ED13E60B5FC00F9DBF40457E787C51FDA8FE347C596920F10EAF24162DD2CED3F73001D8617AFE35F3CD15A28247CA63339C5E274A93D3B2D10B9A4A28AA3CB0A28A2800A28A2800A28A2800A28AF4EF067C2BF10F8C22FB6A6DB5B5ED2';
wwv_flow_imp.g_varchar2_table(632) := 'CBFC58FEE8EFFCA93691BE1B0B5711354A8C6F2EC8F31A2BEB05FD9E345FF969A8CC7E91A8AE2BC4DF02F54D3E37B8F0F4E2F1507FAA61B243C738EC7E950AA4763D8AFC319952873CA969E567F823C128A925865B791A19D4A3A1C15230411DAA3AD0F0';
wwv_flow_imp.g_varchar2_table(633) := '2C1457B3F82FE0D6B3E2281353D55FEC36AD82A08CC8CBEA17B0FAD7A39FD9FF00C3ABCFF68DC11EC8B59BA915B9EEE1786F30AF4D54A74B4E97B2FCCF9468AF64F17FC1CD6FC3D6EDA8E9AE2F6DD012DB461D147A8EFC7522BC6EAD34F63CCC5E0AB616';
wwv_flow_imp.g_varchar2_table(634) := '7ECEBC3958514514CE50A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A';
wwv_flow_imp.g_varchar2_table(635) := '2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(636) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28037348F126BFA04825D1AEE5B723B23607E5D2BD8345FDA13C5F61F26A90C37AA07523637E6BFE15E07452714CEEC2E658AC37F02A38FE5F76C';
wwv_flow_imp.g_varchar2_table(637) := '7D9FA4FED19E16B83B355B49ED7DD7122FF435EA3A57C49F03EB6EB1596A5096232158EC3FAD7E6FD2E6A1D25D0FA0C3F1A63A1A544A5F2B7E56FC8FD58B778EF17CCB2226523AC6430C7E156C26DEA31F857E56D9EB1AAE9C08D3EE65833FF3CDCA7F2C';
wwv_flow_imp.g_varchar2_table(638) := '575D61F14FE21E9B198ECF57B950401F7F3C0FAD4FB23D9A3C754FFE5E51FB9FFC047E982941F2822B46045278AFCE1B5F8F3F13EDCE64D47CEE31FBC453FD056EC3FB4AFC4A84824DAC98ECD00FE8454FB2676AE36C13DE325F25FE67E8CA22AE08A982';
wwv_flow_imp.g_varchar2_table(639) := 'AE79E6BF3C13F6A4F89483023B1FFBF1FF00D7A78FDAA3E26AA9558EC79EFE47FF005E8F64C7FEB8E03FBDF72FF33F45E38D5864F4E9537949BB923F0AFCE11FB54FC5654D8AF683DFECE3FC6B2AF3F699F8C3763F77A92C1F2EDFDD448BFD28F62CCE5C';
wwv_flow_imp.g_varchar2_table(640) := '67815B465F72FF0033F522DED98A808A48FA55F755B750D37C83D5885FE78AFC7EBFF8D9F15F538FCABCD7AF19718C2C9B463FE020570D79E23D7F5062DA85ECF393D7CC919BF99AA548E1A9C6D4FF00E5DD17F3763F67B50F881E01F0F20935BD66CADC';
wwv_flow_imp.g_varchar2_table(641) := '77DD30247E0B9AF3CD67F6AFF82FA187582F27D42541C2DB43F2B7FC09B02BF22F2692ABD923CCADC678A97F0E118FE3FD7DC7E82788FF006E7BAF30C7E0FD0638D3180F7926F6CFFBAB815E0BE24FDAAFE387892336CDAC358C27FE59D9A2C03F31CFEB';
wwv_flow_imp.g_varchar2_table(642) := '5F3AD155CA8F0F119D636B7C755DBCB4FCAC5EBED4F51D52E0DDEA53C97129EAF23176FCCD51A28AA3CC6EFB85145140828A28A0028A28A0028A28A0028A28A0028A28A00F44F865E1487C59E268ED6F47FA3403CD97DC0E8BF89FD2BEE38628EDE258A0';
wwv_flow_imp.g_varchar2_table(643) := '508AA00555E0003B01E95F347ECF5B7ED1AA13D7643F964D7D3B9EC2B8EBCBDEB1FABF066129D3C17B64BDE937F72D2C4CAFC66A1976B2E18669AD815119F3C74C74AC0FB1B9F35FC70F094291C7E2AB34C31223B8C743FDD6FAF6AE53E0CF8320F11EB5';
wwv_flow_imp.g_varchar2_table(644) := '26ABA8C7BED6C70707A190FDD18F4AF71F8AC91C9E0ABDF371850A47D73C5733F02820F0E5CF97C1FB41DC7E8BC575467FBB3F3BC4E5541E7F08DBDD6B9ADE6BFE18F78C855C2D20E714D57278A42E074AE43F42439C77F4AF8F7E31F836DFC3DABC7AAE';
wwv_flow_imp.g_varchar2_table(645) := '9A9B2DAFB24A81C2483A81EC7A8AFAECCB91835E21F1DD637F0D5ABB9C32CF85FC4735B5076958F9AE2CC253AD97CEA35AC2CD7E08F9368A28AEE3F1E0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28';
wwv_flow_imp.g_varchar2_table(646) := '00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD6FF003FFA28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(647) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(648) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803D4BE12F8A21F0DF89D63BE93CBB5BB1E539FE107F849F607F9D7DA4B2E0ED6E0D7E6DD7B6782BE315F6';
wwv_flow_imp.g_varchar2_table(649) := '876E9A5EBF19BBB68976C6EA712A0EC39E08F4CF4AC2AD2BEA8FB2E19E2086117D5B11A43A3EDFF00FAF7AD55718FBC6BCC22F8CFE0530AB34D3292012BE51E3DBD2B8FF0011FC75D3E04783C316ED3487EECB38DAABFF00001D7F4AE754A5B58FB5ADC4';
wwv_flow_imp.g_varchar2_table(650) := '597D3873FB54FC96E3FE38F89459E9D17866DDBE7B9C4928F445FBA3F13FA571FF00047C4F0E99AB4BA0DDB612F3063CF4DEBDBF11C578D6A5A95F6AF7B26A3A948669A539666AA68CD1B0743B4AF208E318AEB54D28729F9BD6CFAA4F3158F8ADB65E5B';
wwv_flow_imp.g_varchar2_table(651) := '5BEE3F4749CFDDEFD2A27DC38AF993C29F1BAE6CA0165E2589AE02E0099301F1EE3A1AF504F8C7E027C17B89D7FED89AE495292E87E8D85E25CBEB414BDA28BECF43D2874F9B8AF97FE3678AE1D46F60F0DD93EE4B325A5E063CC231807D875AB3E2CF8D';
wwv_flow_imp.g_varchar2_table(652) := '925DDBB59785E278376419E4C6EC7FB2A3815F3FBBB48C5DCE49EA6B6A54ADEF33E5389788E9D7A7F55C2BBC7ABF4E886D14515D27C285145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(653) := '51400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(654) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28AF5BF017C27D47C69A6CDAA3CDF64897E5858AE448C3AFA703D4526D25A9';
wwv_flow_imp.g_varchar2_table(655) := 'D384C1D6C4D4546846F2EC792515EA9AFF00C1CF1BE851B5CA5B8BC81392F6E77607A95EA3F2AF2D65643B5C608ED4269EC2C4612B61E5C95A0E2FCD586D14514CE70A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(656) := 'A2800A28A7AA3BF0809FA5016194568C1A46AB7440B6B695FB7CA84FF4AD4FF8437C598CFF0066DCFF00DFA6FF000A0D23466F689CD515B13F87B5EB5205C594C9F58CFF008566C96F3C3C4C8C9F518A097092DD10D14514121451450014514500145145';
wwv_flow_imp.g_varchar2_table(657) := '0014514500145145001451450014514A01638519A004A2BA6D3BC19E2BD5A312E9DA74F2A1E8CA876FE7D2BA98FE0E7C419103FD876E7FBCEA3F4CD2E6475D2C0626A2BD3A6DFA26798515E9773F087E20DAC7E61D3CB81FF3CD958FE40D721A8F867C43';
wwv_flow_imp.g_varchar2_table(658) := 'A400753B29A007A6F4228525D09AB82C453FE2536BE4D18745145339828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2970680128A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2';
wwv_flow_imp.g_varchar2_table(659) := '8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFD0FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(660) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28AB3676773A85D47636686496560A8A3A92681A57D11DA7C3EF035E78DF5816AB94B5870D3CA07DD5F41EE7A0AFBAB4FB1B5D26C21D36CA';
wwv_flow_imp.g_varchar2_table(661) := '3F2E08102228EC0572BE03F0D5BF847C3916970FDF3FBC94FF007A4239FCBA0AECB7E460D71559DDDBA1FB0F0D64F1C050E69AFDE4B7F2F2252C09E9D2B81F147C3AF0BF8BB326A50F9739FF0096F100AFF8F63F8FE75DB6FF004A68900E0D426D6C7B98';
wwv_flow_imp.g_varchar2_table(662) := '9C3D0C443D9D68268F897C67F0A3C45E1157BD41F6CB153FEBA31F77D372F55FE55E5F5FA54FB5D0AB00410463D8D7CE9F107E0DC57224D63C229B25FBCD6C3EEB7FB9E87DBA7A7A57453AF7D19F9D677C232A49D6C16B1FE5EABD3BFE67CC1453E48E48';
wwv_flow_imp.g_varchar2_table(663) := '64314AA5594E082304114CAE83E1828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028AF48F057C2FF11F8CF6DD42A2D6CB38371203B7E8A072DF857D39E15F83DE13F0E6C9E48FEDB70A73E64C011F847CA8FC7359CAAC627BB9670EE331B6';
wwv_flow_imp.g_varchar2_table(664) := '9423CB0EEF45F2EE7CA1E1CF879E2FF14FCFA4D939887595FE441F89FE95ED3A37ECE729512EBFA8A8C1194B75DDC7FBC703F4AFA9576246B1A8C051851D801D87A535A419C5734ABCBA1F7781E0CC15249D76E6FEE5F72FF33CBF48F83FE04D14291662';
wwv_flow_imp.g_varchar2_table(665) := 'E5D7F8E76DFF00A0C0FD2BB8B1D2B4AD39BFE25F6D0C18FF009E71AAFF004AD2670DC2D30827EB593937B9F49432FC2D04952A515F243CAA9EE7D7F1A69453DCFE748A70769A6336D3CD23B362C27C8DB91994F4E188FE559F7DA6D86A4317F0A4E3A7EF';
wwv_flow_imp.g_varchar2_table(666) := '543FF315379AA87E6A5DC5B9E829FA1138C5AB492679E6ADF09FC0DAB9632592C2EDFC709D98FA01C7E95E5FADFECF1160BF87F50DA7B4770BC7D372FF00518AFA65186DC0A8E56E3156AAC91E3E2B87B2FC42F7E924FCB4FC8FCF0F127837C49E129961';
wwv_flow_imp.g_varchar2_table(667) := 'D76D5A10FF0071C7CD1BE3FBAC383F857315FA4F776B697D6ED6B7B124D1C830C8EA19587B8FF3ED5F36F8F3E07B4714BACF82C170B967B4EAC17BF97EA07F77AE3A66BA29D64F467C1E71C215B0C9D5C33E782E9D57F9FCBEE3E6AA29718E0D256E7C70';
wwv_flow_imp.g_varchar2_table(668) := '51451400514514005145140054D6F6F3DDCCB6D6A86491CE15546493E800ADAF0CF86357F16EAC9A3E8D1EF91B924F0A8A3AB31EC057DB9E05F867A0F822D524897CFBE23E7B861CF3D947F08FD4D6752A281EE64D90D7CC25EEE905BBFD11E27E0CF803';
wwv_flow_imp.g_varchar2_table(669) := '797D125FF8BA536C87FE5DA3FF0059FF00023D17F53ED5EF9A3780FC27E1B00693651A32F4761BDFF33FD2BB53F2AE1702AABB8EA3A571CAA391FA865F90E0B0697B3A779777ABFF0081F21005036761DB3FD290A203D05563212702904991935163DAE6';
wwv_flow_imp.g_varchar2_table(670) := '45C58D4700531A342BCF4A6AC871814BBF9C501A1E75E21F861E0EF10A13716A2097B4907C87F21C1FCABC03C55F03F5FD1D1EF3407FED081464A81B65007FB3DFF0AFAFD8AFE5D2910E1F35AC6AB89F3F9870E60B177BC3965DE3A7E1B1F9A64153B586';
wwv_flow_imp.g_varchar2_table(671) := '08ED495F5F7C53F85769AEC726BFA022C57CA373A2F0B37F837F3AF90DD1A3631B8DA47041ED8AEB84D49687E599AE535B015BD955DBA3E8D7F5D06D1451567981451450014514500145145001453911A4611C6324F000AFA8FC03F076D6C123D5BC56A2';
wwv_flow_imp.g_varchar2_table(672) := '6B82372DB9FB91FF00BDEADEDD077F4A9949455D9E8E5B95D7C754F67417ABE88F23F097C2CF13F8B23177120B5B53D269B807FDD1D4FE15EEDA3FC05F0C5980FAACB2DD91DBFD5AFE43278FAD7B65BE12308A0055181818031539978C5724ABB7B6C7E9';
wwv_flow_imp.g_varchar2_table(673) := 'B97F096068453AB1E7979EDF24725A77C3EF07E9AA05AE9D00C7764DE7F5CD6D3E83A2B0F9AD613FF6CD7FC2B444C41A55604E0565CCCFA1A784C3C172C29C52F248E4EEFC05E0FBE5F2EE74CB720FF75361FCD715E79AEFC07F0B5E2EFD22492C9FFEFE';
wwv_flow_imp.g_varchar2_table(674) := '27E4707F5AF6FDC0714D126386AA5392D99C988C9B015D5AA518FC95BF1563E18F147C2BF16785D1AE648BED56C9D66839007B8EABF88AF37AFD2BCE0EE5E08AF09F883F082CB5B0DAAF85E34B6BCEAD10C2C72FD07456FF00C74FB56F4EBDF491F0D9CF';
wwv_flow_imp.g_varchar2_table(675) := '074A945D5C13BAFE5EBF2EE7C95454F736D3D9CEF6B748639233B595860823B62A0AE93E12D6D028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028';
wwv_flow_imp.g_varchar2_table(676) := 'A28A0028A28A0028A28A0028A28A0028A28A00FFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(677) := '0A28A2800A28A2800AFA8BE107C3F8ED2D17C53AB4799A419814FF000A7AE3D4F6F6AF97471D2BDBFC23F1AB56D2365978823FB65B2E0065C2C8A071F438F438FAD675549C6D13DCE1FAF83A38A55317B2DB4D2FE67D6DB885A038CD62F87BC49A1F8AAD';
wwv_flow_imp.g_varchar2_table(678) := '3ED9A1DC2CA00F993A3A7FBCBD47F2F4AD7D986AE1B5B467EC14AB42AC54E9B4D79132B0CD358F6A8C9DA718A4DDDBD28344C9578E6925E980299BB68E941718A07CC78DFC47F8630789D1B57D2311EA0A391D16503B1F43E87F035F23DC5BCF693B5B5C';
wwv_flow_imp.g_varchar2_table(679) := 'A18E48CED65618208ED8AFD1BC6EE2BC5FE2C7C385D7ED1BC41A3A8FB75BA65D07FCB645FF00D99474F51C7615D146A5BDD67C3712F0EC6A278BC2C7DEEA975F35E67C8D45145751F9B85145140051451400514514005145140057BE7C21F86FA6788E09';
wwv_flow_imp.g_varchar2_table(680) := '35FD795A48A37D9145D1588EA49EE074C0AF045C6466BEE9F8616434DF03E9D010CA5D4CA55BB1739ACAB4AD1D0FA5E15C053C4E32D56378C55EDD3B23D2AD6186DA2582DD42A200AAA060003B0F4152971E959DE7153814FF003811926B80FD822E2959';
wwv_flow_imp.g_varchar2_table(681) := '1704C08C0A6B4848E2A9799852DD17D6B86D6BE26F8334090DBDDDEABC8BC14847987F4E3F5A6A2DEC8E6C46328D05CD5A6A2BCF43D13700403D29E192BE75BFF8FF00A1C60FF66D8CD3303FF2D0AA023F0C9AE52EFE3F6AD2E7EC7611459E9972D8FD05';
wwv_flow_imp.g_varchar2_table(682) := '5AA337D0F1AAF1665D0D3DA5FD133EB7243702AB33AEDC7A57C8D07C7DF14C4DF3DB5BB0F4C11FD6B657F6839CB8F374C40BDF129CFF00E8355EC26631E2FCBDEF26BE5FE47D31B831AB498DB8AF21F0EFC5FF00076B4E20B990D8C878027E149FF787CA';
wwv_flow_imp.g_varchar2_table(683) := '3F1C57ACC724417AE7E959B4E3A347B585C7E1F131E6A134FD3FC898F1F76AB336E6C9ED48F27A76A68E79E948EBE6268F078AB31BEC031C107A8ACF0E41E29FE6639A0773E58F8EBE0B874BD493C57A6A0486F4E2755180B375CE3B6F1DBD41E9C0AF9F';
wwv_flow_imp.g_varchar2_table(684) := 'ABEF2F895629AAF82EFAD186E222322F6F993E61FCABE0DAEDA12BC4FC8B8AF010C3636F4D5A3357FF0030A28A2B63E6428A28A002A7B6B69EEEE12D2D54BC92305551D493C015057D15F04FC162673E2DBE4F95094B707A67A337E1D07E3533928AB9DF';
wwv_flow_imp.g_varchar2_table(685) := '9660278CC446843AFE08F69F86DE0EB7F03E85F67386BB9F0D70E3B91D147FB2BFCEBD185C29EB593B847C547E695E6BCE93BBBB3F6BC2E1E9E1A946852568A359E45615599FB550DE7D6AA5F6B5A5E95179FA94F1C0A3BBB01491B4EA4631BC9D91A6F9';
wwv_flow_imp.g_varchar2_table(686) := 'C7CB4C0D8AE066F8A9E028243136A0A71DD54B0FD055EB1F1F783B512AB6BA8C39738019829FC8D69CAFAA38A399611BE58D68DFD51D9F9C02E5697CEC919AAC2489E312444303D08A4EDC5458EC52BEC59DDCD48AE0551DD8A0499E0D03BD8BCEEB835F';
wwv_flow_imp.g_varchar2_table(687) := '2EFC67F0247687FE12ED2D4047216E1071863C06FC7A1F7AFA5F7556BFB1B4D5F4F9F4ABC00C5708633919C6E18CFE1DAAE9CB95DCF2F39CBA18EC34A935AF4F267E75515A3AB69D3691A9CFA65CFDF81D90F18FBA71FAD6757A07E2928B8BE57D028A28';
wwv_flow_imp.g_varchar2_table(688) := 'A041451450014515EA9F0AFC187C4DACFDBEED0359D9905B3D19CFDD5FA7193EC29376573A309859E22AC68D35AB3D53E107C3C5D2E28FC59ACA0372E01B743FF2CC1FE2C7F788E9E83DFA7BE1C00375554C2AED03A53B776AE09B72D4FDA72DC052C150';
wwv_flow_imp.g_varchar2_table(689) := '54292F5F36580E00DB4BD0540314ACC00C54791E85C7F9B4A920EB555F91F274A6038C7F4A6252348BF6A6190741558BE0E0D3438CD22AE4DE615E05452382BEB50BC857A54793D3B502B9E43F153C009E21B36F10696B8BE817E751FF002D517FF6603A';
wwv_flow_imp.g_varchar2_table(690) := '7A8AF932BF46514371E95F237C5FF078D035A1AB59285B5BECB051D15C751FD4575519FD967E77C5B92C63FEDB4569F697EA78FD14515D27C105145140051451400514514005145140051451400514514005145140051451400514514005145140051451';
wwv_flow_imp.g_varchar2_table(691) := '4005145140051451400514514005145140051451400514514005145140051451401FFFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(692) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2802EE9FA8DFE937697DA6CCD04D1F2AE87691F957D1BE0DF8E2936CD37C62814938FB520E3FE06A3A7D57F2AF9968A99414B73D0CBF34C460A7CD4256F2E8FE47E8FC135B5D44B716CEA';
wwv_flow_imp.g_varchar2_table(693) := 'E8E32A54E411DB18ED5381CFCB5F0FF813E22EA7E0DB8103E6E2C58FCF0E7A7BA7A1FD0D7D89A16BDA7EBFA7A6A7A5482485FA1F423B11D88F4AE1A94DC3D0FD4B27CFA8E3A365EECD6EBFCBC8D37E1B069BE660E0D12B0CE6AB96C1ACCF69B2EAC8A0FB';
wwv_flow_imp.g_varchar2_table(694) := '53C4BB7041C11D0FA5661938C537CC34C2FA1F287C60F07AE81AF1D5EC542DA5F92FB5460472775FA771EDC76AF20AFBBBC5BA1C7E28F0EDC6913FDE75DD19F4917EEFFF0013F435F09BA346E637182BC11E98AEEA33BC4FC9B89B2C584C573417B92D57';
wwv_flow_imp.g_varchar2_table(695) := '9774368A28AD4F9C0A28A2800A28A2800A28A2802CD9C06EAEA3B653832304FF00BEB8AFD10B2B7FB358C36C700C71AA71FEC8C57C3DF0E74BFED5F17D942C81D11FCC707FBA95F70897236AFE15C9897B23F44E08A16A756B7A2FBBFA43CB6D347B83FF';
wwv_flow_imp.g_varchar2_table(696) := '00D6FC2A32CA473DAA3DE45731F747C9FF0015EF7C7D06A86C3C4537FA2B8CC220F92075F603BFA83C8AF1BAFD03D6747D37C43A7BE99AAC42589FB7707B153D88F5AF8DFC6DE03D53C1D75BA4FDEDA48711CC3A7FBA7D0FF915DB46A26AC7E5BC4992D7';
wwv_flow_imp.g_varchar2_table(697) := 'A151E2137283EBD5793FD0E128A28ADCF930A28A2800AF42F05FC44D67C233A4018CD644FCF09E807FB3E87F4AF3DA29349AB336C3E22A509AA949D9A3F43B4DD4AD755B08B51B26DF0CAA190FA835A390BFD2BC43E05EA535E786EE2C24248B397E527B';
wwv_flow_imp.g_varchar2_table(698) := '2B8C803D8107F3AF669980AF3E71B3E53F69CB719F59C253AFDD7E3B1334ABF7AA25939AABBF2769A917FD9A83BD329F880ABE8977B8E14412673DB0A6BF3EABED7F89DACC7A4782AF09237DC2F90833FF003D383F92E6BE28AECC32D0FCDB8DAB45E269';
wwv_flow_imp.g_varchar2_table(699) := 'D35D23F9FF00C30514515D07C505145140162D6DE5BBB98ED60197918228F73C0AFBFF00C3FA743A2E916DA540004B78C27E23AFE66BE45F849A626A3E328A493056D51A6DA4641C7007EB9FC2BEC212055AE5C43D91FA1F056154615312FAE8BE5FD7E0';
wwv_flow_imp.g_varchar2_table(700) := '5D92453D2AB96FCA9A24C8C76A6492450C4D34BF710166FA01CD731F70E7A5CF2CF895F114785225D334AC35F4ABBB9E446A7A1C7A9EC2BE52D4353D4355B9377A94CF3487F89CE7F2F4AB3AFEAB71AE6B373AADC9DCD3485BF0EDFA563D77D3828A3F1C';
wwv_flow_imp.g_varchar2_table(701) := 'CE337AB8DACDB7EE2D979052E6928AD0F1CED7C2FE3DF117855C258CDBE0EF0C9CA7E03B7E18AFAC3C19E3AD23C616665B30639E303CD84F55F71EABE95F0D56C683ADDFF877548B56D39B6C919E9D987707D8D65529296C7D064D9FD6C1CD464EF4FB76';
wwv_flow_imp.g_varchar2_table(702) := 'F4FEAC7DF8EFE951EFE7358FA36AD6FADE956DAB5A1FDDCE8180F43DC7E15A9F7B15C3AA3F58A756338A9C766B42CACBCD3CC8367154F763A714FDC7F0A45DF43E47F8CB60967E36967424FDAA38E63F52369FFD06BCA2BDE7E3BC51AEAF632A8C334073';
wwv_flow_imp.g_varchar2_table(703) := 'F81E2BC1ABD1A6FDD47E319DD350C7568AEE14514559E585145140135BC12DD4E96D6EBB9E421540EE4F02BEE9F07F876DBC2DA141A54406F419908E72E7EF1FE83D857CEDF05FC3E2FF005F7D7261F2580053238F35B81F90C91EE057D54AC1063F0AE5';
wwv_flow_imp.g_varchar2_table(704) := 'C44FEC9FA1F0765EA3078B92D5E8BD3AFF009136F190ABD29411D2A32D8E95CFF897C4763E17D225D56F8F083089DDDBB28FF3C0AE649EC8FB4AF5A34A0EA4DD922978D7C79A6782ECD5EE479B7128FDDC4BD4E3BFB0AF9B758F8C3E33D4E4FF0046956C';
wwv_flow_imp.g_varchar2_table(705) := 'D3B2C4A338F7273FD2B85F106BFA8F897559356D51F7C92741D95474007603B0AC5AEDA745456A7E579AF1262B1351AA52718744B4FBFF00AB1D1FFC25FE2ADFE67F68DC67FEBA1AEAF4DF8B9E33B171F68996E900036C8A3A0F75C1AF31A2B4715D8F22';
wwv_flow_imp.g_varchar2_table(706) := '96638AA6F9A155AF99F64F833E26E8BE2A75B3947D9AEFFE79B720E3FBA7BFD302BD3885E83A57E76452CB048B340C51D082ACBC10474C57D7BF0D7C769E28D3BEC7A838FB7403E7EDBD7FBC3FAD72D5A5CBAC763EFF0087B8965887F56C4FC7D1F7F2F5';
wwv_flow_imp.g_varchar2_table(707) := '3D4DB0A69A091C5216DE030A66FC74E0D607D8DCB68E179AE5BC71A0278AFC3771A563F78577C47D1D3A7E7D2B784B9CFB54CB3984874FBCBC8FC29A76D4C3114A35A94A8CF66AC7E773A344E63906D653820F6C532BBCF897A52691E34BD8625DB1CADE';
wwv_flow_imp.g_varchar2_table(708) := '6A67D1F9FE75C1D7A29DD5CFC431145D2AB2A4FA3B7DC1451453310A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803F';
wwv_flow_imp.g_varchar2_table(709) := 'FFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AECFC';
wwv_flow_imp.g_varchar2_table(710) := '19E36D57C1B7C66B43BEDE5C79B09FBAC07A7A11D8FF004AE328A4D26ACCD68D69D19AA94DD9AD8FBF743D6AC3C43A645AA698FBA2907E208EA0FB8AD4208AF8FF00E18F8D9FC33A9FF675E3816374C03E7A23766FE87DABEBE4915938F4AE0A94F95F91';
wwv_flow_imp.g_varchar2_table(711) := 'FAD6499B471D4399FC6B46BFAE844473519C86DC6A4661D2A12D9A8B9EC92924A6D1D7B57C75F147465D1FC5D3184058AE809D0039C6EEBFA83C57D8233D057807C72B31E4E9D78179064427D8E08FEB5B5076958F99E2CC3AA981E7EB16BFC8F9E68A28';
wwv_flow_imp.g_varchar2_table(712) := 'AED3F2D0A28A2800A28A2800A28A2803D0BE1A78974BF0BF88C5F6AC87CA7431EF5E4C7BBBE3B8AFB1EDEEADAF2D92F2CA45922719565E548F6AFCF6AEFF00C15F10356F07CC618FF7F6721F9E16E9F55F43FA1AC2AD2E6D51F55C3DC41F53FDC555FBB7';
wwv_flow_imp.g_varchar2_table(713) := 'F81F67F00F14C3C9F4AA5A36ADA6788B4C8F57D2A51244E307D51BFBA47622ADBAFA571B56D0FD369D58CE2A70774F625493191505F58586B163269FA8C62586618653E9FD3DBD28C11522381C0A10E6A328B8C9687C71F107C0771E0DD437404CB6529F';
wwv_flow_imp.g_varchar2_table(714) := 'DD498E9FECB7B8FD6BCEEBEFBD6B4FB4D5F4F974EBD50F0CCBB5C7F87A11D8F6AF8C7C61E13BCF09EA66CE6F9E16E6293180CBFE23B8AEDA5579B467E5DC43913C24FDB515FBB7F8797A76FB8E4A8A28AD8F980A28AE97C27E1BB9F146B3169907CA9D64';
wwv_flow_imp.g_varchar2_table(715) := '6C70A83AFF00F5A937634A54A5526A9C16AF447D1FF05F49974EF0B35F480A1BD9378F745F954FFE855EB0EC0F5AA3676D05859C5656AA1238942AA8EC0715316CFE15E7CE57773F66CBF0FF0056C353A1FCA8946D15662200016A871D6B07C4DE29B1F0';
wwv_flow_imp.g_varchar2_table(716) := 'A68EFA9DD905946228FF00BEFD87D3D7DBF0A4937A1BD5C4468C1D49BB24787FC72F107DB35883C3B0302968BE63E3FE7A480707E8B8FCEBC2AAE6A17D75AA5F4DA95F3EF9A772EEC7BB375AA75E8423CAAC7E3798E31E2B133AEFAFE5D3F00A28A2A8E2';
wwv_flow_imp.g_varchar2_table(717) := '0A28A2803DEBE06228BCD427239548D41FA93FE15F4517C9AF9EBE0737FC8463EDFBB247D335F40822B86B7C67EADC3114B2EA76F3FCCB09C9C545ABE4E8D771A7DE682403FEF934E5381C5399F2BC8C8AC8F7A4AF1713F3E48C1C1ED495D278BF477D07';
wwv_flow_imp.g_varchar2_table(718) := 'C4777A6B6708E4A1C632ADC83F957375E923F0FAB4DC26E12DD69F70514514CCC28A28A00FA6FE096A8D368773A5391FE8F28741ECE39FD40AF6BDDCE2BE73F81648B8D53D3CA8BFF4315F450CF19AE1ACBDE3F59E1BAAE79753BF4BAFB98FC0EB53AFA9';
wwv_flow_imp.g_varchar2_table(719) := 'A8E3DAC306A419FBB589EF27A1F2E7C73BA693C5105A7F0C56EB8FF8113FE15E295DAFC42D5D75AF17DE5E444F961FCB407B04E3F9E6B8AAF4A0AD148FC6335ACAAE2EAD45B36C28A28AA3CF0A28AEDBE1F687FDB9E2682291774307EF64F4C2F41F89C0';
wwv_flow_imp.g_varchar2_table(720) := 'A4DD95CDB0F4255AA4694377A1F49FC3BD03FE11BF0DC304CB89A5FDECBF56038FC060577C8F91557051405F4A7C63BF4AF39BBBB9FB56168470F4A1461B4558BDC019AF8FFE2878C1BC4DAE1B4B56CD9D99291E3F88F76FF0F6AFA0BE23F888F86FC2F3';
wwv_flow_imp.g_varchar2_table(721) := '4B0B6D9A7FDCC58EC5BA9FC057C5F5D38787DA3E2F8C332778E0E0FCDFE8BFAF20A28A2BA4F830A28A2800AD7D0759BBD03558755B238789B38F51DC7E35914505426E12528E8D1F7FE977D6DA9E9B0EA76BFEAE640EBF43561BE4E4D78CFC13D74DDE89';
wwv_flow_imp.g_varchar2_table(722) := '71A2CA72D68C1D7FDC7EDF9D7B13919E2BCE9C795D8FD9F2CC67D6B0B4EB775F8AD072B91CD48ADEB55C75C0A9D71E95363BCF99BE38DA797ACD95F63FD6C1B7FEF838AF10AFA3BE3BAAFD934A20F4330C7E22BE71AEFA5F023F22E22828E61552EFFA20';
wwv_flow_imp.g_varchar2_table(723) := 'A28A2B43C40A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD4FF003FFA28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(724) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800AFACFE11F899F5AD00E9F72D99ECB0BF543F77FC2';
wwv_flow_imp.g_varchar2_table(725) := 'BE4CAF47F859AC9D27C5B0C2EC162BBFDCBE7A73D3F5159D58DE27B5C3F8D786C641FD97A3F9FF0091F5FCC40155B3C71433E7835196E3815C163F5BB9694A8E95E43F1AD10F85627FE25B9403E851ABD612400722BC4BE374B38D32C634E6392472D81C';
wwv_flow_imp.g_varchar2_table(726) := '02A005E7F135A51F8D1E3710C92CBAAFA2FCD1F37D14515DE7E4614514500145145001451450014514500761E0DF1AEAFE0ABF375A710F14B81342DF71D47F223B11D2BEB4F0E78B348F15D99BED298E571BE36FBE84FAFF004238FE55F0DD6B68BADEA3';
wwv_flow_imp.g_varchar2_table(727) := 'E1FD41352D2E4F2E45E3D88F423B8ACAA52523E8326CFAAE0A4A12D69F6EDE87DD6D264E0D343F4CF4AE4FC1FE2BB0F18E9DF6AB42239E303CE873CA7B8F55F435D460AF5AE3E5B68CFD3A86229D7A6AAD2778B2C2BFA573BE27D034DF1369AFA66A2300';
wwv_flow_imp.g_varchar2_table(728) := 'F2AE3AA37623FCF4AD9DE7B53F2318342D3543AB4E3560E9CD5D3E87C37AFE857FE1CD524D2B505C3C7D08E8CBD88F6358D5F5A7C45F072F89F4B13D98FF004BB607CBFF00697FBBFE15E43E18F853ADEAECB71AB03656E7FBC3F787FE03DBEA7F235D91';
wwv_flow_imp.g_varchar2_table(729) := 'AAB96ECFCBF1D9057A78AF61462DA7B7A7E5A1C7F85FC29AB78B6FFEC3A6280AA33248DC222FA9FE82BEB6F0AF8574BF0A69BF61B11B98F324847CCE7FC3D076AD2D1F43D3340B15D3F4B88471AE3A7527D4FA9ABEDB47038AE7A9579B4E87DAE4B90D3C';
wwv_flow_imp.g_varchar2_table(730) := '145549EB53F05E84BB81A3700298BD38ACBD5F58D3743B23A86AB288A25FCC9F403B9ACADD11ED55A91A71739BB24375BD774CF0FD81D435493CB8C74C0E49EC00F5AF90FC61E2FD43C5FA8FDAEEBE4863E22887445FF13DCFF4A9FC6BE33BDF186A0259';
wwv_flow_imp.g_varchar2_table(731) := '07976D0E44310E8A0F73EA4F7FCBA57175DB4A9F2AD773F33CF33B962E7ECA9694D7E3FD740A28A2B53E7428A28A0028A28A00F6CF8277AB0EAF79638E66895B3E810FFF005EBE92E878AF8E7E1DEB0345F155B4D236C8A5CC4F81D43741F9815F626DDB';
wwv_flow_imp.g_varchar2_table(732) := '83ED5C75E3EF1FA5F0957E6C13A7FCAFF32C03B453379538A84BF18A667B56291F4F73CD3E28781A4F125A2EABA52EEBCB75C151FF002D1076FA8EDF957CA6CAC8C518608E315F7E47215FE95E55E39F8636BE2495F56D20ADBDE372E08C239FC3A1F7AD';
wwv_flow_imp.g_varchar2_table(733) := 'E954B7BACF8EE21E1F95693C56197BDD57F91F2BD15ABAB689AAE8773F64D560681FB6E1C11EC7A11F4ACAAEB3E0250717CB256614515ADA1E8B7DAFEA71697A7AEE790FE0A3B93E80501084A72518AD4FA07E0C698D6FA0DC6A72A63ED12808DFECC639';
wwv_flow_imp.g_varchar2_table(734) := 'FD48AF6C0460564E93A65A68BA6C3A659AE2385401F8753F8D68A0C8DB5E7CE57773F62CB308F0B85A745EE916176E38AE47C79E25FF00846FC3535D291E7483CA8C67077377FC3AD75EA31D78FE95F20FC4CF16AF8975C30D9B66D6D729191D18F76FF0';
wwv_flow_imp.g_varchar2_table(735) := 'F6A74A1CD238F3FCC96130AF95FBD2D17F9FC8F3727273494515DE7E4E1451450015F55FC2CF0CFF0063680B7F70B8B8BCC39CF64FE11FD7F2AF34F86FF0EE6D66E63D6B5B8F6D8A7CC8ADC79C47FECBEA7BF41EDF506C08A062B9ABCFEC9F73C2B94C94';
wwv_flow_imp.g_varchar2_table(736) := 'BEB9555BF97FCFFC866EED4E5C67150B64547E61FE1AE5B1F7573E7EF8E0FA936A9691BC645A2C7F23FF000B39FBC3DB1C0C5785D7DDF7F6363ABD8B586A312CF0BF546E9C7F2FA8E95F3BF8B3E116A3A7C8D77E190D756E79F28FFAD5F6F46FC39F6AEB';
wwv_flow_imp.g_varchar2_table(737) := 'A3555B959F9F71164789F6D2C553F7A2FEF5F2EC78C51524B0CB048629D0A32F0548C11F85475D07C6DAC14514500145145007AB7C1DD47EC5E2F5B56CE2EA368C28EEDD47E55F55B156EB5F14F81AF9F4DF16E9F771F55940F4EBC57DAE117B76AE4AFA';
wwv_flow_imp.g_varchar2_table(738) := '347E8FC1F55CB0B3A7FCAFF342AFCBF7AA75C1A836EE6069CE708715CE7D7A3E76F8E9704DD69D6A3A08DDC8F424E3FA5781D7A7FC5DD4D2FF00C652C310C2DAA2C38ED903922BCC2BD0A6AD147E3D9DD65571D566B6BFE5A7E814514559E50514514005';
wwv_flow_imp.g_varchar2_table(739) := '145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(740) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28047B2F85FE155BF88341B7D665BD688CDBBE4080E369C7A8AE8FF00E146DA7FD045BFEFD8FF001AEE7E1A0C781EC0FF00BFFF00';
wwv_flow_imp.g_varchar2_table(741) := 'A157784000D724AAC9367E9797E4180A986A739D3D5C53DDF63C20FC0FB41D3516FF00BF63FC69A3E07C07A6A27FEFDFFF005EBDD800064543BB353EDA476FFAB7977FCFAFC5FF0099E1E7E0743FC3A8FF00E43FFEBD30FC0F41FF00310FA7EEFF00FAF5';
wwv_flow_imp.g_varchar2_table(742) := 'EECA79A900EE68F6B2EE1FEADE5BFF003EBF17FE67840F81D1639D40FF00DFBFFEBD49FF000A36DBB6A07FEFDFFF005EBDDD7DE949C51ED661FEADE5BFF3EBF17FE6780B7C0F8C74D47FF21FFF005E9BFF000A4621FF003103F847FF00D7AF7DF948A888';
wwv_flow_imp.g_varchar2_table(743) := '39E3A53F6B227FD5BCBBFE7D7E2FFCCF07FF00852F68BFF2FCDFF7C0FF001AD1D3FE1059D8DE457A97D26E8583AE100E579AF642BCF4A911428F9A93AB2B6E54787F2F5B52FC5FF98C765DE4F41DA955BB8A465069301063D2B23D81E58119AA7751C373';
wwv_flow_imp.g_varchar2_table(744) := '6EF69728B24720DACAC01523E952E3B8A064F6A60ECD72B5A1E677FF0009BC297F299A012DAE7276C4DF28FC181E05623FC12D3DBFD5DFBA8F7407F962BDAD0718A77CA1B156AA4BB9E554C8B2F9BBBA4BE575F91E167E085BFF000EA27FEFDFFF005E8F';
wwv_flow_imp.g_varchar2_table(745) := 'F851F176D40FFDFBFF00EBD7BA9A50F8E074AAF6B233FF005732DFF9F5F8BFF33C27FE14747FF4103FF7EFFF00AF47FC28E8BB6A3FF90FFF00AF5EF0B9072694919A5ED67DC3FD5BCB7FE7D7E2FF00CCF083F03221D352FF00C87FFD7A69F81A83FE623F';
wwv_flow_imp.g_varchar2_table(746) := 'F90FFF00AF5EEF938E29BC8C0A3DACFB87FAB796FF00CFAFC5FF0099E11FF0A387FD043FF21FFF005E907C0F5FFA08FF00E43FFEBD7BB8639C5286E7147B597717FAB5977FCFAFC5FF0099E13FF0A4220706FC9FA27FF5EA54F81F6A7EF6A0D8FF00707F';
wwv_flow_imp.g_varchar2_table(747) := '8D7B903CEE34E048147B590D70E65CBFE5D7E2FF00CCF29D13E13C7A15F26A3A7EA93452C7D0AA0E9E84771ED5EACE76B5381ED501E7AD4B6DEE7A184C0D0C2A71A11B2F563FDBA534022A30C7A528DD9A93A89D481FD29C0FCC5C9E6A2E84526714304C';
wwv_flow_imp.g_varchar2_table(748) := '95A40DC526E5C6DA84B0519A6024F34587CC5E8CC4BCC8091E838AF29D7BE1E3F88AE7ED5AA6A32BB018550A02A8F615E91BDB38A0B7CD9A716E3B1C78AC251C44546B2BAEDAFE87893FC12B527F777EC3EA83FC6A31F03E3278D43FF21FFF005EBDCD78';
wwv_flow_imp.g_varchar2_table(749) := 'A9378DB8ABF6B2EE79DFEAE65CFF00E5D7E2FF00CCF0AFF851F174FED13FF7EFFF00AF4DFF0085211FFD040FFDF1FF00D7AF770D9E5BB500D1ED67DC3FD5CCBBFE7D7E2FFCCF07FF0085250FFD040FFDF1FF00D7A70F82111E9A81FF00BF7FFD7AF746CE';
wwv_flow_imp.g_varchar2_table(750) := '3029CBC2D3F6B2EE1FEAE65DFF003EBF17FE67857FC28E8FFE8207FEFDFF00F5E94FC0FB71FF0031027FED9FFF005EBDE46070298481C76A3DAC86B8732EFF009F5F8BFF0033C462F829611B066BF9323FBA8057B52621896204B6D50327AF14642F351B';
wwv_flow_imp.g_varchar2_table(751) := 'F5E2A1CDCB73B7079761F0B7F610B5FD478C6EC8A7295238A854006A703B0E2A5A3B450A01C8A90363E53C5203CD37E942452656BDD3F4FD4EDDAD6FA25990F50C0115E71A8FC1FF0009DE12F6BE65A36303636533EA4303F9022BD400CF26A3CED1CD34';
wwv_flow_imp.g_varchar2_table(752) := 'DC763931397E1B11FC6A699E2171F036CD4E6DF5638FF6A0C7F27AF4CF0C784B46F0ADA0B7B05CC8C3F792B7DE723F90F415D0F5E3F2A76D0064D54A6DAB3673E1726C1E1A7ED2942CFEFF00BAE586718C544AF5167E5C6694607159A47A4D947C43A5C9';
wwv_flow_imp.g_varchar2_table(753) := 'ADE94DA5C374F6A25E1D90024A7A7B579149F042C47DCBF7FC5057B764014D2C58735A466E3B1E762B2AC2E265CF5E177EACF0BFF8523076D40E3FDCFF00EBD21F8211E32BA81FFBF7FF00D7AF732FDA8593078A7EDA472FFABB977FCFAFC5FF0099E2D0';
wwv_flow_imp.g_varchar2_table(754) := 'FC11D3F03CDBF909EE04607F5FE95D7E8DF0C3C29A34A27F24DCBA90419F0C063FD9C05FD2BBF0EA3A5377678A4EA49F536A39260293E685257F3D7F3265618000C01C7E54E76C8CD41827A548071F3541EA11B2E304D478CB7B55920F961883B7A67155';
wwv_flow_imp.g_varchar2_table(755) := '981CE6900E1F29C8A9378FE2AAC18AD0CDF3531A919DABF87742D75047AB5B24D818048C301E8187207D2BCCB51F82BA34A73A6DD4B6FF00ECB8120CFE1B4E2BD8C383D3B53771C715519B5B1E7E2B2BC1E235AB4D5FEE7F81F37DF7C16D7A166363736F';
wwv_flow_imp.g_varchar2_table(756) := '320E992509FC307F9D73DFF0AB3C6D9C25A838FF006D47F322BEAE2E73C53CC9FDE02B4F6D23C89F0A609FC2DAF9AFF23E4DFF008559E37FF9F41FF7F13FC6ADDBFC25F17CCC16448A2FF79BFF008906BEAC57E33814BE60C60D1EDE44C784B06B794BF0';
wwv_flow_imp.g_varchar2_table(757) := 'FF0023C37C3BF07DEC2F61D4354BD1BA170DB225E0EDFF0068FF00857BA994039E951023B547CB56729736E7B980CBA86120E1415AE5D4914D666B9AC41A1E9936A97046D854900F193D8559048381C62BC17E31F8A239045E19B46C953E64FE99FE114A';
wwv_flow_imp.g_varchar2_table(758) := '10E69588CDF1EB0985954EBB2F53C2EF2E65BDBA92EE6397918B1FC6AB51457A07E3EDDDDD85145140828A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28';
wwv_flow_imp.g_varchar2_table(759) := 'A0028A28A0028A28A0028A28A00FFFD6FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A28047D8BF0DF0';
wwv_flow_imp.g_varchar2_table(760) := '3C0D603D9FFF0042AEC8B8C715C77C3819F0469E47F75FF9D75ECBFDDAE09FC4CFD932DFF73A3FE18FE4264600148012734DD9B7DA9C0FF0D49DAAE4AA3152039C1F4A62AEDE69DC76A0A1FBC67DA9A5B279E94DEA691B038A091DC7514D6238C503079E';
wwv_flow_imp.g_varchar2_table(761) := 'D4D2A3340C0673526E07B5409C9E2A507140873141C0AE07C57E3DD23C2D7B6F6772A65795879814F2919FE2FAFA0AD9F157886CFC35A3C9AA5C952E388E32705D8F61FD7D057C6DA8DFDCEA97D2EA17877492B6E3FE03D876ADA952BEACF97E20CEDE15';
wwv_flow_imp.g_varchar2_table(762) := '2A345FBFF92FEBF03EE9B7F2E78D6581832B00C197A107D3DBD2A46888E178AF9E7E17FC438B4F09E1CD7E5D900E2094F44FF65BFD9F4F4FA57D1990C3D41191DC63DBDAB39C395D99EB6579952C6D25386FD5762A9C0E3BD070BC8A95940E6A1603A8A8';
wwv_flow_imp.g_varchar2_table(763) := '3D1118927141E0628C64E48A5DA0FD29809B8F6ED46FE78A42314A065726818A09C7B507AD1C8181D294292727B531A18318F7A72F1F7A90A8FE1A72E09CB5004808029DD53029BC29CAD2EEDBEF520871E5768ED51F39C0A7EFC1CAD347CEE157927B0A';
wwv_flow_imp.g_varchar2_table(764) := '621A1706A68A19256D8A393D0561EBBE24D0BC37119357B8489B07083990E3B051FD715E0FE28F8C7A96A10BE9FE1D4369137065CFEF587B765FC39AB8D3948F271F9D617089A9CAF2ECBFAD0FA395A0994B452248AAC509420ED65EAA71D08F4A0C78AF';
wwv_flow_imp.g_varchar2_table(765) := '8BFC33E2ED63C2D786E74F7DC8FF00EB226E51C7B8F5F423915F4B786FE21E81E22558A393ECF391CC52103F23C03FA1A73A528EDB1C795F1150C57B953DD9F6E9F23B6D9DAA33C1C54EB8071D0D35D73C8ACAE7D09113EB4A7D45274A6F0714C43F38E2';
wwv_flow_imp.g_varchar2_table(766) := '9324702976E075A61A1012E4E29CA722A351CF152E541A004C8069C1BD2A33B69CB8E8281920CB0A677CF6A7AAF1C534F2280226DB4DE94EDB8142A1C500355B8C77A7EE1D693000C8A070334C4C786ED4AAFCFB543BB039A78E46DA010FCF1F2D3580CE';
wwv_flow_imp.g_varchar2_table(767) := '28C7CBC76A0AE40C521DC0118C1ED51938391411DBA53307A0A042925B83C52938A403039A5FA50805CE7AD2EECF34CC91C50076E94C0051BBDA8C11D293048E295807AF1532018A817D2ACAE0503448B8CF3493DC416703DD5D3048D06E663D0014D69E';
wwv_flow_imp.g_varchar2_table(768) := '086279EE1D638E31B9989C003DEBE65F88FF0011CF8898E8DA312B62A7E66E86523F92FA0AAA70723CCCDB35A582A577F1745FD743423F8B737FC260F7D2061A638117943B28E8E074DDFD38AFA0ADE6B7BFB75B9B560E8E372B2F420FA57C1D5EB3F0E7';
wwv_flow_imp.g_varchar2_table(769) := 'E21FFC236E349D5C96B173C30E4C44FA0EEBEA3F2AE8A94B4BC4F91C9788650AAE18A7EECBAF67FE5F91F4D3A05E0D447D3B54B15D5B5EC29796AEB24520CA3A9CA91ED48EB9EB5CA7DFA69A4E3B091E06714BB4F5A6A7E54FCE467A50047C014D0C7A7A';
wwv_flow_imp.g_varchar2_table(770) := '53A4C638A67CA38F4A621FB8FD2933B8D201EBCD3F6E4F1C52B9561E39E071522FCA295476F4AAB7B756BA7DAC9797CE2286319663D00FF3D051E4129A8C6EF4464F89FC456FE18D1DF569C8DC3E5897FBCFD87F9ED5F18DEDE5C6A37725F5DB6E92562C';
wwv_flow_imp.g_varchar2_table(771) := 'C7DCD75BE39F184FE2CD4F7C794B4872218CFA7A9F735C457652A7CA8FCBB3FCD7EB95AD0F823B7F98514515A9E0851451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(772) := '514005145140051451400514514005145140051451401FFFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(773) := '0A28A2803E9FF0078BFC3BA7784ED2C6FAEE38A48C36558E31CD763FF09BF8489E2FE1FCFF00FAD5F17D158BA29BB9F5387E2AC451A51A4A11B4525D7A1F688F1AF84BFE82107FDF5FFD6A9078CBC264FF00C8420C7FBDFF00D6AF8AA8A9FABAEE6FFEB9';
wwv_flow_imp.g_varchar2_table(774) := '623FE7DC7F13ED83E36F08A8E75087FEFAA43E37F090EBA843F9D7C51451F565DC3FD71C47FCFB8FE3FE67D9EFE3CF088F97EDF17E7FFD6A4FF84DFC26E302FA1FCEBE31A29FD5D0BFD70C4FFCFB8FE3FE67DA6BE2FF000B9FBB7F07FDF5FF00D6A7378B';
wwv_flow_imp.g_varchar2_table(775) := 'BC31FF003FF6FF00F7D7FF005ABE2AA297D5E21FEB8623FE7DC7F13ED0FF0084CFC26A39BF83F06FFEB52C9E38F08244646BF87E519E0E4F1ED5F175142C3AEE1FEB8622DFC38FE3FE675BE32F15DCF8B35537920D90C7F2C51FF757FC4F7AE4A8A2B74A';
wwv_flow_imp.g_varchar2_table(776) := 'DA23E52B569D59BA951DDB0AEF7C33F117C45E198C5A42E27B6073E54BC81F43D47E15C1514349AB31D0AF528CB9E94ACFC8FA534DF8CDA25C61753B792D8F72BF3AFF00435D65AF8FBC2379868AFA35CF67CA1FE55F1FD1593A113E868715E360AD2B4B';
wwv_flow_imp.g_varchar2_table(777) := 'E5FE563ECEFF0084CBC280E1AFE0FC1BFF00AD40F18F84FF00E82107FDF5FF00D6AF8C68A9FABC4E9FF5C311FF003EE3F89F682F8C3C2D8C7DBA1FFBEA9E3C5FE15031F6E87FEFAAF8B28A7F575DC1718623FE7DC7F13ED45F1878576E3EDF07FDF54BFF';
wwv_flow_imp.g_varchar2_table(778) := '00097F85BA0BF83FEFAAF8AA8A5F575DC7FEB8E23FE7DC7F13ED1FF84CFC263FE5FE1FC1AABC9E3BF09C4407BE8B9F4E6BE36A29FD5D09F18E27A538FE3FE67D823E24F82D07CD7CB9F646FF000AC69BE2F784222557CF931FDC403F9D7CAF450B0F1309';
wwv_flow_imp.g_varchar2_table(779) := 'F16E35ECA2BE47BF6A1F1AA30AC9A5D8F39F95A56E31FEE8AE1B55F8A5E2FD4D5E28E716B13E3E4846DE9EFD6BCEA8AD1538AD91E5E233AC6D6D2751DBCB4FCAC492CB2CF2196662ECDC9279351D14559E585038E9451401DAE8BF107C51A1858A1B8F3A';
wwv_flow_imp.g_varchar2_table(780) := '15FF0096528DEBFF00D6AF4BD3BE35C2405D5AC48E3EF42DDFE8D5F3FD150E9C5EE8F4F0B9CE330EB969D476EDBAFC4FA9A0F8A7E0EB8E5E59623E8F1FF506B513E20F83D8E16FD31EEA47F4AF9168ACDE1E27AB0E2DC62DD45FCBFE09F630F1B7849883';
wwv_flow_imp.g_varchar2_table(781) := 'F6F8BF3FFEB54A3C65E13278BF87FEFAAF8D28A3EAE8DBFD6FC47FCFB8FE3FE67DA2BE2FF0A15C0BF87FEFAA61F17F8557ADF43FF7D57C63452FABAEE0B8C311FF003EE3F89F657FC26DE13538FB745F9FFF005A9E9E35F09F1FE9F0803DFF00FAD5F195';
wwv_flow_imp.g_varchar2_table(782) := '14FEAE83FD6FC47FCFB8FE3FE67D9A7C75E1343FF1FD17E7FF00D6A7278DBC26E3FE3FA21F8D7C61451F5741FEB8623FE7DC7F1FF33ED3FF0084CFC27FF3FF000FFDF5519F19785739FB7C3FF7D57C61452FABAEE1FEB7E23FE7DC7F13ECCFF84CBC27FF';
wwv_flow_imp.g_varchar2_table(783) := '0041087FEFAA43E32F0A7F0EA10FE75F1A514FEAEBB8BFD6FC47FCFB8FE27D943C67E15FE2BF87FEFAA078CBC2A0E7EDF0FE75F1AD147B05DC1717E23FE7DC7F13ED15F18F858F4BF87FEFAA9878BFC2C0605FC1FF007D57C51451EC1771FF00ADF88FF9';
wwv_flow_imp.g_varchar2_table(784) := 'F71FC4FB4E4F1978557FE5FE1FFBEAAA1F18F8589E2FA1C7D6BE37A297D5D770FF005C311FF3EE3F89F648F18F85875BF847E34F1E31F09F6BF87FEFAFFEB57C67453FABAEE1FEB7E23FE7DC7F13ED15F16F854FFCBFC1FF007D53FF00E12AF0BE3FE3FE';
wwv_flow_imp.g_varchar2_table(785) := '0FFBEEBE2BA297D5D771FF00AE15FF00E7DC7F13ED61E2AF0C118FB7C1FF007D8A89BC55E18FBBF6F83FEFB15F17514FD82EE1FEB857FF009F713EBDB8F889E0DB43B1EF55BFEB9A96FF000AE4B52F8CDA3C28574CB692771D379D89FA735F37D14D5089';
wwv_flow_imp.g_varchar2_table(786) := 'CB5B8AB1B3568DA3E8BFCEE75DE24F1B6BFE283B2FE5DB00395853841F877FC6B91A28AD524B447CF55AD3AB2E7A8EEC28A28A66675BE19F1A6B7E1693162FBA063F342DF70FF81F715EF7A1FC54F0DEAA8B15E936731C0C3F2B9F63FE35F2BD159CA9C6';
wwv_flow_imp.g_varchar2_table(787) := '47AF97E7789C27BB0778F67B7FC03EEE82486EA3F3AD1D6441DD0E47E94FFBC38E71D857C3FA7EADA9E95279BA6CEF01FF0060E2BBCB3F8B5E30B6C0B8923B955ED2A03FCB158BA0FA33EA70FC5D41AFDF5369F96ABF43EA20B83486323B715F3E41F1AB';
wwv_flow_imp.g_varchar2_table(788) := '541C5D58C2DC7F0652AD37C6B9C8C0B15FFBECD47B199DF1E26C03D799FDCCF7B45F41D28DD83EE6BE77B8F8CFA99016CECA14C75DF97CD72F7DF13BC61788624B816E8DD442A169AA1232ABC57828AF7137F2B1F4EEB7E21D23C396DF68D62658B8F953';
wwv_flow_imp.g_varchar2_table(789) := 'ABB7B05EBFCABE5FF19F8F351F1649F6703C8B3439488773EADEA7F957137173717731B8BA7691DBAB31C9A82B7A74944F94CD73FAD8C5ECD7BB0ECBF50A28A2B53C00A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2';
wwv_flow_imp.g_varchar2_table(790) := '8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD0FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(791) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(792) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(793) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(794) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2BE80F06E97A6CBA05BCB3DB44';
wwv_flow_imp.g_varchar2_table(795) := 'E594E4B264F5AF2DF18F875B40D4CF943FD1E524C7EDFECFE1FCAA14D3763B6B60674E946AF47F81C8D145156710515BFE1CD0A7F106A4B6517CA83E691FB2A8FF003C57B85E7873448B4B9E28AD631B216DA76F3F28E2A65248EDC360275A2E6B448F9C';
wwv_flow_imp.g_varchar2_table(796) := '28A28AA38828A28A0028A28A0028AF50F87BA15B5D2CDAA5F46B201FBA8D186464F53F80E3EB5BBE3CF0CD9FF620D4F4E85226B6237ED1B728DC7E383F90A8E757B1DD1CBE6E87B6E878951451567085145140051451400515BDE1EF0F6A1E24BEFB1D88';
wwv_flow_imp.g_varchar2_table(797) := '0028CBBB70A8BEA7FA0AF68B4F02F8774585679C2DC15E1A49F88F9FF67F954B92476E1B0152B2E68E91EFD0F9E68AF7F5F10F84AC13CA827880F448F207E948D178375BC42860999FE63B7E471DB1FF00EAA9E7F23A3FB323B46AC6E780D15E95ADFC3F';
wwv_flow_imp.g_varchar2_table(798) := '9EDE26BAD1C9955464C67EF71E9EBF4AF35AB4D3D8E0AD879D1972CD5828A28A6621451450014514E45676088324F000A006D15F4968BE1ED3F4EB082D65B68E491546F2E80FCFDFF0AF13F17690346D766B68C6236F9E3FF75BFC3A544669E8776272F9';
wwv_flow_imp.g_varchar2_table(799) := 'D1A719BEBF81CCD14515670851451400514574DE10B4B6BDD7A1B7BB50E843641E9C0A0BA70E6928A399A2BE859AD7C29A7055BB8EDE22C380DC640A6F99E08231BAD4567ED3C8F4BFB2EDBD489F3E515F433F87BC25ACE1228E16DBCE606C1C7BE2B84F';
wwv_flow_imp.g_varchar2_table(800) := '107C3AB9D3E3373A5399D1464A11F30C7A7AE29A9AD8CAA65B5631E68D9AF23CD28A28AB3CF0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A';
wwv_flow_imp.g_varchar2_table(801) := '2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(802) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803E80F09DD35B785619D406F2E391B07A1DB938AD22BA7F8D3C39B5B8F35783FDC9';
wwv_flow_imp.g_varchar2_table(803) := '17FC3F9563F86429F05E0F6865FE46BCE3C1FE243A25F79770C45BCBC363B1EC7FCF6AC396F768FA3FAC4611A50A9F038D8E5EFACAE34EBB7B2BA5DB2467045578D1A4711C63258E0015EEFE31F0D8D7EC3FB4ACB1F68B74DC00FE341D87D3A8F6AC6F87';
wwv_flow_imp.g_varchar2_table(804) := 'BE1931AAF88AE9724F16E9EFD3763F415A29AB5CF365974D57F64B6FD0E8F47B0B5F077875E5BBC07C799311EBD947D3A0ADE8F50FED1F0EFDBF68432D93B103D715E45E3FF11B5FDEFF00645AB868203F315E8CFF00E03A0AF47D2DBFE28B888FF9F271';
wwv_flow_imp.g_varchar2_table(805) := 'FA56728E9767A746BAE77469FC3147CE7451456E7CD85145140054D6F04B733A5B4032EE4281F5A86BD2BE1D691E75E3EB332FC907C89FEF9EE3E82937646D87A2EAD48D3477988BC17E16CB9F9A25217FDA95BD3FCF41573C2DAC43E22D041D4479A706';
wwv_flow_imp.g_varchar2_table(806) := '1B807AB16EFF0088FE55E75F12B56336A09A346D95B71B9F1FDF61FD071593E04D5C69FAB7D8E66DB15D0D9EC1BF84FE7C7D2B3E5F76E7B3F5C8C312A92F817BA72DA9D8C9A66A13584DF7A262BF5C551AF57F88FA437EEB5A45C13FBA97EA3EE9FCB83F';
wwv_flow_imp.g_varchar2_table(807) := '415E515A45DD1E3E268FB2A8E01451453300A72233B04419278029B5D27842DE2B9F125A4530F977E7F15191FCA82E9C39A4A27B268F0D97827C3AD25EF55F9E503AB3F4007F21F9D78BF883C4BA9F88AECDC5E36107DC897EE20F402BBFF899348B6767';
wwv_flow_imp.g_varchar2_table(808) := '071B656763FF0000007F5AF20ACE0BA9E966359C5AC3C348C45C9A50CC0820F23A5368AD0F28F5CF0578AA4BB91747D49FF787FD4C87BE3F84FBFA7E559DF103C3B1D94A9AD5A0012738914767F5FC7F9D79D5BCD25BCE97109C346432FD57A57D19E2CB';
wwv_flow_imp.g_varchar2_table(809) := '7593C39790BE3EE6E071DD706B27EEC91EC5197D630D284F78EC7CDB451456A78E1451450015DCF80B474D47571753A9315B61BD8BFF0008F6FF00EB570D5F417876CE1F0F786C497236B2A19E707F41F9616A26EC8EECBA8A9D5BCBE15A99FE24F15FF6';
wwv_flow_imp.g_varchar2_table(810) := '5F882CAD15B314786B81D3EFF407FDD1CD49E3ED13FB474CFED1B75CC96DF31F78CFF875AF15D42F66D46FA5BFB8397958B1FC6BDDFC0FABC7AC68AB6D71F33C03CA907F793A0FD38A96B95268EFA188589954A52DA5B1F3E515B1AF698747D5E7D3CFDD';
wwv_flow_imp.g_varchar2_table(811) := '8D8ED3EABDBF4AC7AD4F0E51717CAFA0514514082BADF039DBE2483FE05FCAB92AEAFC1271E24B7FC7F95296C6F85FE2C3D51BFF001201175699EF19FE75E6B5E97F1279BBB4F68CFF003AF34A987C28DB30FF007890F8E492260F112A474238AF5DF087';
wwv_flow_imp.g_varchar2_table(812) := '8BEE35299349D4DB32F48A4EEDFEC9F7F4AF1FA9ADE692DA74B888ED68C860476C53946E8CB0D889519A944F44F1FF0087D2D255D66CD711CC71200380DEBF8D79AD7D0FE2768AFBC2573373B5A34957B73904715F3C9E0E2943637CC6946156F1D9EA25';
wwv_flow_imp.g_varchar2_table(813) := '14515670051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140';
wwv_flow_imp.g_varchar2_table(814) := '0514514005145140051451401FFFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803D1A0B2F0008';
wwv_flow_imp.g_varchar2_table(815) := '97CE9DCB6067A8E7F2A98D9FC3AED33FE67FC2BCCE8A9B1D8B14969ECE3F71E8CD69F0F81FF5D27EBFE149F62F0016F967703F1FF0AF3AA28E517D6A3FF3EE3F71E9234DF0011FF1F4C3FCFD29874FF010E972DFE7F0AF39A28E5F30FACC7FE7DC7EE3D1';
wwv_flow_imp.g_varchar2_table(816) := '458780C75B86FCFF00FAD41B2F008FF96EFF00AFF8579D51472F987D663FF3EE3F71E882CFC0581FBF7FCCFF008547F62F02E71F6871F9FF008579FD147287D663FF003EE3F71E862CBC078FF5EFFAFF008534D9F810749DBF5FF0AF3EA28E50FACC7FE7';
wwv_flow_imp.g_varchar2_table(817) := 'DC7EE3D045AF80FBCCFF00AFF85733ADC5A347320D198B263E6CFAD62514D233A959495B952F40A28A2998051451401EEDE1C6D9E0B27FE98CBFC8D784D7B9787D3FE28AE3FE794BFC8D786D443767A38E7EE52F4FF23D93C01E281220D1AFDFE74FF524';
wwv_flow_imp.g_varchar2_table(818) := 'F703F87F0ED5ABE33F15C5A3D9FF006769A42DC48BB7E41811A7F8FA5784C6EF1389233B597A11C629D34F35C48669D8B31EE68E457B847319AA3EC96FB5FC88C7DEAFA174904F84211DBEC6FF00CABE7A5EA2BE8AD1C7FC51F09F4B37FE54AA6C5E57F1';
wwv_flow_imp.g_varchar2_table(819) := '4BD0F9D28A28AD0F2C28A28A00722348E234192780057D33A2E99FD81A4456D6E9BE58632E54FF0014A7B7D338FCABC7BC05A37F68EADF6C947EEAD70DEC5BF845767E31F16DCE8B711596984799B77C85867AF41594F5F751EBE014695375E7E88E3EE7';
wwv_flow_imp.g_varchar2_table(820) := 'C11E26BBB87BAB8119790EE6258753508F01F892360EAA808E461C718A69F1FF0088CFF1A7FDF2293FE13EF11E31BD3FEF9155EF185F07FDEFC0F6992C25D5F443A7EA3C3CF18129F471DC7E201AF9A6E6DE5B4B87B59C6D78C9523E95ECFE04F14DE6B7';
wwv_flow_imp.g_varchar2_table(821) := '7F2E99A9105D937C5818FBBD47E5D2B0FE25E8C6DEEE2D6231F2CC363E3FBEBD3F31FCAA63A3B33A31918D6A2AB53E9A1E5B451456A78E15D1F846EA3B2F11DA4F2F0A1F6FFDF4315CE52AB1460CBC11D28B154E5CB2525D0F64F8936724DA6DB5EAF481';
wwv_flow_imp.g_varchar2_table(822) := 'D948C740F8E7F318AF1AAFA2743D4ECBC53A2B4777F30913CBB85EE1BD7FA8F7AF19F10F866FFC3F73B251BE06FF0057281F2B0FE87DAB3A6FECB3D3CC68F3358887C2CE728A29402C76A8C9AD0F28B1656B2DEDDC5656E3E795822F6E5B815F4278CEE4';
wwv_flow_imp.g_varchar2_table(823) := '41A05E39C0254201F5C0E2B94F037863EC07FB67545C4C46218CFF000E7F88FBFA0FC7D2B17E206B91DD4E9A35B1052039908FEFFA7E02B27AC925D0F628C7EAF8694E7BCB448F37A28A2B53C70A28A2803A7F09690358D6638A519863FDE498FEEAFF00';
wwv_flow_imp.g_varchar2_table(824) := 'F5F02BD6FC5DA7EA7A8694BA769832D2366424E0055E82A8781348163A52CF2E11EE88725B80231D3FC6B91D43E226B3F6D945894106E223057385ED593BB7A743DBA6A9D0C35AA7DAEDD8CF1E00F111E3627FDF62BAEF06F8735DD0B57125DA81048A56';
wwv_flow_imp.g_varchar2_table(825) := '4DAC0FD0FE15C81F1F78909C89107D14503C7DE245E922FF00DF22A9A91CF4E784A72528F369E8769F133491716D0EB708F9A202393E9DBF2E95E2F5F46681AADBF89B4302EB04BA1867F627BFF223E95E07AA69F3695A8CDA74FF007A162BF95283E819';
wwv_flow_imp.g_varchar2_table(826) := '8D35755E1B48CFA28A2B43CC0AEABC1433E23B7FC7F9572B5D6F81FF00E465B7FF00817F2A4F636C37F161EA8DBF88C7FD32DBFEB99FE75E6F5E93F1186DBAB5FF00AE67F9D79B5287C28D71DFC79054F6B03DD5CC76D1F5760A3F1A8E38E49584712962';
wwv_flow_imp.g_varchar2_table(827) := '7A002BD8FC17E0D9F4F95757D5976CBFF2CA33D467B9F7F4143764461B0F2AB3518A37FC6061D37C2D3DBE78D8B0A63A1C1007E8335F3D57A77C46D6D2E2E1746B66CAC4774B8E9BC7007FC0467FC8AF31A54D591BE63554AADA3B2D028A28AB3802BAED';
wwv_flow_imp.g_varchar2_table(828) := '2ED7C2CF668FA94CCB29FBC07415C8D14AC5D39A8BBD933D07EC9E02C7FAF7FD698D67E04FE0B87FD7FC2B81A29729D1F595FC8BEE3BF5B3F0267E6B8931F8FF0085486CFC03DA77FD7FC2BCF28A3943EB2BF917DDFF0004F43167E02FF9EEFF00AFF852';
wwv_flow_imp.g_varchar2_table(829) := '8B2F019FF96EC3F13FE15E77451CA2FACC7FE7DC7EE3D15EC3C063A5CB7EBFE1507D8BC0C3FE5E1FF0CFF8570345160FACAFF9F71FB8EFBEC5E06FF9F87FF3F853859F80FF00E7E24FD7FC2BCFE8A2C1F595FF003EE3F71E83F64F010FF96F27EBFE1486';
wwv_flow_imp.g_varchar2_table(830) := 'D7C078E267FD7FC2BCFE8A2C1F595FF3EE3F71D5EAF6FE178ECCB6932B34B91807D2B94A28A69184E7CCEF6B7A0514514C80A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A';
wwv_flow_imp.g_varchar2_table(831) := '2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD4FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(832) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803D6347F1169169E17FB04B2812F96EBB71DC8E2BC9E8A2928D8DAAD773514FA2B0514514CC451C1AF67D3BC53A243E174B07980956D9A3DB8EE474AF17';
wwv_flow_imp.g_varchar2_table(833) := 'A2938DCDE8622549B710A28A2998051451401EBDE11D6F41D1B47105C4E3CC725DD71F90FCB8AF32D5B519B56D465D427EB21CFD076FD2B3A8A9514B53A2A622538469F4414514551CE5DD3AFA7D32FA1D42D8E1E160C3F0AF67D7BC41E1CF10E912DBF9';
wwv_flow_imp.g_varchar2_table(834) := 'E9199543229FE071C81F874FA5785D152E274D0C4CA9C650B68C28A28AA39828A28A00D6D1F59BED0EEFED762D838C329E5587A115EBD61F10343BF83C8D417C9C8F991C6E43F4FF00EB8AF0BA2A5C533AB0F8CA94748EDD8F789F4EF02DFCFE6816F96E';
wwv_flow_imp.g_varchar2_table(835) := 'D1C9B47E55A90687A3E8D19BA8EDD6308B9DD8DC71FE7D2BE73AF4DF07F8DD6C10695AE166B7E8920E593DBDD7F9544A0EDA1DF87C65272F7E0979D86EB7E3A668DAD746531EEE0CADF7B1FEC8EDF5EB5E6BD79AF6EBAF0BF87B59956E2DDD7F7878F298';
wwv_flow_imp.g_varchar2_table(836) := '7CDF8570FE2ED3F47D384505811E60272A0E703DFDF35516B64618BA555DE75249AE87114514559E6855ED362B496FA28EF9FCB8770DC7D87F9C551A281AD0F62F11F8BF4F5D2A4B6D1E557798795C0FBA9C671E9E95E3B4514A314B636C462255A5CD20';
wwv_flow_imp.g_varchar2_table(837) := 'A28A29981DCF81B5E8347BE921BD6DB04CBD4F661D29FE3BBBD2752BC8AFF4C956425763E060FCBD0D707454F2EB73A7EB32F63EC5AD028A28AA3982BA4F095E5B69FAEC37576DB1141E7F0AE6E8A4D154E7C92525D0F71D4354F04EACC925FC88E50606';
wwv_flow_imp.g_varchar2_table(838) := '73C035457FE15C8FF9E7FAD78E5153C9E6773C7DDDDC23F71EF307897C1BA229162E830B8FDD47C9F6CD72BAE7C469EE51AD744430A9E3CC6FBFF87615E61450A0899E6155C792364BC85249393494515670851451400514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(839) := '514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFFD5FF003F';
wwv_flow_imp.g_varchar2_table(840) := 'FA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(841) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2801EB23A1CA123E94D249393494503B85145140828A28A0028A28A0028A28A0028A28A0028A28A0028';
wwv_flow_imp.g_varchar2_table(842) := 'A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028';
wwv_flow_imp.g_varchar2_table(843) := 'A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFD6FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(844) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(845) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(846) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD7FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(847) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2B4AD747D52F6D64BCB481E48A2FBCCA381493E93A9DAD9C77F7103A4327DD72383415C92B5EC67514574DE10D22D75BD7A2D3AF33E5B06CEDE0F028D874E0E725089CCD15D578C746';
wwv_flow_imp.g_varchar2_table(848) := 'B4D075936365BBCBD8AC377279AE56920A94DC24E0FA0514514C80A28ADAF0FE8E35CD4D34E32AC21813B8FB7603D682A11726A313168AF50B0F86EB7D73776E2FE31F66E060673C6727D0579E59416D25FC76F7927971170ACE39C0F5A49A35A9869D3B';
wwv_flow_imp.g_varchar2_table(849) := '732B5FF429515EE49E11F87EDADC5025D6E8CC2498C4831B8703E6E9D39C578D6A50DBDB6A13DBD9BEF891D951BD403C509955F0B2A4AEDAEDA14A8A28A673051451400515EA7E24F08E93A5F842DF59B50C2773186CB647CCB9E9557C29E15D3357F0F5';
wwv_flow_imp.g_varchar2_table(850) := 'E6A779BBCC84B05DA70384CD4F32B5CECFA8D4F69ECFADAE79B514515471851451400514528049C0A004A2B71FC35AFC73456EF692079C7C836F5ACCBBB3BAB0B86B4BC8CC7227553C5053A725BA2B51457A67877C21A6EABE14B8D627DFE747BF6E0E07';
wwv_flow_imp.g_varchar2_table(851) := 'C833D2937634A1425565CB0EDF91E67451453310A2B63C3D6306A7AE5AE9F739F2E69151B1C1C1ADCF1CE8167E1ED596D2C37796D186F9B9A57D6C6CA849D37556CB438BA2BD475EF08695A678421D5E0DFE7B088924F1FBC1E95E5D4277D82BD09526A3';
wwv_flow_imp.g_varchar2_table(852) := '3EC1451453310A28AD6D0EDB4EBCD5A0B5D565F22DDDB0EFE83FA7F4A0718DDA48C9A2BA6F155868DA7EA421D125F3222809F983ED6F4C8F6C5733422AA43924E2FA0515E8A9E14B06F017FC24B96F3F9EFF002F0FB7A7D2BCEA92772EAD0953E5E6EA93';
wwv_flow_imp.g_varchar2_table(853) := '5E81457A278D3C2DA7681636971625B32921B71FF641FEB5E7742775A0AB519529724B70A28A299905145140051451400515DA781741B2F106ACD697E18C6B196C29C1EA2B9FD6ACE2B0D5EE6CA0CEC8A4655CFA0A57D6C6CE84953557A6C65D15D8F81F';
wwv_flow_imp.g_varchar2_table(854) := '4DD0F54D6BECDAFC8122F2D8A82C103376193D2BA4B2F0CF824DAEA5F6BBF5F32076584EF03E5038207F167A7145EC5D3C2CA71524D7DFD8F2AA28A299CC145145001454912879150F72057A0F8EFC31A778792D9B4F0C3CCC86DC73D00A57E86B0A1294';
wwv_flow_imp.g_varchar2_table(855) := '2535B46C79D515E95E18F09E99AB786EE753BADFE726F09838036AE4718AF35A13E83A942508C652EBB051456D681A336BDA92E9E922C5904E4FB7A0A6670839351898B45686ABA7B697A84BA7B387311C657A567D02945C5D985145140828A28A0028A2';
wwv_flow_imp.g_varchar2_table(856) := '8A0028A28A0028A28A0028AEC3C11A3586B9ADFD8B510C6211B3614ED3C564F88AC6DF4DD72E6C2D322389F6AE79E295F5B1B3A1254955E97B18B457A4FC3DF09E99E266B9FED2DF8882EDD871D7F0AF3E9E248AE9E0CE1558AE7D81A2FD0254251846A3';
wwv_flow_imp.g_varchar2_table(857) := 'D9EDF22BD15E83E2DD0FC31A5E9D6F3E8B71E6C8F8C8DE1B72E3AE07DDE78C579F509935693A72E5614515E86BE0BB33E0DFF8495AEF12E0B6CC0DBC1C6DCFAD17B053A529DF956C8F3CA28A299985145140051451400514514005145140051451400514';
wwv_flow_imp.g_varchar2_table(858) := '514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFFD0FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A280';
wwv_flow_imp.g_varchar2_table(859) := '0A28A2800A28A2800A28A2800A28A2800A28A2801554B10AA324F005745AE78535AF0E450CDAAC6A8B37DDDAEADD3B1C1E2A9F87FCBFEDCB3128057CE4CEEE9D6BD0BE27DBDD97B5BA3CC2BB9323A06CFF00854B7AA475D2C3C6542751F4B1C3E9BE27D5';
wwv_flow_imp.g_varchar2_table(860) := 'B49B0934EB36511C99EA3246460E3D38A5BBF146A97BA4A68D395312639DBF310BD327DAB9DA29D918FB5A96E5BE9B1D4F877C277FE244964B378D045807793DFD300D6A7C3E536FE2D8D5BAA09071EC315D77C27DBF67BB07FBCBFC8D729E0B3B7C643E';
wwv_flow_imp.g_varchar2_table(861) := 'B2FF002A86F747A14A8463EC26B76FF263FE2583FF000912B7AC2958573E13D52D3455D7A431F90DB7807E61BB81C62B7FE24B03AFA7B5BA575FAF46C3E19447D561FE7427648AA9878D4AB5DBE976789DA5ACD7B729696E32F210AA2BD67FE108F0CE89';
wwv_flow_imp.g_varchar2_table(862) := '6CADE25B93BE4E9B5B60E3D060F15C97806DCCDE29B655EABB987E02AEFC454BE8FC419B9CED31AF97E9B7DA9BDEC654210850759C6FAD976469EBFE02B44D31B5AF0ECA648906E284EECA0EEAC3D3D2BCB071D2BE81F867F697F0D4B148329E6388C1EF';
wwv_flow_imp.g_varchar2_table(863) := '95E40FD2BE7F64646D8C304718A20FA0B1B460A34EAC15B996DE875ADE14D422F0EFFC24A27411B0FB833BB04E3D3152F83FC232F89AE19E56315B4580EC3A927A28FF003C57753A9FF855E99FF9E4BFFA1D69780FCD3E099E2D308FB4334C36FF00B5B4';
wwv_flow_imp.g_varchar2_table(864) := '6DC7F4A4E4ECCE9A782A7ED69A6B4E5BD899740F86AC7FB157CA3739DA312B6FCFA7F773ED5E4DE2FF000C1F0D5F88A27324120CA3118231D548F515CD6268A6E72194FE4457B57C4B1237876DA597EF34F93F8C7425CAD6A4C9D3C451A92E45171B5AC7';
wwv_flow_imp.g_varchar2_table(865) := '8D69F6173AA5EC76166BBA490E00FF003D857ACFFC217E10D0ADD13C49747CF939186D831EC304E3DCE2B9FF008610197C4659719585C8CFE03F9552F88DE71F17DD34B9C1DBB3FDDDA318F6A6F7B19508429E1FDBB8DDDEDAECB435BC4FE0386CAC1B5B';
wwv_flow_imp.g_varchar2_table(866) := 'D024F3AD94062BF7B09EA18751FCBF979857D07E03B6BA9FC093DBB2E449E72C63D72BD07E35F3F60A9C1E31441EE89C75084553AB056525B1EF5E3C531780EDE2F47847E49553E1EE0F83EFD7D4C9FF00A2EB4FE21203E0785876920FFD02B17C04DE5F';
wwv_flow_imp.g_varchar2_table(867) := '84EF47FB52FF00E8BACFEC1EACBFDF57F87F43CC740D02F3C437C2CED7E50065DCF455FF003D057AA9F09F8034B74D3F559B3703AEE976139E9C0185F6A4F846D1F9775106552648B703FDDC1C7E02BC935B82FED758B98753044E246DFBBAE6AF7763CE';
wwv_flow_imp.g_varchar2_table(868) := '82A742842AF2293977D958EABC65E0A6F0EAA5FD93196D243B79EA87B03D8823A1AE02BDD6FDA53F0B145EAFCC23882E7B00C71FA57855541E8618FA3084E2E0AC9A4EDD8D5D2746D435A99A0D3937B22EE3C8181F8D56BAB5BBD2EF5AD6E17CB9A16C11';
wwv_flow_imp.g_varchar2_table(869) := 'E8457AFF00C278E068AE8A7FAC0573FEE7FF00AEBCA75BB7B9B5D5EE60BB07CC591B39FAD09EB6154C32861E1556EEFF0081BEDE3EF11BCB6F29917FD1C92005C0248C1CFE15CFEAFAB5DEB77CD7F798DCD80028C0007402B2E8A6924612AF524AD29687';
wwv_flow_imp.g_varchar2_table(870) := '63AB782F50D23484D66596278DF670B9C8DE38EA00AF4FF03A0FF84027F733FF00E8355FC5CB8F00479EC60FFD06A7F030327812755FFA6FFF00A0D64DDE27B987A10A589E587F27E878057457DE17D5B4ED35355B955F25F6E08607EF74E2B9EAF71F15';
wwv_flow_imp.g_varchar2_table(871) := '41247E00B7122ED2A20C83DB835A376B1E461E84671A927D11E61E11217C4F604F6992BB0F8A7CEB709FFA623F9D715E17CFFC24565B7FE7B25761F1389FED9881FF009E23F9D2FB48E8A5FEE53F5476FE31407E1CC67FBA96BFCABC7BC2FE1AB9F13EA1';
wwv_flow_imp.g_varchar2_table(872) := 'F6281C46A8373B1E703D877AF60F150CFC3807D56D6BCC7C0DE24FF846757F3E603C9997CB90E325467A8FA63F2A987C2EC6F8D54DE269FB4F86C8EFA6F0A7C3ED047D97589B7CDEA65C37FDF2A0E2B3F51F01E87ABDA35F78424E578D9BF7A923B67030';
wwv_flow_imp.g_varchar2_table(873) := '697C77E0996E49F12E82BE724BF34A89F375FE35F553DFD2B4BC1FA3C9E0DD2EE75AF10BF921D47EEBBE07418FEF1E8076A57D2E99BFB38BAAE8CE8A50EEBA2EF73C28AB06D84608E315EC5A4F80345D334DFED5F1A4C63DC06220DB704F6271D7D85796';
wwv_flow_imp.g_varchar2_table(874) := 'C772936AEB7B70A02B4BBD97B609C9AF62F8B765732416D7F6F87B646752C9F74173953F42381F4AB9744706129C142A5571E6E5B590AFE03F08F8874E79FC29395923EA776E5CFA302011F5FD0D788DCDB4F6770F6972BB24898AB29EC4718AF49F857F';
wwv_flow_imp.g_varchar2_table(875) := '691AD4C533E579243FA751815CEF8F1A37F175F1888237E38F50003FAD11BA761E2A34E7878578C795DED65B1E83073F0836E3B3FF00E8DAF10AF77B6B77FF008546491FF2C9CFE1E6D784510EA198ED47FC113DB3E27FFC81AC3FDEFF00D916BC4EBD9B';
wwv_flow_imp.g_varchar2_table(876) := 'E261CE8DA7FF00BDFF00B22D78CD14FE12734FF787E8BF2415E97E1CF0B681AF68ECB1DC1FB68193D827A71DC579AE0E33DAAF699A85CE937D1DF5A1DAF19FC08F4FA5535A6872E1E708CFF791BA1351D3AEF4ABC7B1BD5DAE9FCBB11ED55A0865B9992D';
wwv_flow_imp.g_varchar2_table(877) := 'E05DCEE42A81DC9AF62F88BA635CE8F6BADA45B594287F50B20CAFE5CD717F0FDA14F16D999F0012CA33D3715205252F76E6D5B08A18854AFA3B5BD19DB5B7813C37A1E9C2EFC593E647C602BEC0A7D07193547C41E0CD01F486D6BC3537C912E482FB94';
wwv_flow_imp.g_varchar2_table(878) := 'E3DFB1F6AC7F8946F4F883375909E5A88FD303AFEB5C10B89D6136C1C88D882573C123DA924F7B9D188AB4A129515495969E7EA7A47C29FF0091824FFAE27F98AE4FC5ABB7C4D7CBE933575BF0A87FC4F667FEEC27F98AE57C60ACBE29BF5239F39B8A17';
wwv_flow_imp.g_varchar2_table(879) := 'C44D4FF7187F899DB783BE1F58EA3A5FF6F78825F2E039288085F957AB331E83D077AE861F09FC38D759ACB479F122AE731BB13C77C3751F4A76BE27D4BE1AC2FA628112AC4CE883F81060FF00DF27AD798780FCE1E2EB1307559013E98EF9F6A9D5DDDC';
wwv_flow_imp.g_varchar2_table(880) := 'E97ECA8BA747D9A69A5AFAF6EC636B7A3DCE85A949A6DD7253A11D197B1157BC31E1ABAF135F1B58184691AEE773CE07D2BB2F8B0231AC5B2600905BAEE03EBC7E95D07C288A75D2EEA48B0A5A50AA7BE429C55737BB739E9E0A0F19EC7ECAFD0A9FF087';
wwv_flow_imp.g_varchar2_table(881) := 'F8060B9FECCB9BB6FB47DD23CD5186FF00BE71F8570FE2EF075CF85E6560DE6DBC9C2BE30411D88AE5AE45C0B971759F3031DF9EB9EF9AF73D79351D47E1CA5C5D0DD22430BB7AE14E01FCA96AAC5C634ABC2A254F95C55D5BF23C26DBFE3E231FED0AF6';
wwv_flow_imp.g_varchar2_table(882) := '8F8B7FEA6C80E396FE42BC62D41FB546A3FBC2BDA7E2F2E12CFEAFFC8537F1232C2FFBAD6FFB77F324F87F86F065DAFA197FF40AF0B35EF1F0F62FF8A2AF48FE232FFE8BAF0734A1BB1E37F8143D04AD5D174DBAD5F538B4EB26092C87E52780303DAB2A';
wwv_flow_imp.g_varchar2_table(883) := 'BB3F87FF00F236DA7D5BF91AB7B1C3420A552317B5D1CFEB1A65C68FA94BA75D32BBC78C95E872335D87863C1B67A969BFDB9ABDC086D83118E17EEF5CB1E07B0ACFF1FA15F155CE7B843FF8E8AE4BCF9C43F66DE7CBCE76E78CFD296E8DDAA74AB494A3';
wwv_flow_imp.g_varchar2_table(884) := '74AF647B05A784FC09AC6EB5D2AE9BCEC7037FA7B1519FC2B81F137856FF00C333AACF87864FB920E338EC4763583642E4DD47F62DDE68236ECEB9F6C57BFF008CADAF6F7C17235D20F3E158A4971D430E0FF3E6A754D1D71853C4529B50E59455F4DBD0';
wwv_flow_imp.g_varchar2_table(885) := 'F01B0B39750BC8AC61C0695828CF4AF563E12F056871AC7E20BCDD39E701B1C7FBA0135E40ACC8C1D0E08E8476A92E2E27BA99AE2E5CC923F259B926ADA38A8D58535AC137E7B7DC7AF5DFC3ED1757B4FB6F84AE3381C2B36E04FA67036D7915CDB4F673';
wwv_flow_imp.g_varchar2_table(886) := 'BDADCA949233B594F622BD23E159BEFEDC9121526DDA26F33FBA31F77DB39E9547E26A2278A5D9001BA28C9C7AEDA94ECF94E9C452A73C3AC4423CBADADD3E479F55AB1B2B8D46EE3B1B51BA490ED51556BD03E1AAEEF12803EF794FB7EB8AA6EC8E2C3D';
wwv_flow_imp.g_varchar2_table(887) := '3552A460FA9D143E05F0CE99101E22BBC3B74C388FF218358FE26F0247A7D9FF006BE89279D6F8DC4677617D411C11FCAB3FC7D0DEC3E259BED5FC414A7A6CC718AEF7C06F74FE149A2976F960CDB37F4DBB79FC2B3D524CF55428D49CB0EA9DAD7B3EBA';
wwv_flow_imp.g_varchar2_table(888) := '1C77C301FF00151B1F485FFA561F8DD76F8AEF47FD34FE82BA3F85F8FEDE94FA5BBD6178F47FC55D7BFEFF00F414D7C66135FEC31FF17E87A27C1BC917AA3D63FEB587A47C3AB9D4EE26D4758636F6DBDB0380CC33D79E147B9AD6F83C5D7EDBB07398B1';
wwv_flow_imp.g_varchar2_table(889) := 'F9D60FC47F16DEEADAACBA524988203B485E0330EBF976A5AF3348E9FDD2C1D29D4D6D7B23A71E1EF85EF2B5924E9BF1807CF3C1FAE36D71DE2DF01BE870FF006869AE66B71F781FBC9EFC704579D0EB5F4278296EF59F089B2BB3FBAC4B1A9EE540CE3E';
wwv_flow_imp.g_varchar2_table(890) := '828778EB732A5ECF137A7ECD45DB4B1F3D575BA4784F52D63489B53B795162833956272768CF1818AE4ABDD3C031EFF05DEFFDB4FF00D06AE6EC8E3C1518D4A9CB2DACCF0BA28A2A8E30A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A';
wwv_flow_imp.g_varchar2_table(891) := '2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(892) := '28A2800A28A2800A28A2800A28A28014120E4718AF55D2BE2140D6BF65D7A1321C052C0060C3FDA53DEBCA68A4D266D43113A4EF067AA9D77C019FF8F11FF7EF1FD6A45D7BE1E8EB603FEF8FFEBD7935153C88E8FAFCFF00963F723DB21F1E78574AB591';
wwv_flow_imp.g_varchar2_table(893) := '747B631B11C2AA05C9C6064FB579C786757B7D2F5D4D4AFB3B06ECED1CF22B9AA29A8A4454C6D49CA3276F776B2D0EBFC5BABDA6B9AA0BEB1DDB044A9F30C72057B74573A7697E0BB79B5950D0AC51A323286073D38F6AF38F0C4DE005D2616D576A5DC3';
wwv_flow_imp.g_varchar2_table(894) := '966DEADF373C74C83FA550F1D78CE1D7F669FA6022DA3E4B118DC474E3B01DAA1ABDA3D11E8D1AEA8C675E524E525A2FF33AB8BC77E0CD1F7CBA35885948C02A817F5A922F1E78575DB7F2FC410046073B5977AFD548E95E134557B34722CD2B2D2CADDA';
wwv_flow_imp.g_varchar2_table(895) := 'DA1EDF37C41D034D9E1B2D2A1DF6C9F78AAED0A3FD90696E7C57F0F6E6669EE2D56576E4B18464D787D147B343FED5ADB34ADDADB7A1EB1E2AF1D6997FA37F62E8D0ED460172542855539C003FCE2B96F0A78B6E7C353B653CD824C164CE0823A107B1AE';
wwv_flow_imp.g_varchar2_table(896) := '42BA5F0D9F0EF9D22788776D6002151D0FE14F952563258AAB52B467CC93FB923D2E7F197833539BCC92C1A59A4E998D7258FBD767E20D5343D2ED91F5E4578A473B15937FCCA3D2B89B29FE1C689FF130B59564953EE8C3337E00E0579CF8ABC492F88E';
wwv_flow_imp.g_varchar2_table(897) := 'FC4D82904636C49E83D7EA6B350BBF23D59E35D1A6DC9C5C9F44B4F99E9AFE3FF08699148FA1D9E252B8188C20FF00F55361F19F83F5DB61FF00090C21644ECC9B867FD923F95786D157ECD1E7FF006AD6ECADDADA1EEF27C4BD0EC6786CF4F819ADA318';
wwv_flow_imp.g_varchar2_table(898) := 'DCA366D1FEC8FF00F55325F187C3D9A73713D90776392E621935E17451ECD07F6AD67BA56F4DBD0F51F1C78FA2F105A2693A6214B70E2472C002CC06140F402A8F86BC4FA5E93A0DC69F761FCD90B91B40C7CC9B4579E514F955AC60F1B55D5F6AF7377C';
wwv_flow_imp.g_varchar2_table(899) := '3BE20BDF0DEA02FACC06C8DAC8DF7597D2BD75BE24784B50DB73AAE9C5A5518E5124C7D0915E59E13B8D02DB5366F11C7E64063650319C31C60F0474AF4CB69FE1769729BE819247400AA9576E7D83719A9925D8ECC0CEA2859548A8F67FE468F8F2F925';
wwv_flow_imp.g_varchar2_table(900) := 'F08F9CC8D0FDA3CBDB1BFDE1C938E3A715F3DD773E35F179F12DCAC76CA52DA2FBA1BAB1F53FD076AE1A9C1591CF98D78D5AD78EC9246FF873C4379E1BD405EDAFCCA46D743D197D3FC2BD524F1FF83F5440DAAD996603A3A07C7D0D786514DC1333A18D';
wwv_flow_imp.g_varchar2_table(901) := 'A94A3C91DBB347B03788FE1DB1CFF67AFF00DF1FFD7A8CEBFF000EB3916007FC03FF00AF5E47452E4469FDA13FE58FFE028F4EF1878DECF58D31346D22368E1DCACFB801F706140FA541E0BF1BA787E07D3AFD0BC0CDB94AFF00093C1E3D0D79C514F915';
wwv_flow_imp.g_varchar2_table(902) := 'AC67F5EABED7DB5F53DD478CBC049379E968BBBAE7C95E3F4A947C4DD02EE6921BFB67689BBB80E1BD8A7F2AF34F075CF876D6FA46F10A0652988F7AEE40DEE07B74ADC82F7C06B15F81110199BCA0EBB8EDC7CBB7D306A1C11E8D3C6D5714D4A2BCAC74';
wwv_flow_imp.g_varchar2_table(903) := 'C9E34F025ACC27B2B211B8E8C912823E95E5DE25D70EBDAABDF2A944E15149CE14573F455A8A479F5F1B52AC791D92F2563D83C39F116C21D2068BE2284CB18411F40CACABD0153E9533F89FE1C93C69EBFF007EC578CD14B9114B31ABCAA2D276EE8F78';
wwv_flow_imp.g_varchar2_table(904) := '6F8A5A1E9D6CB6DA45AB958C611462351F966925F883E11D5A055D5AD89D98212440E01E9C11FE15E11451ECD1A7F6AD7D9DADDACAC7B61F14FC38FF00A07A7E1156AFFC2C8F0AADBFD9238DC441766CD836EDF4C7A7B57CFD451ECD04735AB1F85457C8';
wwv_flow_imp.g_varchar2_table(905) := 'F7CB5F883E0FB13FE850344BE89185FE5519F1B7C3D77324B60AC49C92621C935E0F451ECD07F6AD6B5AD1FB8FA01BE29786C9FB10B57FB384DB8DA36E3A6DDBE98FFF0055611F14FC3D326FFECE1FF7EC7F2E95E39451ECD7414B34AD2F8927F24779E3';
wwv_flow_imp.g_varchar2_table(906) := '7F1745E259628ACD19218727E6C6493F4F615C1D14552565647156AB2AB3739EE779E12D6F41D3AD26B4D6E2F303B02015DC3A62BA88BC4FE0085F74764A31FF004C8578DD152E08E8A58D9C22A292D3C8F718FE28E9334B2DBDE5AB790C303A1DC3D185';
wwv_flow_imp.g_varchar2_table(907) := '40BE2DF002B87162011C8C46074AF15A28F66BA1AFF6A567F159FC8F79BBF881E0EBF4D97F6C671D83A038FA56349E27F87C63611E9AB9C1C7EEC7A578FD147B3413CCEACB56A3F71D278635FF00F8477571A8797E64641464E9F29F4F715E9D79E32F01';
wwv_flow_imp.g_varchar2_table(908) := 'EA527DAEFED7CD94800978F9E2BC368A6E2998D1C6D4A70E4566BCD1F415B7C46F08D95AAD9DA44D1C69921553039A862F881E0BB693CEB5B5F2DCF5291853FA5781D153ECD1D1FDAD5B4D169E47BC5CF8EBC0D79219EEACC4921EACF1026AB4DF117C3D';
wwv_flow_imp.g_varchar2_table(909) := '6091C7A35A9DA4FCCA1446147B63BD788514F910BFB56B6EAC9FA1EEB2F8ABC09A830D46ED14CFD4878B2D91EF839A4D3FE2868FE7C90DEDBB2C3D11800D918C1057D2BC2E8A3D9A1FF6AD64EF1497CB73DE878D7E1D24C264B15DC0E7220515C1F8F3C5';
wwv_flow_imp.g_varchar2_table(910) := 'F1F8A2EE35B352B6F0E71BBA963D4FB5703450A091956CC2A5483A6D24BC958F50F0B78D34CD0FC392E95708E65732636818F99702BCC2928AA49239EA5794E318CB68EC15DC7C3A89A5F165B6D1C28727D80535CD68CF6116AD6D26A8375B2C8BE60FF6';
wwv_flow_imp.g_varchar2_table(911) := '73CF4F6AF6AB5F12FC3EF0DC466D25773480E446A777D32DD05293D2C91D380A5073552734945AFE912EBBE22F0543A94B69AD59096784EC2CC99E07BD633F897E1A15C0D397F08FFF00AF5E4FABEA52EAFA9CDA9CC00699B760741E83F0159D52A9AB1A';
wwv_flow_imp.g_varchar2_table(912) := 'D5CCE4E4ED18DBD11ED9178E3C23A640C74BB528C7A08D02FF00E3DD6A0D23E25DA3C9345ADC01626CECD8BB863A6D607FCFB573BE21B8F083786EDA1D1D53ED5F26E2170C303E6DC7EB5E7942822AAE3EB53925192B764B43DA65F147C396391A7AFE11';
wwv_flow_imp.g_varchar2_table(913) := '815547893E1E86DDFD9EA3FE002BC828A7C88C7FB467FCB1FB91ED72FC4FD2ACD043A4D8FC80E4A9C229FC16BCB35DD625D77527D465411EEC00A3A002B1E8A6A096C635F1B5AB2E59BD3B6C8515F447DAF46F01F87229E3B7DF248171800166232726BE';
wwv_flow_imp.g_varchar2_table(914) := '76AF5CF1EDF58DCE81630DBCC923A6DCAA9071F20A5357B237C0CFD9C2A5456E64B43625F885E12D56D80D56CF2C3F85D0385FF74D739E20F1D594DA59D1B4187CB8D86D2C405C2FA2815E5D450A09133CC6B4935A6BE5A9D17867C433F86F5217D1A091';
wwv_flow_imp.g_varchar2_table(915) := '194C7221FE246FE5ED5E9B71E33F036A256E352B532C98C132460B607BD788514DC1333A38DA94A3C8ACD7668F77B3F1DF82B4C431E9F6ED12B6321230338FC6B39BC51F0EA472EFA72927FE998FF1AF19A297B346CF33AAD5B9636F43D97FE127F8740E';
wwv_flow_imp.g_varchar2_table(916) := '574F03E910FF001ADB83E24F85ADD12182391110615550003DB02BE7FA28E4411CD2AC7E1497C8F6A93C5BF0F49CC7A7A0FF00B62B4CBCF885A25B6912D8E876E63790305010468BBB8CF1D6BC628A3D9A25E6556D6492F4414514559C01451450014514';
wwv_flow_imp.g_varchar2_table(917) := '5001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007FFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(918) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2A48E192538894B63D066A7FB05EFF00CF17FF00BE4FF8503517D0A9454924524476C8A57EA3151D020A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(919) := '800A28A2800A28A2800A28A9238A494ED894B1F40280B11D152C904D0E04AA573D323151501B051451400514514005145140051451400514548B148E328A4FD050047454A6099464A1007B545405828A28A0028A28A0028A28A0028A28A0028A28A0028A';
wwv_flow_imp.g_varchar2_table(920) := '28A0028A28A0028A28A0028A28A0028A29EF1C91805D48DC323231C500328A28A0028A28A0028A28A0028A28A0028A2ADFD82F766FF25F18CE769E9F95034BB1528A28A04145145001451450014514500145145001451450014514500145145001451450';
wwv_flow_imp.g_varchar2_table(921) := '014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145001451450014514500145145007FFD3FF003FFA28A2800A28A2800A28A2800A28';
wwv_flow_imp.g_varchar2_table(922) := 'A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803D5BE195EDC69969AEEA16676CB05897438CE0822A9A7C5BF1D47F76EC7FDF0BFE15';
wwv_flow_imp.g_varchar2_table(923) := '7BE17AE9F241AE45AABBC76ED60DBDA31960323A0AA274FF00859DB52BE1FF006EEBFE351A5F63D58BAAA8D3F673B6FD6DD4E67C43E2DD77C52D136B52894C2084C285C67E95957BA5EA3A6F97FDA103C1E6AEE4DEA5772FA8F6AB3ADC3A25BDF6CD0679';
wwv_flow_imp.g_varchar2_table(924) := '2E2DF683BA44F2DB3DC60135EB571347E35F854B2925F50D05F0D9E4981BBFE1FA62AB639A349D594F9A5EF2575E76FF0080787AAB3B044192780054B716B71672F91751B46E3F85860D7A27C34D03EDDAB49ADDDF16BA52F9F211EA3EE8FEA7D8553D02';
wwv_flow_imp.g_varchar2_table(925) := 'CA7F883E3B82CEE493F6C9B2FEBB07381F80C517263866E317D64EC8C1D2BC29E23D6E1371A4D94B3A2FF122F1F87FF5AA8EA7A36ABA34A21D56DE4B763D03AEDCFD2BE90F199F8AD2DEFF0066783F4FBDB1D36DB091081366E0BC6723B7A0AD1D0EC7C6';
wwv_flow_imp.g_varchar2_table(926) := '7E2AF0B6A5E1BF88965725E284CB6B71344776E1C633EDD47B6454F31DDFD9B17274A3CDCDDEDA69FD687CA56D6B71793A5ADA46D248E70A8A3249F40056DD8784BC4BA9971616334BE51DADB50F0476AE87E15A6FF885A5A74FDEFF00435D278E3E2578';
wwv_flow_imp.g_varchar2_table(927) := '923D6EE348D0EE1ECAD6D6574558BE52C41396247A9A6DF4472D2A14BD97B5A8DEF6B2F43CA353D2752D1AE7EC7AAC0F6F20FE191769C56FF83BC27A8F89F5486282DE492D84A8933A0F9541F53DB815DBC9AA5DF8DBE1EDF5C6B8DE6DCE92D1347291F3';
wwv_flow_imp.g_varchar2_table(928) := '3090E0863FE7B7A5627C29D6F54D3BC6163A7DA5C3C505CCEAB2C6A70AC3A7228BBB0E34292AD4FF009256FF002323C43E09D7F48BDBB2B6338B58198890A1DBE583C1CFA62B8BAF45F1DF8975F97C4DAA583DE4C60F3A48FCBDE76ED0718C74C579D534';
wwv_flow_imp.g_varchar2_table(929) := '73E2634E351AA7B16EC2D7EDB7B0D983B7CD754CFA6E38AF7AF19788E6F8677D0F86FC1F145004851DE62819DCB0E393EDD6BE7C566460CBC11D2BD9CF8EFC23E29B18ADFC756521BA8576ADD407048F71C7E5D3D29491D582A8A309C54B967A59FE9E45';
wwv_flow_imp.g_varchar2_table(930) := '15F8A577AD432E9FE35822BD81E360AC2355747C7CA4118EF5E495ECC9F0F7C31E24B3925F036A667B889777D9A75DAE40F4231F4E87F0AF29B1D3A6BCD4E2D2C7C924922C5CF62C42D0ADD08C546B3E5F68EFD9E8FF00127D2B41D675B768F48B592E0A';
wwv_flow_imp.g_varchar2_table(931) := 'F5F2D738A5D53C3FADE89B7FB5ED25B6DDD3CC42B9AFA33C5DA6F8FF00478E2F0CFC3ED3EEE0B0B7401A6813995FB9DC3B7F5A4F035BFC40BF9DFC29E3DB2BBB8D36E919774F19631376209E47F8E2973753ABFB363CFEC75E6DAF6F76FF00E5E7F81F2E';
wwv_flow_imp.g_varchar2_table(932) := '56F69BE18F106AF09B8D36CE59907F12A7159FA8DA1B0D426B13CF92EC9FF7CF15EA8353F8A5E278D24D220B88AD9555556D50C717000C8E82A99C1468C5B6A57F448F31D5345D57459441AADBC96EC7A075C67E9577C3BE1FD435DBE8E2B5B792688488';
wwv_flow_imp.g_varchar2_table(933) := 'B2141C2863DCF6E2BDFA78BC4177F0B354B2F1E41209ED36CB6D24A3E73D3BFB74FA578C780B5AD534BF11DA416370F0C734F1AC8AA7018671C8A49E8744F0B0A7569A77E597DEBA167C5DE07D4F4AD76F22D2ACA73651B9F2DB6961B07BFB579F57ACFC';
wwv_flow_imp.g_varchar2_table(934) := '4CF136BD178DB54B0B7BC992DD2531AC61C850B8C631E95E4D4E3B1863234E35651A7DD857BDF87352BBD03E114DAD697B5674BF09B99437CA40E304578257D09E16D12EBC41F07AE349B268D246BE0C0C8C1170A07734A46F96A973CB937E5763928BE3';
wwv_flow_imp.g_varchar2_table(935) := '278CC7EEE636F2A370CAD02608F4E00A9BE21E99A15E689A6F8E342896D9750DC9340BC05917AE055AB2F81DE2CBA913135A2A13CB79B9007E02A97C43D5342B5D2AC3C0FE1F945D45A696325C2FDD791BAE3DA969756379AAEA8CFEB5B5B4BF7D36F97C';
wwv_flow_imp.g_varchar2_table(936) := '8F2600B1DAA39AEBA1F0178C67844F1E9B3ED2BBBEE6381F5AF47F827A0C32DC5FF8B66B76BB6D2E22D040832CF31076F1F8536F350F8E371A89D48C7A842D9E1238CAA28F40BD31473744634B071F651A9513D7649745FD6C7884D04D6D2982E10A3AF0';
wwv_flow_imp.g_varchar2_table(937) := '558608FC29D6D6B717932DB5A46D248DD154649FC057BBFC48D32EF56F08D9F8BF54B27B2D41184370AC9B030E808F6E38FC474C555F832E9F65D6A0D35E38F5896DD56CCBE077E719E3D29F36847D4AD5D52BE8F5F95BB77E963CD6E7C11E2DB380DCDC';
wwv_flow_imp.g_varchar2_table(938) := '69D70883BF966B95AF6B6D53E32F84AF7EDFA80BC7443975981922207F7872315E3B713CF7F78F7337324CE58E38E58D34CCB114A11B72A69F668B5A5E8DAAEB53FD9B49B792E1C768D738AB3A9F86B5FD1A359B55B39ADD1BA1742A2BE8AD7BC37F10BC';
wwv_flow_imp.g_varchar2_table(939) := '27A2D9F85BC0D6372AA220F75756E9CC929EA030E80631F4C53BC030FC493A9FFC23DE3BB1BDBAD2AF15925F3E32FE5F1C104F419183FA72054F3753B565A949529297377B689FF9799F2BD69A68BABC8D02476B2B1B91984043F38FF67D6A6F10E97FD8';
wwv_flow_imp.g_varchar2_table(940) := '9AF5E691CE2DA678C678385381FA57B7F88FC4B73E18F006811E9984BCB9B5F96603E68E3079C1EC493F90AA6CE4A1868BE7F68EDCBFE691E0FA8695A8E953ADB6A10B42ECA195586320F4A65F69DA869737D9B5281EDE4C676C8A54E3E869D7DA9EA1AA';
wwv_flow_imp.g_varchar2_table(941) := '4AB3EA333CEE8A10173921476AF6DF14A278EBE1959F8BE3CBDF6958B7BB3D494E9B8FE6A7FE047D28EC28508D453E4E8AE979753C220826B9996DED90C92390AAAA32493D0002A4BBB2BCB0B83697D13C32AF54752AC3F035ED1F06347B7B7B8BEF1F6A';
wwv_flow_imp.g_varchar2_table(942) := 'ABFE89A344597B66561C01F45CFD095AF21D5755BAD5F549B55BA3BA499CB9CFBFF85098A58751A519B7ABD9792FEBF03534DF05F8AF57B7FB5699A7CF347D9950E08F6FFEB565EA9A2EADA24FF66D5ADDEDDFB075C7E55EC373E21F8C9E320B79A725D4';
wwv_flow_imp.g_varchar2_table(943) := '70606D5B543147C0C646315D06ACBE29D5BE18EA71F8FA0945D69CD0C96F34CB8760C76E33DF1FCB153CD63ABEA74E517ECF9B457BB5A3B2FC3C8F9E6C74CD435390C3A740F3B0192117381F85779E2DF879ACE93AB9B4D2ECA792111C677052C371504F';
wwv_flow_imp.g_varchar2_table(944) := 'EB5C3E9BAA6A5A54E66D2E77B773C6633B4FE95ECFF17FC55E22B0F181B5B0BD9618FECF01DA8C40C9419A6EF732A34E8FB094A77BA6B6B79FF91E0E4153B48C11C62BB2F176B3E20D552C22D7A0F23C880087E4DBB90F435C6962C4B37535EB7F16B9B8';
wwv_flow_imp.g_varchar2_table(945) := 'D23FEC1D0D3EA8C6945FB2A8D3D343C9554B10AA324D7589E02F19496E2E534CB8D841607CB23815DEFC2E5D2B41D1756F881A846B34BA7AAC76CAC3812C9D0FF87A571777F11FC71797DFDA126A53AB839011B6A8C7600718A57EC68A8D28538CAAB777';
wwv_flow_imp.g_varchar2_table(946) := 'B25DB6FE91C64B0CB0398A6528CBC104608A92D6D2EAF6616F651B4AE4642A0C9C0F615ED1AE791E3AF878FE339A254D434E9520B874C28915BA71EB593F04A213FC40B781B80D14ABEBC143FD28BE83FA9AF6D0A69FBB2B59F93D0E334AF0678A75BB7F';
wwv_flow_imp.g_varchar2_table(947) := 'B5E956134D11E032AF071E9EBF85656A7A3EA9A2CFF65D56DDEDDFD1D71C7B7FF5ABD07C5BF11FC4B75AA35AE9B72F6769684C504501D8151381D2BAA3AE5DF8E7E14EA12F880F9D73A4CB198A63F7C87E39FE545D97F57A12E68536F992F93B7E5E4781';
wwv_flow_imp.g_varchar2_table(948) := '514A7838A4AA3CE3D93E1ADAE9BA5E85AB78E2F6DD6EA5B0555B78DC6543B77C7B71F4AA5FF0B97C7CB317FB447B3A6C3126DC7A631585E09F1AC9E13967B7B8805D595DAED9A13C7B6476E9C7A62BB982C3E0CF88A448E0BB9F4791873E68DC80F6E79E';
wwv_flow_imp.g_varchar2_table(949) := '3F2A86BBA3D7A3524E942142A72B5BABDAEFF27A1E75E2EF1069DE23BA86FECEC63B2976626F2B8466F500702B9E1A6EA06CBFB484127D9C1DBE6ED3B33E99E95D878EBC05A8F822EA213BA5C5B5C8DD0CF1FDD703F97F2C74AEBBE135E5AEB115F7C3ED';
wwv_flow_imp.g_varchar2_table(950) := '59BF73A844CD07FB32A0CF1F80CFB90053BE9A1CFEC253C47B2ABA49FE7D3EF3C52AF49A5EA50D926A52DBC8B6F21C24A548427D8F4ED5A70786755B8F132F85238FFD30CFF67DBE8F9DBF97F4AEEFE2D6A3143A95B783B4D726D348856203B17C727FCF';
wwv_flow_imp.g_varchar2_table(951) := '424D3B98C70FFBB9549696D3E7FF000C79AE99A46A7ACDC7D934A81E793D106703FA55FD4BC27E25D1E2F3F52B19A18C7F13210057B7FC3D1AC5DFC37B9B1F02BAC7AA79C4CD8E242BDB1E9C743D3A8AE2EEFC41F14FC2F1CF6DAF7DA4C7221422E94BA0';
wwv_flow_imp.g_varchar2_table(952) := 'DC31904E4035373A5E0E9C694672BEAB74B45E4796D9D95DEA170B6B63134B237454193C7B0AF45D7FE1DEAF65A4E99736363334B3425A70AA4ED6CF1F4E2BCEEC6F6F34EB95BBB091A1953EEB21C115ED1E3CF1478822D03C3F710DE4C924D69BA42188';
wwv_flow_imp.g_varchar2_table(953) := '2C7D4D364E1A9D174AA39EEADF9A3C4EE6D6E2CE76B5BB431C8870CAC3047E153E9FA66A1AADC0B5D36179E43FC28B93FA5457777737F72F797B219657396663926BE90B9D2FC5DE10F0A69FA7F81ACA733DD45E6DD5CC7165831FE107F97B50DD8CF0D8';
wwv_flow_imp.g_varchar2_table(954) := '5555CA5AF2C7B2D7C8F0AD43C21E27D26DFED7A8D84F0C7FDE642057375F43F852FBE2C58EAF147ACDB5EDD59CAC12549D0B00ADC13CFA0FD2BCBBE226876DE1DF1A5FE91660AC5149F22918C03CE3F0A13E8557C2A8D3552174B6B347330E93AA5C2C6F';
wwv_flow_imp.g_varchar2_table(955) := '05B48EB31C210870C47A56CDFF00823C5DA5DB1BCBED3A78E25192C53803D78E82BD76DBC4D3F857E13D8DD5881F699E492389C8CF97FDE61F8600AE73E1F7C46F1243E26B6B3D56F25B9B5BA7F2A4490EFE1F8C807FCE28BB34FAAD08B8427277925F2B';
wwv_flow_imp.g_varchar2_table(956) := '9C0695E10F13EB96FF006BD26C269E2CE37A27CA4FA03FE1595A8E97A8E9171F64D4E078241FC2E315E9DF11BC6DACB6BB3681A54AD676160DE4C50C3F22E17BF1FE45682EA8FE2CF85B7EFAE1335D6972C46194FDEDAFC60D1726586A5795383778A7E8';
wwv_flow_imp.g_varchar2_table(957) := 'EDBFFC03C4A8A28AA3CF0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD4FF003FFA28A280';
wwv_flow_imp.g_varchar2_table(958) := '0A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803D53E1958DE6A36FAED9D846D2CAFA7B85551927915847E1';
wwv_flow_imp.g_varchar2_table(959) := 'C78E47274ABA1FF6CEB92B5BDBCB1732594AF0B11825095E3F0ABFFF000916BF8C7DB67FFBF86958EB55693846334F4ED6FF0021756F0F6B7A16CFED7B592DB7F0BE62EDCE3D2BAEF859AC5BE99E2A8EC75038B4D454DACDE8049C03F81C570977A8DFDF';
wwv_flow_imp.g_varchar2_table(960) := 'E05ECCF2EDE9BD89C55304A90578C516D2C670ACA9D55529F43E80F1C582FC36F06FFC21D0B6EB9D42E1E491C7430A7CA07F4FCEBC87C25AF4BE17F12D96BF0F5B6903F1E9DFF4AC8BDD42FB51944D7F33CCE060173938154E84B4B1A57C5735452A6ACA';
wwv_flow_imp.g_varchar2_table(961) := '36B2ED63DFBC65A478CE7BAFF8487C297B737BA75DFCE86294931EEFE1233C7B7B71DAB9C3E1FF001E43E1FB9F10EB5A84B63144B8459E560D31FEEA8CFE15E6F63ACEADA62B269D732401BA846207E9515EEA5A86A2C1EFE77988E06F62714AC6B3C552';
wwv_flow_imp.g_varchar2_table(962) := '9372B3BF6BE9FF000DE476FF0009CFFC5C3D2BFEBB63F435CC78A5B7F89B506FFA7997FF004235916B7571653ADD5A398E4439565E083ED51C8EF2B996439663924FAD3B6B739DD6FDD2A76EB7FC17F91E95E15936F80FC46BEAB6FF00FA1D737E08B882';
wwv_flow_imp.g_varchar2_table(963) := 'D3C5FA6DCDCB88E34B88F731E8066B9B49A68E368A372A8F8DC01E0E2A2A2C1EDFF8765F0FF9DCF50F1D7833C4B178A353BA1672184C92CE1C0F97CB0739CFD2BCBEB625F106B935A7D825BB95A1C6361638C563D085889D394B9A0AC59B28EDE6BB8A1B';
wwv_flow_imp.g_varchar2_table(964) := 'B7F2A26750EF8CED527938F615DE6B5F0D3C43A7C9E7E9911BEB39398A6870DB97B703BD79D56D699E23D7B46468F4ABB9605618211B0280A52A5671A91FB8F4FF00879E0FD7B47D6E2F146B4874FB2B13E648F37C995C63681DF35E717BAD86F14C9E21';
wwv_flow_imp.g_varchar2_table(965) := 'B34C0FB4F9E8A7A70DB80AADA9F8875DD6555355BB96E153801D8902B1A8B1A55AF1E48D3A4AC96A7D25E2F8BC59E2E8E3F1AF826F279ADAE1079B6F0C84181C0C11B41F6FF22B91D2F41F8933C336A3A85F5C69D6F6CA58CB712B28C81C00339CD796E9';
wwv_flow_imp.g_varchar2_table(966) := 'BACEABA34A66D2AE24B762304C6DB7F9549A8EBDAD6AE00D52EA59C2F40EC4814B97A1BCF194E6FDA493E6ED7D3FE07A0BA4BDA49ADDBBEAED985A6532B1EEB9E735ED3F13F46F1CDD788449A62CF3D8488BF65FB3F3184C7FB3C57CFF005D0D878B3C4D';
wwv_flow_imp.g_varchar2_table(967) := 'A5DAFD8B4FBF9E187FB88E40FCA9D8C68E222A9CA9CEF676DBCBF43DC74FF0FEB7A27C39D72DBC40FF00E9124025F259B7BC6A0800B7F773DABC1FC3B3C36BAED9CF310A89346493D00047F2AAEDAC6AAE6767B8909B9004BF31F9C0EC7D6B369243AF89';
wwv_flow_imp.g_varchar2_table(968) := '8CB93915B955BF1B9ECBF133C19E2397C6F7D796568F34374E6689D0654A633FCABC6AB6078835C5B4FB02DDCC21C6366F38C7A563D34AC6589A90A937382B5C2BD86DE4FF008B3170838FF4F5FE42BC7AA6FB44E20FB2873E5E73B33C67E9458542B7B3';
wwv_flow_imp.g_varchar2_table(969) := 'E6D374D1D57833C5D79E13D6E2D4A325E21F2CB1F6643D463F9574DF12BC276561347E29F0DFCFA4EA3F3C6474463D57DBD876E95E5356FEDD7BF64FB079ADE4E73E5E7E5CFD28B151AFFBA74A6B4E9E5FF00F5AF84DAF4312EA3E0FBA985AAEAB1158E6';
wwv_flow_imp.g_varchar2_table(970) := 'E85250081CF1D8D67EA1A0FC50D3EF9AC59AF1C8380D1C84A9F4C1CF4AF2AAE920F1878A6DA05B683509D514602873802958D618A8BA71A752FEEED6EDD8DFF18E93E22D12C6DADFC437ED24D3125AD59CB98C0E84F38AA3E19F046B9E27D3EE351D09A3';
wwv_flow_imp.g_varchar2_table(971) := '925B6603C80F898E4672A3D063AD71D2CD2CF2196762EC7A93C9A92DAEAE6CA6171672344EBD190E08FCA9F431F694DD4E669F2FAEBF97E87D01F0E22F8A969AFDB5B4C9706C770F3D67FB822FE23CF4C0E98AF23F197F6541E2FBEFEC2C1B649DBCBDBF';
wwv_flow_imp.g_varchar2_table(972) := '778F4F6CF4F6AAD71E2EF145DDB359DCDFCEF13FDE42E706B9CA491AD7C4C6549528DF4EFF0092F23E9FF16EA9E28F1F6996DE2CF04DE4DF2C623BAB4864DAD1B8E776DC8EB9C7D31F870FA2E83F1375599DAF6F6E74FB7846649EE2528ABF86727F0AF2';
wwv_flow_imp.g_varchar2_table(973) := '4B2BFBED3A5F3EC26785FD50EDFE5566F75CD67518C437F752CCA3A0662450A36D11B4F1B09CBDA544EFE4F4FF008053BC9E7B9BA92E2E643348EC4B39392C7D6BD57E238C7857C29EF607F98AF21A9E5BAB99D1229A4675886D404E428F41E94EC7253A';
wwv_flow_imp.g_varchar2_table(974) := 'FCB19C6DF17F9A6415EB5F0875DB7B2D7DFC3BAA9CD8EAE86DA55FF6882171EFCED1E848F4AF25A72B3230743823A11DA868542BBA552335D3FAB1EF9F109A2F03782ECBE1C59C8AF34ACD7174C9D1B71F97AE3D00C7FB02BC5F42364BADD99D48036E26';
wwv_flow_imp.g_varchar2_table(975) := '8FCD07A6CDC33F862A85C5CDC5DC9E75D3B48FD32C726A0A122F1188F6951492B256497923DF3E28D978EE7F134B7360D713584A14DB1809D823C600C2F422B65340D7743F84FAE47E2399CDCC8207F25DF79850B0DB9FEE96E78F402BC2ACBC55E24D36';
wwv_flow_imp.g_varchar2_table(976) := 'DBEC9617D34510E8AAC40159ADA96A0E260F3B9171832FCC7E7C74CFAE2972F43A9E369F3CAA24EED3EBA2BAB15170AE0FA57D03F147C15E20F107892DB58F0FC06F6DAF6DE058A48B1825540FC057CF75BB65E27F1169B66DA7585ECD0C0FD515885A6D';
wwv_flow_imp.g_varchar2_table(977) := '7639A856A7184A9D45A3B6DE4655C5B4F677325A5CAEC92225597D08E2BD4FE2D1FF004BD25476D3E1AF26666762EE724F5352CD73717254DC3B3ED0146E39C01D0516328D55184E16DEDF81EA7F0F2F34FD4F46D4BC09A848B01D402BDBC8DC2F9A9D01';
wwv_flow_imp.g_varchar2_table(978) := 'FE95CCDC7C3EF185B5FF00F67BE9F317CE0155CA9FA1E95C58E3A56F47E28F11C508B78EFA7545180A1CE00A56EC6AAB5394231AABE1DADDBB1EA3AF7D9FC0FF000EFF00E10C9D91F50D4665B89D179F2957851C743DB1595F049F6FC43B56C7F04BFF00';
wwv_flow_imp.g_varchar2_table(979) := 'A01AF27777918BB9C93D49A9AD2EEEAC675B9B291A2917A321C11F9516D2C52C5FEFA1514748DACBC9136A4DBAFE63FEDB7F335EA3E0E65FF8567E268FB9F231F81AF2124939352A5C4F144D0C6ECA8FF7941C038F514EC6346B724DCADD1AFBD5888F5A';
wwv_flow_imp.g_varchar2_table(980) := '4A28A66077FE12F01CFE32B09FFB22E6337D0B0C5B37CA5A3C7241FC862A05F871E37FED01A67F66CC25276F2B85FF00BEBEED71904F35B4826B7731BAF42A704574EFE3BF19489E5BEA7705718C7987A52D4EB84F0FCA94E2EEBB7F5A1E91F1296DFC3F';
wwv_flow_imp.g_varchar2_table(981) := 'E0DD17C133CCB3DF5B6E926DA73B01CE17E83381F4E98C578CE99A8DD691A8C1AA58B6C9ADDD64423B15391552492495CC9292CC7A93D6BB4F0E780B58F14D91BDD2A483E57D851E40AC38EB8F4A3643A939D7AA9D28ED6B2F24AC7D2CB69A126A12FC6F';
wwv_flow_imp.g_varchar2_table(982) := '8A48DAD24B0661183F32DC6DD8548EC48F947BF35F1E5F5E4FA85ECB7F74774933B3B1F7639AF56F8817967E1FD0AC7E1E6913A4CB6F99AEDE3E8D3376FC38E3D8578FD4C11D199D7526A9A56B6AFF00C4F73D0744F07F8B1F4B8BC4BE1A6F309272B6EF';
wwv_flow_imp.g_varchar2_table(983) := 'FBD8F6FA8E3D3A57B3F81AF7C73B6F07C40673A4AC0C24FB5E07A7033CF4CFF4AF996C752D434D93CDD3E6785BD50E3F954D7DADEB1A9A08F51B996651D03B1229B57230F8BA746CE29DFB5F47F87E0673ECF3098FEEE78FA57B1EBBA36A1E28F05E89A8';
wwv_flow_imp.g_varchar2_table(984) := '68519B95B488DBCAA9CB23E78C8AF19AD5D335CD6345666D26E64B72FC1F2DB19A6D1CF42B463CD19AD1AE83756D1F52D06F9B4DD5E1304E80128D8C8046474F6AF79BB975AF1EF85ACB54F08DDCAB7B611086E2D524DA4E3F880C8FCFA638ED5F3D5C5C';
wwv_flow_imp.g_varchar2_table(985) := 'DC5E4CD7374E6491B92CC724D3ECEF6F34F9C5CD8CAD0C8BD190E0FE9458AA1888D3728DBDD7F7F91EADA4785FE2AEB37220924BAB7881C3CB34851107A9C9AF2FD57CEFED2996E27FB4BAB9532E776EC719C9AB977E26F10DFC26DEF6F66951BAAB3920';
wwv_flow_imp.g_varchar2_table(986) := 'D61D091356A41A4A17F9B3D57C46197E1868431C196635C5F84BFE468D3FFEBE23FE62B19EEEEA4812D64918C71FDD527819F4150A3BC6E248CED65E411C628B0A75F9A7195B64BF0491D3F8DFFE46FD4BB7FA43FF003AEA3C300B7C3BF1101D14DB9FD6';
wwv_flow_imp.g_varchar2_table(987) := 'BCC6491E57324A4B337249EB52C775730C2F6F148CB1CB8DEA0E0363A6451608574AA4A76DEFF8A68AF45145339C28A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2';
wwv_flow_imp.g_varchar2_table(988) := '8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A00FFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(989) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(990) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A92396488E6262A7DB8A8E8A00524939349451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400';
wwv_flow_imp.g_varchar2_table(991) := '514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451400514514005145140051451401FFD6FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(992) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(993) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(994) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD7FF003FFA28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(995) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(996) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(997) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(998) := '28A2803FFFD0FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(999) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1000) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1001) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD1FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1002) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1003) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1004) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD2FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1005) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1006) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1007) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD3FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1008) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1009) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1010) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD4FF003FFA28A2';
wwv_flow_imp.g_varchar2_table(1011) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1012) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1013) := '800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2';
wwv_flow_imp.g_varchar2_table(1014) := '800A28A2800A28A2800A28A2803FFFD5FF003FFA28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1015) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1016) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A';
wwv_flow_imp.g_varchar2_table(1017) := '28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2803FFFD9';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16898136007586375556)
,p_file_name=>'MAQAD_LOGO.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261124162833Z')
,p_updated_on=>wwv_flow_imp.dz('20261124162919Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B8000000017352474200AECE1CE900000044655849664D4D002A00000008000187690004000000010000001A000000000003A00100030000000100010000A00200040000';
wwv_flow_imp.g_varchar2_table(2) := '000100000090A00300040000000100000090000000003F3F0A8800000D40494441547801ED5D4B6F1CC711AE9E592EC9151F161F12455B2F2B1223336260244EC4080244593020C0375F64C0404E3E183918F00FF0413F40804F3E244703D145A7183062';
wwv_flow_imp.g_varchar2_table(3) := '58A40245611C29714287A1450591F8B048890F890F2DC9DD9DE954CDEE4ACBDDE1AED93DBB3BDB5B0D909CE99EAEAAFEEA634F3F6A66003831028C0023C00830028C0023C00830028C0023C00830028C0023C00830028C0023C00830028C0023C0083002';
wwv_flow_imp.g_varchar2_table(4) := '8C0023C00830028C40B0088860C5694A9352BC7EF38BAE5422DA2A6C2726DC484C586ECCB1EC18A4527B2CCB6AD4D45013D55DD7DD9242C423029E49DB8A4B27853F763C124DAC7D73F6E2220821C3D290AA12E8DCC848D3B270DE10529E9120CE202883';
wwv_flow_imp.g_varchar2_table(5) := 'F8D3191670426AC712DA352A40DE4292DDEA90F6ED1B43439BD5B2B5F204C25E6660F8CBB7C18A7C08D23D8BFF4DD16A35DE08BD5226405837C14D7D3276FEADCF2BDD3B558C4047B0B76983E47B00D647E8B89346382F7C8D980070AFAC42C3670F2AD4';
wwv_flow_imp.g_varchar2_table(6) := '2B5584400337AE7F00527E8C78F7840F73232D9AC79EE8F2D8B9373F2D77EBCA4AA0FE9191161B9CDF62232E95BB212CDF1781AB0ED8EF8F0F0DADFB9606905936020D0C0FF78170AFA18DFD01D8C922D411180769BD3376FEFC5D75113BD7B4762E522F';
wwv_flow_imp.g_varchar2_table(7) := '3975FD8F1771FAFD3794C0E4518731A89AFDE40BF249500273E504DE0351CF43064B096DB98AF8B8BA080801ABD2B57E11744F14680F44631EBA6D3179AA4B163FED9E4FD0379E8FFC2E50CC0B9440990133DFB6149D51816AFD191F05A62A3002795375';
wwv_flow_imp.g_varchar2_table(8) := '9E6D05E698320ABA94F155202A021903A517099DFB6811AFF304E296B20B995F05FB68108B8D81F440E91566264FD9DD1E9C829E8CCFB425EA1308F7B632DB13DAC6B0804A22805B4A9EEFF4746A13C8DB18E5BD2D3D2F54A7F6C98CEFB4B46B13C8DB55';
wwv_flow_imp.g_varchar2_table(9) := 'D732812B570D018A88D04C5A83682F9E47A656382443D30BD5AA8EA1201D22D2AE134FA4D50351301893A75ADE0F402FC662793ED410A545208A24D4D0CD55438080AE0FB5089409430D010C6C822A02BA3E5427507A0A4831CC9C6A1B81419DE9BC3281';
wwv_flow_imp.g_varchar2_table(10) := 'E8E909C48D03E06B9B3C647D67C6974A2D5126103D7AA3A4912B850E011D5F2A13889EDB0A1D126C9012023ABE5427103EF4A7642D570A1D02F400A7AA51EA04C22746559572BD7021404FFFAA5AA44C20EF716355AD5C2F5408E8F8529940F4AC7AA850';
wwv_flow_imp.g_varchar2_table(11) := '6063D411D0F06544552BBDE820344FF8AB3622AF9E4CA5C079F60C64220132E5E04FCABB424422202236886814EC3D7BF05819B63C8DE138D57969855948A8F803A3CD532B2BE0ACAE81BB49EF2828FE6F910401565313D86DAD10696F07DC0B54D16A4C';
wwv_flow_imp.g_varchar2_table(12) := '9DBA2690B3B606C9C52590C9043A5440D74BED70B0AB1BBA5A5BA1B9A1019AA30D9EA3371249D848266111AF9F595C80C5A72B48B60D483D790A0D5D9D60E3F5F59AEA9340D8EB24E6E78108248405C75E7E05060E1E8418DEA2FC526B930DADD8EBEC43';
wwv_flow_imp.g_varchar2_table(13) := 'A2BCD6DB0B71BCC58DCDCCC0FF1E3E84C4DC1CD8EBEB10EDC170F03AEC8DEA8E4034AE497CFF10DCAD4DE86A7F094E9FE883F6E6263FDEEC9847443B7DEC189CEC7D19FE3A791716579EC216F652D1977B8D1B1FED0842A6407D16564A7208CBA5EBC2D6';
wwv_flow_imp.g_varchar2_table(14) := 'ECAC479EA3077AE1C2C0A95D9327B759443C9241B28890249B74D453AA2B02251ECE7933ACBE8387E057C78F838DB72FDD44324816C9A4D91BE9A8A75437B7B0E4D212B8F167D0D3D9093F3B72A4A88F97F1BA059C95C5135BDE75B1682374E3ACAB23B6';
wwv_flow_imp.g_varchar2_table(15) := 'F3D217C95CC17AF3A8877435A09E7A487541201AF7A4969F40138E5DCEF6FD18C7BAFE53EF2974FCBFEEDF873524825F6A4502FDF4E85138EC430E9249B2FF70E7366CA22E9AE29BB65EE487495D10887A041C9CC0A923AF42D46711D0C171CBE8BD7B30';
wwv_flow_imp.g_varchar2_table(16) := 'F5681E311260B7B482850B86164EE529B93885777181710D675B7F1EFF37CCECEF8141BA055ADB6F81249B74DC9EFCCEEB85A2FBF77BF54DFE653C81A4E3E022E12AB4C462F0A3FDFB0A7C49CB867F9AF80EE69616BC05429A8ED38A736EB2A019A0BD2D';
wwv_flow_imp.g_varchar2_table(17) := '3DC6C1E93F112D812BD543FDAF21DDB627D231313B0DEBA853767581B0EDED171876B6FD5FC8B0C65173A8E7C0904D38DA73002C9F5BD7B73873F2C883046BC4B5A07CF2E4424265748D85D7521DAA9B9F4807E9229D9EEEFC0B0C3B379E40CE7A7A3CF3';
wwv_flow_imp.g_varchar2_table(18) := '4AC7DE02D7D1EAF27F1E3CC05E2202D103E8741F821554C26BE85AAA437549467ECAEACAEACE2F37E9DC7802B91B1B9EB3FD6650F71716C0711D8820B97673ABA16BA90ED52519F9897411C148B7E9C97802D1184834F80FF5661717D1BF386856D8CB4A';
wwv_flow_imp.g_varchar2_table(19) := 'D7119096514813D249BA4D4F4613281D8E814F3EF9CCBCC8B1EB71EC9DB06CA7F262CECFD623197E292D533E0F09F1BBC6843CB30994ED017698096DE242E16E6E5DF90EA7BA24C33765749ADE0B194DA012A13D585C3CF6C7971879992565E8ABC8D318';
wwv_flow_imp.g_varchar2_table(20) := 'AE53B309142EAC8DB4860964A45B2BD7282650E5B036521313C848B756AE514CA0CA616DA426FF15B61A6E2A0575B95B5B5E64A0CC6C3350DE7F171EFBB68AA6D9F454864ACA4ED1FD64934E4ACE3A3EED81D18A0277EEADC6C6A27B6D2A3654BB8E3104';
wwv_flow_imp.g_varchar2_table(21) := '22B250A0BCDFF601E57D3D31E18BB54C2521F9E8916FD90FCDDC4936D54F2D2F6F136335377B01F822132AB2ADB0064F8C20109167737A1AFFDD1D38D4DD0D27F6F5406BE3F6908C6AFB666D2B01938FE7611AF7CEC8D6A64387708B251D6F546DDB74F4';
wwv_flow_imp.g_varchar2_table(22) := '1B4120EA79883C17FA4FC1B9C3E8181D44CA58976CBB31350D5F8D7FEBF596141A52EBC9884134DDA2A8E70933798828446CB2916CF5BBD5D622998C2010014FB7ADB0F63CB9C4201BC956539231040ADB98A718416AC9D662EDA032630854AAA15C5E1E';
wwv_flow_imp.g_varchar2_table(23) := '049840E5C1B56EA43281EAC6D5E5692813A83CB8D68D542650DDB8BA3C0D65029507D7BA916AC44A74D0DEA217B4DC997B885B0FE947764EECEB869FE32B5CF8BFAD106926501E2614C27C756C0CC667679E974C7C3F8BBBF98BF0EEC0404D2C563E37BC';
wwv_flow_imp.g_varchar2_table(24) := '02074CA03C90279F3CF1C8D3D1D60EBF3C71DC2BFD7AF29E9737897B577D7B0B9F70CD135157A7DC2BE7B97B0A0944E927870F7BEF03A2A74CE99852B6CC3BE15F1E024CA03C226C786F6C0568C1E0AF6CCA1E67CBB2F9FC97B7320A38907DE70FBD3328';
wwv_flow_imp.g_varchar2_table(25) := '9BB2C7D9B26C3EFF65021570A0BBA5C5CB7B90F3D284EC71B6ACA0521D67F0203ACFF9A7BAF7C1485333DC9D99867B8FD371D414D3DC8A7954C6693B023C06DA8E07C4F0650BBF3E7D1A7AF77678C1F0441E3AA63C2AE3B41D0146643B1EDED9017C03D9';
wwv_flow_imp.g_varchar2_table(26) := '6F0607612DF35447AB01B1CB3ECD0C248B09540446264E117032457C0B2B8D115F51040126501170B8A834024CA0D218F115451060021501878B4A23C0042A8D115F510401630894C457EED64AAA255B4B616A0C81E656D64AB53534E5B5646B29D08C20';
wwv_flow_imp.g_varchar2_table(27) := '10BDD4FB9F5353F068235EAABD552F271BC956B2D98464048122F85113C74DC1EFFE320AFFC057B5AC653ED71D2607914D641BD948B692CD262423FE0D22F8251D705210C72F305FFBFB9D90FB45E0979EBBF07B6268B301C90802911F221D1D60612886';
wwv_flow_imp.g_varchar2_table(28) := '836F1B7337F1E5DF39F13CA1F013BDA1ACA9116CFC109D95F739A950D8A7688432815CD7DDA2D7B6852991632C7C750AA7DD2140BEDC5D8D1757AB332012F1FF2EE40BD97C542B0868F8529940B6EB847FCA532B0EACB29D3ABE542690742D2650951D1F';
wwv_flow_imp.g_varchar2_table(29) := '947A1D5FAA13C84A318182F26095E5480D5FAA13C8B1994055767C50EAA5862F95091489266A67EF2028A40D95A3E34BF5F7524A29066E5CA7B70F741A8A6BBD346B69ECDC9BDDF8C161A52F9B29F7401985A3F582B2C1ED1C55250F61A24E20AC2C40DE';
wwv_flow_imp.g_varchar2_table(30) := '3218D8BA689AAE0FB50824856002D538CD747DA845A00E69DF0629D39FA5A97120EBD27CF49DE7438DC66B11E8C6D0107DC7E8A6867EAE5A4D04D0779E0F356CD02290A7D74D7DA2A19FAB561381007CA73E8DCF363C3D9D1FC7D393D92CFE5B13084CE0';
wwv_flow_imp.g_varchar2_table(31) := 'F4BD5F670646ADD4EF81BCF503F74A4D40C646E620803E535CFBC91112008150DA2A347C867FF0A35D9C6A0481F98CCFB4CDD5EF81D08407DE605A5CD6B68605540601212E7B3E0B409BFE1828C7888191AF7E8FA79772B2F8307C085C1D1BBAF06E5066';
wwv_flow_imp.g_varchar2_table(32) := '05D203658D71C07E1F8F6940CD299C088C677C1498758112687C68681DA4F58E10382CE2142A043C9FA06F3C1F056859A00422BBC6CE9FBFEB3ACE252651805ED21445BE209F906F344515540F740C942B7D6078B80F847B0DF3FA73F3F9B8E2088CD35D';
wwv_flow_imp.g_varchar2_table(33) := 'A11CE4A19604DE0365E12183F17E7B1ACFAF66F3F86FC511B84A3E281779A83565EB8172A1C2C0B30F70D3F563CC33E773C5B90D0CDFF13C2E125EC695E64FCB6D5A4508448D383232D2D406C9F7B0D3FB084F79DBA33C9E9DC04772AFD0226150EB3CA5';
wwv_flow_imp.g_varchar2_table(34) := 'CCAC18819E1B427B67C35FBE0D56E44390EE59FC4F893E2FE383DD2340E1341411811BA363E7DFFA3C88ED89DD18517902E558770E7BA565E1BC21A43C23419CC1A241FCE118EB1C8C7C0E97306F94220929188CE2797443327C74FCE0ACAA12A8C04AEC';
wwv_flow_imp.g_varchar2_table(35) := '9D5EBFF945572A116D15B613136E24262C37E658760C52A93D9665BDF8844E41657332E8597524473C22E099B4ADB87452F863C7E9E9896FCE5E5CAC742F630EB2DC12468011600418014680116004180146801160041801468011600418014680116004';
wwv_flow_imp.g_varchar2_table(36) := '1801468011600418014680116004180146A01610F83F5A5A0345EFDE27F00000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16884330835000086756)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C07000000017352474200AECE1CE900000044655849664D4D002A00000008000187690004000000010000001A000000000003A00100030000000100010000A00200040000';
wwv_flow_imp.g_varchar2_table(2) := '0001000000C0A003000400000001000000C0000000004D3B39CA00000DB4494441547801ED5D5B7313C9153EBA58B26CC0048C830D06E2DD4DC266970DB92C49E5619F5295FC887DCE0FE31FE42579A08A4AAAF2C066812C249B4AC89A0583CD9ACB620C';
wwv_flow_imp.g_varchar2_table(3) := '9665EB92FE466EB9751924CBD2ACECEF3B55D28C7A7ABAFB7CE77C3D3DDD6746A94BD7AFD54C220448114893EA2DB585408480082047A0464004A036BF941701E403D4088800D4E697F222807C801A011180DAFC525E04900F50232002509B5FCA8B00F2';
wwv_flow_imp.g_varchar2_table(4) := '016A0444006AF34B7911403E408D8008406D7E292F02C807A8111001A8CD2FE54500F90035022200B5F9A5BC08201FA0464004A036BF941701E403D4088800D4E697F222807C801A011180DAFC525E04900F50232002509B5FCA8B00F2016A0444006AF3';
wwv_flow_imp.g_varchar2_table(5) := '4B7911403E408D8008406D7E292F02C807A8111001A8CD2FE54500F90035022200B5F9A5BC08201FA0464004A036BF941701E403D4088800D4E697F222807C801A011180DAFC525E04900F50232002509B5FCA8B00F2016A0444006AF34B7911403E408D';
wwv_flow_imp.g_varchar2_table(6) := '8008406D7E292F02C807A8111001A8CD2FE5B38260F808D4B6B7ADF2E68DD5B6CB562BEF7C2AF52D6A4F65B396CAB80FB6F88C652D3339E9B663C36F1C790D22C0901CA05A2A59E5F56BABBE7E63D5D2E65B6BA96D6D59CDB69AF26CBB5FE9FCB8A58F4C';
wwv_flow_imp.g_varchar2_table(7) := '5AE6C811B79F6F3AAE1F83414004180C8E8D522AEBEBB6FDFCB9C1A9F72B200E3E65575E2A97B3B193272D73F4E87E8BD5F90102224000C67E76AB1B1BB6FDEC995537DB7BFB8C1BDECC39E79D393E6585B19C159C3317DCF0A690AB0F718A5BDB5674C3';
wwv_flow_imp.g_varchar2_table(8) := 'A4A2234D717BCB565FAED9B273FA8A1B267901A1B656562CFDEDB736363D6DE989097F48DB7D2090BA74FD5A6D1FE7D39F8AF1FDD6EAAA55DD183F949C73F2F9533376F6E4099B3D366599F4DEE61B2AD5AAADBC5AB347CF5FD8D2D355DB6AB9A2A4DD3D';
wwv_flow_imp.g_varchar2_table(9) := '426E6646F70921E87DEC8B007D80E64FA96E145DAFBC6CB54AC52759D6F5F617CF9FB7F7E7662D9BCE34D2F7B353AE56ECCBE515FBF78307560EAE0AA94CC672B373EE6A50D84FF1D4E78A007D9ABFBCB666DBAEE7B75AFD029A4AA5EDDD3367ECD2FCBC';
wwv_flow_imp.g_varchar2_table(10) := '8D0F69F666D35D6DEE2C2DD9FF1E3F76D556EB2D4FA56CCC5D09B253537D6AC27D9A08D087FDE1F8E5972F1B674E8C17EC930F7E622726261B69C3DC79B1F1C6FEF2CF7FD9C666B1514DF6F8F188088D04EDF484C0DE06A63D1579B833B53AFFF4F1EFD9';
wwv_flow_imp.g_varchar2_table(11) := 'EF2F5F4ECCF9812E88863A51B7171032BA22F9046D7B424004E809A67A260C7BC29E7F616ECE7EFBE107431BF2BCAD691866A16EB4C10BDA86364A7A474004E8112BDCF0863D2C1CEFD7EFBE676937F6FFAE0475A30D2109D046B455D21B02DF9DF57A6B';
wwv_flow_imp.g_varchar2_table(12) := 'DF48E48AA63ADD6C8FBFE1C5D0E3CA3BEF8C44DBD008B4A5311C7237E5D1CC94BB61967447400B61DD318AE6F9FD54E7C4F8B87D72F1625F3DFF33171AB1F4E2B93D7FB5EE16BD4AEE26B6BE6886320BB9BC9D3C76D4E64F9CB46917FAB017C195006DFA';
wwv_flow_imp.g_varchar2_table(13) := 'D3ED5B5199682BD626F26E564AF27604340BF4767CDC7062C34A8F1E45B930D5F9BB9FFF6C4F37BC55375DF99F27DFD8976E0E7FD3397D2F32EEC8F0BE5B4BF8D1E9EFEF8968981DFAF3CD5B8D29D2FCD9B35A31EE02B886405D0042788317CCF3EF65AA';
wwv_flow_imp.g_varchar2_table(14) := '73C9852DFCF1EF9FDBAD7BFFEDD9F95117888273702ECAE855D036B4D14BD8769FA66D33021A0235E3D1F40B816D3EB6072BBC58E4EA55EE2C3DB2BBF7175DF6DD48935476CC45764E1AC218D26E1607A1CF10844857DD981DE11415173D5A2BD7C7EF6F';
wwv_flow_imp.g_varchar2_table(15) := 'DC3CFF5FEFDEB50F7FB0E0EA3E1BE5EDF68536DE773143583146DBA18302E8E2511301E2B189A23AFD618437F4BAC2FB37D77B7FED9CD00B1C3DEB82E1E2566B11E999C1C711636CC6A2A94C4480821820D0DDFB5FD9FAE686FDE6BD1FFA2263B76823DA';
wwv_flow_imp.g_varchar2_table(16) := '7A77F1AB280F2253458058B84C43A0186C10CFEF439A11D886D89E5E043D7FE8FC99C923367EE142ACF3772A1344C13938D70BCA44D9BD08DA8A3643A003749174464004E88C4BF4308B3F84A8CE5E02DB305EAF0F7BEA6766DD7469EE8C5BA8DA632468';
wwv_flow_imp.g_varchar2_table(17) := '74B63B07E7A20C2F28BB977B02B4156DF6820773249D1110013AE3123DC9E50F21A4B99B60B6E7E6BD7B2E5B7DCC8FDE7B6CE654B7D3BA1E4719BB57825A5407EAEA26619BF1549AA433022240075CB0F0E51F63C4C32C88E7EF2698EAC44D2B0463FEDC';
wwv_flow_imp.g_varchar2_table(18) := 'ECE96EA7F47C1C65F91B66D481BABA49F40C826B3B04BA4027493B0222403B26D103EC3E194F72F5F2300BE6F9BDE086B7AF618F2FA075EB864351993BE9615DAD59FD6FB4196DF78287F225ED088800ED98446F6FF0C9788CB19B6085D72F7261AA336E';
wwv_flow_imp.g_varchar2_table(19) := 'B6A75B396F3B8E3251360475A1CE6E12B61D6FA490B4232002B463B233FD583F806778BB09C21BBC609E7F5812961DD619575FD8F6FA946A5C4EDE7411A083ED4367C103ECDD04B13D5EB0C8352C09CB0EEB8CAB2F6C7BA8535C7EC67411A083D56BC173';
wwv_flow_imp.g_varchar2_table(20) := 'B7787B433741609B17ACF00E4BC2B2C33AE3EA0BDB1EEA14979F315D04E860F5B0B7F4AF2EE990AD91E4A33A91E0676B1A0707B813961DD6195745D8F650A7B8FC8CE9224027ABBB579278E96501AC1C852CEC9CD1CFA297AFACDB3628BBA9CE98F39ADA';
wwv_flow_imp.g_varchar2_table(21) := '1EE814939D325904A034BB94F60888001E096D2911100128CD2EA53D02228047425B4A0444004AB34B698F8008E091D09612011180D2EC52DA2320027824B4A5444004A034BB94F60888001E096D2911100128CD2EA53D02B46F86C31BDFCA78EF4FB158';
wwv_flow_imp.g_varchar2_table(22) := '8FFF678B9571714508AE4B170A96757FBCC7FA9F6374EF058A5E74EB9EA9AD16377C27C0B97584C72B532AF8B857AAA70B139673AF6264FB6F62AA21107AFBCD870FE5FC1D288F0EA18E0DD7ABD569AE00E8F94BCBCBE6FE7B34327FC6FDC1DC958505FB';
wwv_flow_imp.g_varchar2_table(23) := 'C8FDC9DC29D7FBE533547D81952A557BEA9CFE0BF7DAF71B8B8B0E16878BFB00A3F173E768AE0434F70025F756353FEC9972FFB1FBE9C7576C56FFB51B75062BEE7EE8EA67376CCD6D21180EE57B7C176974C201FEA2E8F670C3EB9D1F3DBF9CBFD963D1';
wwv_flow_imp.g_varchar2_table(24) := '11001360030156C08C41280880D91E2F18F6A8E7F768EC6E8109B0F11262E6D30EE3968200B8F9F58231BFA43302213621669D731F8E540A02840F84E38657D21981109B10B3CEB90F472A05012C58E4629BEDD98B9B36611360B697320E5A5E0E021C34';
wwv_flow_imp.g_varchar2_table(25) := 'ABA8BD892120022406B52A1A4504448051B48ADA94180222406250ABA2514440041845ABA84D892120022406B52A1A4504448051B48ADA94180222406250ABA2514440041845ABA84D892120022406B52A1A4504448051B48ADA941802344F8425866897';
wwv_flow_imp.g_varchar2_table(26) := '8ACAB59A7DFE64C5EE3C5EB6276B2FA3DCA7A78EDB25F7AFF0BF383D6BD954AA4B093A3C4804448041A2D9A5AC57EE01F4ABFFB86DCBCF9E35E57CB0FA8DE173737AC93EFDE9653BD6C31FF33515A01F7D23A02150DFD0EDED44F4FC9D9C3F2C05C4401E';
wwv_flow_imp.g_varchar2_table(27) := 'E495248380AE00C9E01C0D7B7CCF9F76EFE4B97CFE822DCCCC44B52FAEAEDAED075FBBA8ED6A7475C010E9577A702711CBE80A9008CC168DF97D5570FE1FCFCF5B2E9F8F3ED8479A17DC1F48924140044806E7C60D2FAAF33D7F587598E66F8EC3E3DA1F';
wwv_flow_imp.g_varchar2_table(28) := '0E0222C070706D2BB554DAFD336DF4FCAD12A685795BF3E9F760111001068BA74A3B6008880007CC606AEE60111001068B676C69F960D8B3150C87FC09615A98D71FD77638088800C3C1B5AD54ACF67AC1B467AB846961DED67CFA3D5804B40E30583C63';
wwv_flow_imp.g_varchar2_table(29) := '4B43A803567B2198F387F8991FBF0E1025BA2FE49524838008900CCE519C0F421DB0188605AF9BF717A34F6BF573D3D351DED674FD1E0E021A020D07D7B65211E486381F38789CE018F228202E0EA1C1A7EB0A30784C634B4490DB1F7EF9B1A24163114A';
wwv_flow_imp.g_varchar2_table(30) := 'FE80089030E6E8DD11E7A3589F84818FA94E43A0186094CC818008C06167691983800810038C923910100138EC2C2D631010016280513207022200879DA5650C0222400C304AE6404004E0B0B3B48C414004880146C91C0888001C7696963108880031C0';
wwv_flow_imp.g_varchar2_table(31) := '289903010E02B8F7F0782955AA7E57DB16049AB009306BC976A87EEE7AC6A152AB5999547637E6EF6971A3F9A07E351008B109316B6438843B140448170A0DD37DB1A2974E35C068D909B109316BC976A87E5210207BF468C3683716176D654357810620';
wwv_flow_imp.g_varchar2_table(32) := '3B3BC004D8780931F36987714B4180F4C484A50B1391FD2A958A5DFDEC86481078339C1F98001B08B002660C92BA74FD1AC5AB886BDBDBB6F9F0A1392B4776CD6432766561C13E720FA79C7206CF6728FA82864FE38617637E0C7BD0F37BE73787CBF8B9';
wwv_flow_imp.g_varchar2_table(33) := '73961A1B6BE43DCC3B34048011ABC5A29596DD3DC00E090EB361FBD2CD397F7E6ECE5D0176EF99FA2AE7009D44D5EDC1B0E8DDFC70E800D969E84D0526756C789C1FA0EECE0F0E1DE2D1A80097F6FCFC59ABBA716F797D3DBA2AD4CA657779205B1F70F3';
wwv_flow_imp.g_varchar2_table(34) := 'FC98EA44A7801B5E96317FAB17D211C0030083E7486EF4BCCEDAB6234035046A575F29EC088800EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00';
wwv_flow_imp.g_varchar2_table(35) := 'ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF';
wwv_flow_imp.g_varchar2_table(36) := '0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC';
wwv_flow_imp.g_varchar2_table(37) := '1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEA8B00EC1E40AEBF0840EE00ECEAFF1F590DB8195D1FA0770000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16884331188994086757)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A866000000017352474200AECE1CE900000044655849664D4D002A00000008000187690004000000010000001A000000000003A00100030000000100010000A00200040000';
wwv_flow_imp.g_varchar2_table(2) := '000100000100A003000400000001000001000000000067EA1A4900001A3D494441547801ED9DEF6F1C459AC79F9E9E19DB891D27B6F38390C40910482EC12221D1015901CE5970D2BEDCDB2CF7825B098993565A9DB43AD069FF849590569C56DA17BB5A';
wwv_flow_imp.g_varchar2_table(3) := 'DD8A17B7B0B76F4EE224381F266803779010141262209B100289E324B613FC239E999EBEE7E999CEB4ED99714F3C5D55DDF32DA9E7477575D5F37CAAEAE9EAEAFA4104070220000220000220000220000220000220000220000220000220000220000220';
wwv_flow_imp.g_varchar2_table(4) := '00022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000022000';
wwv_flow_imp.g_varchar2_table(5) := '0220000220000220000220000220000220000220D03C0256F3A28A574CBB86877BB396F304D9F6E354B4FAC972D7B106A5C3E56FCBFB9D89975690B606813CB934C9793AC9E74B876B4D52CABD488EF341CEB5DF1F1D1ABA51E3DA447BB78A01B01E39FA';
wwv_flow_imp.g_varchar2_table(6) := 'F6034ED13E64917B8873548E5D7CB48AFE892EC44D50CEE53846F938E69275CC4E39C73E79EA9973FC5FFC13ED125B01F68E8C1C4851E1698BAC43AE4B4F7055DF90E89C8472CD25E0D2B865D1FB2EB9C78A947EF7F4E0E0F1E62660466C8932003F7CE3';
wwv_flow_imp.g_varchar2_table(7) := '0DFB6CDFBA1F5896F5122B76D00CC490220904B829F091EBBAAFECBE3EF9A73F1E39E2244127D121110660E0ADB7565B6DA917F84EFF335669475232077A9848C0BDC02D835FBAF3C5DF9D7AF6D91913256C44A6581B803D236F6EB229FB5372AD9FB029';
wwv_flow_imp.g_varchar2_table(8) := 'EB69447184058115117069823B8E7FED50EE576706BF3FB6A2B8345E1C4B03B07F64E4810239FFC25D34CF73C56FD3C80F49B73A0197E6B90CBE9626FB171F0F0E4AC761AC5CEC0CC0C0C8F0734CF8377C74C68A34844D3A816956F0C55383437F8893A2';
wwv_flow_imp.g_varchar2_table(9) := 'B131008F1E3F9EC9DF9A7A85ADED3FC50930646D3502D6AB99AEEE974F1C38908F83E6B13000FBFEFCF666276FBFC1AF65E5FD3D1C08184E80C712649C2327BFF7CC65C305E5FBA9E1EEE1F7DE79CA2A145F6749371A2E2AC403810A0197AEBAE9D48F3E';
wwv_flow_imp.g_varchar2_table(10) := '7DF2F0D18AA779BF52E6895496C875AD8191FF79C9728AC3A8FCC6E61204AB45806F585276A50C1397E55AC174FB9B299857F9877F4F96F5BC6E40481F04564CC0755FE3CEC11F7379366E68B1912D808177DFF96754FE15173B44600A01BE917965DA14';
wwv_flow_imp.g_varchar2_table(11) := '79027218D702F09EF9A5D94F940EC8899F2010770205D74E0D99D627609401F07AFB73A98FF1CC1FF7B20EF9AB12E08E413B5BDC6FD2DB01631E01E43DBFF7AA0FBDFD55CB0E3C134080CBB6947129EBA668638C01F006F9E03DBF29E502724446C03D54';
wwv_flow_imp.g_varchar2_table(12) := '2AEB9125D050C4463C029487F7FE7B4392233008C49BC0DF9B306C58BB01284FEC39C97989B1FDF12ED090BE3102D33C81689FEE0944DA1F01BC597DA8FC8D151D844E0281CE72D9D7AA8BD61680379FDF6DFB8A7BFD31A5576B3140E25A08F05462C79A';
wwv_flow_imp.g_varchar2_table(13) := 'DFAE733D01AD2D006F310F547E2D650F891A4080CBBE5707348AA2AD0520CB7851C6FE9AEFFE58C947630140D29A09C8CA4279679BAEE5C5B4B500640D3F547ECD850FC9EB27C03740AF2E6892448B0190D57B4B0B786AD21AC982804104A42E489DD021';
wwv_flow_imp.g_varchar2_table(14) := '921603204B7763F55E1DD98D34CD2460ED28D509F5D2693100B26EBF7A55912208984B40579D506E0064C71EEE79C4A61DE6964548A68180D409A91BAA93566E0064BB2ED54A223D108803011D7543B90190BDFAE290199011045413D05137541B00CBDB';
wwv_flow_imp.g_varchar2_table(15) := 'A8533559A40702312050AE1B4AC7E6283500B24537BFFBC72EBD31288C10510301AE1B5E1D5198B45203E0146D34FF15662E928A1F01D57544A901B0B0E047FC4A2424564A40751D516A0098245A004A8B13128B2101A575445987C3AEE1E1DEAC4DD738';
wwv_flow_imp.g_varchar2_table(16) := '4394A519C3CC87C820E0E61C5A3F3A347443050A652D80ACE53CC10AA1F2ABC855A411670256B9AE28D141990120DB7E5C8946480404E24E40615D5167008A567FDCF305F2838012020AEB8A3A0360B9EB94C04322201077020AEB8A3A0340040310F782';
wwv_flow_imp.g_varchar2_table(17) := '09F955115056576000546529D20181F0041268005CB400C2E73F42B634018575455D0BC0820168E9420DE5C313505857D41900226336440C9F130809025A0828AB2B2A0D80169248140440A036011880DA6C700604124F000620F1590C0541A036011880';
wwv_flow_imp.g_varchar2_table(18) := 'DA6C700604124F000620F1590C0541A0368174ED53389304026E8137A19E99A1E2EC1CB94E81E4BF1C542C2E542F95222B9D2E1D769A52AB3AC85EBDDAFBBF3020FE2589000C409272B3AC8B9BCB91333DCD0757FCDBB7D9D75D5E4B3608729D1CE29CEF';
wwv_flow_imp.g_varchar2_table(19) := '6E519E676FA7DADBC9EE5CCD472759D9ECF2F12044AC08C000C42ABBEA0B5B9C9BA3FCB5EB5CE9E7EA070C7DD6F5E292F8F2D7AFB331E8A0CCFA3E4A7574848E0101CD2600036076FE84924EEEDA52F19D99E9AAE1DBF9CE7DEFFAF5B4969BF41D992C75';
wwv_flow_imp.g_varchar2_table(20) := 'F0FF8E4C86BF4BE34DE672799ACBF3C1F1CCE57334C58F0CDF5EBB46B7CBAD013F523104F3972EF1A341A76708D022F0C9C4F71B0620BE79C7CFF48E7767766EDE622D1636F33B57ADA2ADEB37D0D6DE1EEA93E67B9DC598BADA6DEAE2A67ED0B9F7DF4F';
wwv_flow_imp.g_varchar2_table(21) := 'D7F931E2D28D09BA746D9CA66767EF9C164323FD0A76F71ACAF4F591656BD9D8F68E3CF871F7046000EE9E9DD62B8BF3F394BB7C995CBE73075D776717EDBBEF3EBA77EDDAA077C3BFC560ACE7B8E4D8DFDF4FDF4E4DD1C9F3E7E9E6F477E5B85C726EDE';
wwv_flow_imp.g_varchar2_table(22) := 'E4CEC559CA6EDE4CA9B6B686D3C005FA09C000E8CF838625900EBEDCD8D8829EFC557C071FD8711FDDC74DFD28165E1483B279FF7E3ACF8F06A72E9CA759AF7391DB1D6C80E4B120BB6993D751D8B032B8402B011800ADF81B4FBC3031C1CD7E5930D66F';
wwv_flow_imp.g_varchar2_table(23) := 'F25BB467FB767A78EB16B2AD6887758861B99F0DCCF6BE5EFAF4D23774E6ABAF4A72F01B84DCE52BFC38D04BE99E1EF6838B0B011880B8E414CB991F1FA70237C57D67A76C7A7CF76EEAEFEDF5BD947C8BA17964DB365AC79D8A1F9C3D4B4ED1E1745DAF';
wwv_flow_imp.g_varchar2_table(24) := '3F42C618643660F7372519D18444A2BD653441404451225098BAB9A0F24B93FF99FDFB9457FE607E88E111194416DF89811259E1E24100062006F924A3F8F2DC13EFBB6EEED5FFDB7DFBA967D56ADF4BDBB7C820B2884CBE1359456638F309C000189E47';
wwv_flow_imp.g_varchar2_table(25) := '5E27DB95CBDCC22E3DF367F91DFED37BF67AEFF14D115DC614884C229BE758D6799679F11B0A53E4851C150230001516E6FD928AF42D577E7EDF2FCEE267EF27F7ECA1CE15BC722B729CD3F3B7E91ABFCEBBC81D8A72C86FF1937377EB4426914D64F41C';
wwv_flow_imp.g_varchar2_table(26) := 'CBECC9BE8238EF56165C179E003A01C3B3521EB2C0EFD9DDDCFC9D740F3EF4206DEC5A73E77FD81F79AE8CDF4E4DD2251ECE7B99DF20147852503597E649409BB9277F2B0FEEB977ED3ACA3438C0476413193F1C1DF5A217D94587F40AC7245493157ECD';
wwv_flow_imp.g_varchar2_table(27) := '210003D01C8ECD8F855FAD1578149EEFFA37DD433B376CF4FF86FA2EBA45FAE2EA55FA945FD7E5160DEBAD16811886AF39BC1CD29C7F985F2F3EB87123A5FCBB7AB58B16F9898C57B913F0E2D815EF8CE8905EC3468B671BC2994700B9625E9E7812E527';
wwv_flow_imp.g_varchar2_table(28) := '26BDE9BBF227C595E7111E8DD7889361BCFF79FC049DF8E28BEA955FA6FF7225F7C6F357A99C6230E45A8943E26AC489AC22B33899822CBAC09949002D0003F345DEA517262B95E6C12D5B1A7AEE3FCF1383FEEFF3B33CE53F30E79FEFE2FEB4DE14CF13';
wwv_flow_imp.g_varchar2_table(29) := '583C7E5FE615C8B05E7F1A3171EB41DCCCDC2CFDF72727E9AF1FDACDA30CFB42D192FE009179F4EBAFBDF0A24B7A6D37D61608454F6D201800B5BC43A5E655FE7205CCA433B477CBD650D749A0CF787EC0C9735F06C25B64AFE92A4DDAE1053F6A393108';
wwv_flow_imp.g_varchar2_table(30) := '76579777880192E9BFCE2D19F7CF5382D9907C70F60CDDCEEFA4BFE271FF619CC8FC171E1D982FF05C05D64574CAF0284238B308E011C0ACFCF0A471BEAB34B977F76FA3B63A153728FE37DCD1F7C9B973152F1E2998BD77B3374E5F56FB09EB24AC8CED';
wwv_flow_imp.g_varchar2_table(31) := '976B89E3F09DC42D69847122B3C8EEBBA04EBE1FBEF5138001D09F070B2490597EAEDC35CB6E475FB8BBE64D9E9C73ECCC677CBF2EBDCAB3B8E5D0BE6DABB7AC971F57A3DFB22498C421718993B8250D492B8C0BCA2E3A896E7066118001302B3FBC6770';
wwv_flow_imp.g_varchar2_table(32) := '5F2499DA1BF69DFF89F3E72BAFF7F8795FA6E83663C10E8943E2A2F29B0079532069857122BBE8E03BE95F80338B000C8059F941455EC7CF775B433E335FBD758BAE5CBFE65FE64DC649B5376F7EBEC4159CE02369499A615C5087A06E61AE4598E809C0';
wwv_flow_imp.g_varchar2_table(33) := '0044CF38740A3274B6C823F27CB735E4D4DA5317BFF22FE18539DA29CD2BF534DB499C12B7EF8269FA7ED5BE833A886E181E5C8D923E3F18007DEC97A45C0C0CD69181383DFC0CBE9CBBCD46E3DA64658A709A47F245E582714B9A92F6724E74B8334780';
wwv_flow_imp.g_varchar2_table(34) := '0307755CEE5A9C8F9E000C40F48C43A7E0ADD75F0EDDC92BF08671D22B7FA7E34F5EE585301A61E2AD16C6DB27A03C3C58D20CFB4620A84B50C76A69C04F2D011800B5BCEBA756284DFA91401D6DE59975F5AFA0B1C028BB14AFD61BB50BA6114CBB5EBA';
wwv_flow_imp.g_varchar2_table(35) := '0B7409E858EF1A9C53430006400DE750A904EF8E1D2167FCCD04FA0C9AD9F1574BE0601AC1B46B8517FFA02E411DEB5D83736A08C000A8E11C2A151937EFBB8E6CB85EFCB9DB9577EB8D0CF6F1D369F43B984630ED7AF1047509EA58EF1A9C5343000640';
wwv_flow_imp.g_varchar2_table(36) := '0DE750A9B881E6B1BF69C77217CE05A60B072BE772D7DDEDF9601AC1B4EBC517D425A863BD6B704E0D011800359CC3A512583CC3B2C22DEEBD60C24F240B822F16BD22D7C2B41787ABFC5FA04B40C74A08FCD2450006401779A40B020610800130201320';
wwv_flow_imp.g_varchar2_table(37) := '0208E8220003A08B3CD205010308C00018900910010474118001D0451EE98280010460000CC804880002BA08C000E8228F7441C0000230000664024400015D046000749147BA2060000118000332012280802E023000BAC8235D10308040F8B5A20D1036';
wwv_flow_imp.g_varchar2_table(38) := '292214E7E6A8C82BEBCAD45837B079477035E00BBC3DD7446079F030BA17266E1035B89F5F98781784296F54EAFB7D186281D09BB395750E45C71CEBE63B4B7628E225C453EDED94EA08B7088A7F2DBE574E000660E50CC3C5C0936064A3CC02EFC61B66';
wwv_flow_imp.g_varchar2_table(39) := '4EFC388793A311A763D5DD2FBFB9D48888BC5598430E73A8E6C410A4791DC47477B76C855C2D08FC9A4C0006A0C940AB4527153EC7DB7C0717FCAC16AED5FD84537E7C9C0DC42D6F5392E0D4E356671395FE300051912DC72B857A9EF7C85B78D7B77885';
wwv_flow_imp.g_varchar2_table(40) := 'DDB6F2C69C2D7EA72BF2EA82BC186A69D390D2A62662288559DBB66DD84F30E2F209031025606EF6CB9D3F58F9F76EDD4ACF3EF810F5845CF22B4AF14C8A7B82770D7AEB8BCFE9F4A5D223853013766DBC33111E07A2CB29BC05888EADF7CC1F6CF6FFCD';
wwv_flow_imp.g_varchar2_table(41) := '9E3DF4DCC303A8FC55988B411436C2C877C24EFA4DE0A2230003101D5BAFC3CF8F5EEEFC83FDDB95ACD9E3A719B76F79181246C2CA77D2690A171D01188088D8CAABBE4AD3DFF29AFD2DFEB41F8AB4309247246EF77BE185A1B0848B86000C40345CBDF7';
wwv_flow_imp.g_varchar2_table(42) := 'FC7ED4D2E187677E9FC6F2DFC24A98F94EC64CC045430006201AAE81BB3FDFCB789B2FB8C6080499555A528DC581D0CB138001589ED15D85088EF0A3141AFF0D430C305BC0B2E18870413D023000F5E8E01C08249C000C40C23318EA81403D023000F5E8';
wwv_flow_imp.g_varchar2_table(43) := 'E01C08249C000C40C23318EA81403D023000F5E8E01C08249C000C40C23318EA81403D023000F5E8E01C08249C000C40C23318EA81403D023000F5E8E01C08249C000C40C23318EA81403D023000F5E8E01C08249C0056044A7806D752AFC0AB15DDE4A5';
wwv_flow_imp.g_varchar2_table(44) := 'B8C4ADE1C94A192CC2590B55A2FD6100129DBD4B95BBC64B6FBD73EE4B1ABD7285726503906503B0EB9E7BE8F0033B697D601AEED2ABE1933402300049CBD13AFA9CE17D03FEE3C409CAE5F30B4289213875F1228D5EBE4C7FF7E8A3B4A7A777C179FC49';
wwv_flow_imp.g_varchar2_table(45) := '2E01F40124376F1768F6EDEC2CBD7EFCF892CA1F0C248641C24858B8D6208016406BE433BDF9D9197278792D71693B4DFBFBFBA97FC37AEFFFC5F16BF431B7000A4EC10B2361FFF1C041EF1C3E924D002D8064E7AFA7DD0437F1A592FBEEF19D3B69E796';
wwv_flow_imp.g_varchar2_table(46) := '2D94CDB67987FC163FDF4958B9062EF9046000929FC734363DCD5A9636DDE84867685BDFD2677CF1937325E796AF6901382DAE220C400B1480D9C0DD7CD5AA5544297BA9D6ECE79D2B9F095EB334307C92420006202939093D40E02E08C000DC05345C02';
wwv_flow_imp.g_varchar2_table(47) := '024921000390949CACA3472A30CAAF58746A860C9E0B5E53F3029C883D011880D867E1F20AACE9E8B813E8D6CC0CE578CFBDC54EFCE49CEF82D7F87EF84E1E011880E4E5E9128DB675767AEFFEE584C373004E7C75915CB778279CFC163F39274EC609C8';
wwv_flow_imp.g_varchar2_table(48) := '3570C927808140C9CF63CAA652F4188FF3FFF3E7673D6DCF5F1DA3A95BB768DBA68DDEFFAFC7AED2C45C65F4DF633C2640AE814B3E011880E4E7B1A7E1E11DDBE9DCF8551A9B2CEDB62B157EE2C28525DA6F5AD74387B76F5FE20F8F641280994F66BE2E';
wwv_flow_imp.g_varchar2_table(49) := 'D1AA8DEFE82F1C3C480F6EA96CBDBD38909C93301216AE3508A005D01AF9EC69B93A9DA67F1818A00BDBFBE9340FF7BDCE8F01E2FAD6ACA1BD3C2F60C79AEEF2A6DC9E373E5A80000C400B64725045D9A6F43EAEE872C08100DA7A280320D0C20460005A';
wwv_flow_imp.g_varchar2_table(50) := '38F3A13A08C000A00C80400B13800168E1CC87EA200003803200022D4C0006A085331FAA83000C00CA0008B43001188016CE7CA80E023000280320D0C20460005A38F3A13A08C000A00C80400B1380018828F32D4CAB691A59B06C1ACA2511C1002C41D2';
wwv_flow_imp.g_varchar2_table(51) := '240F3BB0F476A1F63A7C4D4A2D79D104990559264F53AD1AC1004484DFCAF89B6C10156FDFA6CA025C112598A068859530F35D90A5EF87EFE6108001680EC725B1D8AB79038EF26380CB7BEE9DBD7E63491878542720AC8459C9595462593D2C7C574600';
wwv_flow_imp.g_varchar2_table(52) := '066065FC6A5E6DF1E21BA95595D578FFEBCC699A296FCE59F3229CF018092BDF09436109170D01188068B87AB166FAFAF85B96E0209A9A99A67FFBE8439A9A9FF7FEE363290161E331625625675189E1D2B0F0690E0198D6E670AC1A4BAABD9DD23D3D54';
wwv_flow_imp.g_varchar2_table(53) := '982835FF2F4F4ED2AB478FD263F73F407B376DA0BEF655D466B7B60D9E778A74FDF62C9D1E1BA7FFFDCB39CA15F277580A3B6108171D011880E8D87A316778D75D799E756EDEF4FE4B017F8F97E79603AE3601BBBB9BEFFE4B7731AE7D05CEDC0D011880';
wwv_flow_imp.g_varchar2_table(54) := 'BBA1D6E035D98D1BA9D0D64679E908ACB3355783D1263338EF522C153FBD766D32F5334C2B180045192205DAEEEAA2C2D41439DF4D939B435F4010BD956D633EBC831173B2F0DE3F8826D2DF300091E25D18B914EC4C6FAF772C3C837F20A087406BF740';
wwv_flow_imp.g_varchar2_table(55) := 'E9618E5441C018023000C66405040101F5046000D433478A20600C01180063B2028280807A023000EA992345103086804A035019E2658CFA1004048C24A0ACAEA833002E4D1A891A428180690414D6157506C0820130AD9C411E430928AC2BEA0C00C100';
wwv_flow_imp.g_varchar2_table(56) := '185ADC2096790494B5966100CCCB7C480402093400AEA54C29941F108835018575455D0B20E55E8C75A6407810504540615D5167001CE70355FC900E08C49A80C2BAA2CC00E45CFB7DCE1437D61903E141207A026EB9AE449F12A7A0CC008C0E0DC9BA58';
wwv_flow_imp.g_varchar2_table(57) := 'A34AB4422220105F02A3E5BAA244036506A0ACCD31255A211110882F01A57544A90170C952AA5C7CCB00246F5502AAEB88520360A71C1880562DD9D03B1401D575A4B4687D28D19A12C81A7867788C97CADFD094D81009082489804BE3A70E0F6D629594';
wwv_flow_imp.g_varchar2_table(58) := '75962B6D0188629645F236000E044060118172DD5056F92579D506804D9B8BC78045198FBF20200474D40DE506A048E97791DD2000024B09E8A81BCA0DC0E9C1C1E3DCC6F968A9FAF00181D625207542EA866A02CA0D8028E8BAEE2BAA15457A20603201';
wwv_flow_imp.g_varchar2_table(59) := '5D75428B01D87D7DF24F6C062E989C21900D04D411702F94EA84BA14FD94B418803F1E39E2708FE72F7D21F00D02AD4C40EA82D4091D0CB4180051D49D2FFE8EBB3D2774288D3441C018025C07BCBAA049206D06E0D4B3CFCE90E5FE5A93DE481604CC20';
wwv_flow_imp.g_varchar2_table(60) := 'C075C0AB0B9AA4D16600445F8772BFE25600B6C9D594F9485633012EFB5E1DD0288656037066F0FB322CF8358DFA236910D04780CBBE5707F449A07E24E0625DD364FF82FDA617FBE33F08249CC074B9EC6B55536B0B4034FF7870F01C7FBDA895021207';
wwv_flow_imp.g_varchar2_table(61) := '01F5045E2C977DF5290752D46E0044965383437FE0BE807F0DC8859F20906002D6AB5E99374043230C8070C8AC59FB1261C110038A0444889680752CD3D5FD72B469848FDD180370E2C081BC9D718E704BE06A78F1111204624480CBB6947129EBA6486D';
wwv_flow_imp.g_varchar2_table(62) := '8C01102027BFF7CC65379DFA11FF2C980208728040930814A46C4B196F527C4D89C62803201A7DFAE4E1A3FC28F0F3A668874840C01802D6CF4B65DB18813C41542F09164E7BD7B50646867F4F96F57CB80B100A040C26E0BAAF71A7DF8FB93C2B5DED27';
wwv_flow_imp.g_varchar2_table(63) := '0C11E35A009ED00CCA0346967496E071204C4E228C8904B8EC5A2F9B5AF90598992D8040563EFCDE3B4F5985E2EB2CE9C680377E8280D904B8C34F9EF94D6CF607C199D90208482800ED6C713F5E1106A0E0A7E104AC6352664DAFFC02D1780320424ACF';
wwv_flow_imp.g_varchar2_table(64) := '29BF3B1DC46021A1016734011ED02665D5B4DEFE5ACC8C7F04582C38770E3EC77EBFE1A373F139FC07018D04643ECB8BA68CF00BCB21162D80A03202982751EC63BFDF622A71900C7E6B21509ACEFE5B299371ABFCC22B762D806026EF197973934DD99F';
wwv_flow_imp.g_varchar2_table(65) := 'F276233F614D7A82E7F01B04222520AB59F1621E329F5FF794DE95E8196B03E02B3EF0D65BABADB6D40BAE4B3F639BB6C3F7C73708349F807B41D6F09365BC74AEE4D32CBD1261007C183F7CE30DFB6CDFBA1F5896F5122B76D0F7C73708AC9480ACDB2F';
wwv_flow_imp.g_varchar2_table(66) := '4B77CBEABDBA16F05CA90ED5AE4F9401082AB87764E4408A0A4F5B641DE296C113FC88800D498380F0BB3E01DEA853F6EA93EDBA64C71E1D9B76D417B03967136B0016E1B11E39FAF6034ED13E64917B88CFC9B18B8F56D17F110EFC5D444086E88EF271';
wwv_flow_imp.g_varchar2_table(67) := 'CCE529E9B245F7274F3D230BD51837747791DC2BFEDBB21560D7F0706FD6729E20DB7E9C8A563F77E8AC639AA5C3E56FCBFB9D593161446002813C57E549CED34916A674B8D624A5DC8BE4381FE45CFBFDD1A1A11B26080A194000044000044000044000';
wwv_flow_imp.g_varchar2_table(68) := '04400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004400004';
wwv_flow_imp.g_varchar2_table(69) := '400004400004400004400004400004400004400004400004400004400004400004400004400004400004E24CE0FF0178B6D4FAE483A8100000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16884331438235086757)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000000017352474200AECE1CE900000044655849664D4D002A00000008000187690004000000010000001A000000000003A00100030000000100010000A00200040000';
wwv_flow_imp.g_varchar2_table(2) := '000100000020A0030004000000010000002000000000AC8662F30000018B494441545809ED55C14AC340107D9BA6C59296B618A57AB0202216C463FFC52FF4EA07089E3D2B28F562AB420BD5146C4CDB34BBEE0411034A66BB875E3210989D7D3BEF6576';
wwv_flow_imp.g_varchar2_table(3) := '76579C5D5F296CD09C0D72A7D48580A2024505DC758EA15C2EE14511FC6A355D3ED17EA87DA752314E672C2009439C7A35740F3A19B2FBD10877E10C25CFCBC4F30646029494E894CAE8B6DB18BE0778789BA4F94FB6FD34F6F134C0B3C60887DF5A7CA4';
wwv_flow_imp.g_varchar2_table(4) := 'A692BAD447BB3B88E21837933166F55AFA914F319A238C891909508B059A7AAF07FACF4BB5FA0F0FF914A339C298989900A5E00881384980DF65D63EC5684E698C89B17B809A4F7E46B87D7DC138982216599AF1372F6192AD90DD8C82F31C13F9B9EEFA';
wwv_flow_imp.g_varchar2_table(5) := 'E3562BCBFACFA81F04B8180E5822585B20E77336396922A1B486632C019C44EB62AC045C3EF6419F8DB19BF02F92399D064BB312D0DBDBB7A407AC041C361AD602583D4077FB22916C32C272DF03D63DA0562BACA65340DF742CD3B7A1DB6C42B8F905CE';
wwv_flow_imp.g_varchar2_table(6) := '4768464A54F67D16B72988B505A6494DF08580A2024505BE00E7A88DFB221AFDDD0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16884330580565086756)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA000000017352474200AECE1CE900000044655849664D4D002A00000008000187690004000000010000001A000000000003A00100030000000100010000A00200040000';
wwv_flow_imp.g_varchar2_table(2) := '000100000200A00300040000000100000200000000000BF8B585000034D0494441547801EDDD699324C77918E09C7BEF137B60712C9602404222018114A570880E9952D88ED007FD002BC2FEE22FFA45FAE22F7684FC136C878312248B52982629103A08';
wwv_flow_imp.g_varchar2_table(3) := '1080805D005CEC893D66CF399D6F2F008E16BB95BD33D5DD559D4F223A66B0D59595F9BCD9536FD79135F3EA1B3FD84C0A0102040810205095C06C55BDD559020408102040602020013010081020408040850212800A83AECB04081020404002600C1020';
wwv_flow_imp.g_varchar2_table(4) := '408000810A05240015065D9709102040808004C018204080000102150A48002A0CBA2E1320408000010980314080000102042A1490005418745D26408000010212006380000102040854282001A830E8BA4C80000102042400C6000102040810A8504002';
wwv_flow_imp.g_varchar2_table(5) := '5061D07599000102040848008C01020408102050A18004A0C2A0EB320102040810900018030408102040A0420109408541D765020408102020013006081020408040850212800A83AECB04081020404002600C1020408000810A05240015065D97091020';
wwv_flow_imp.g_varchar2_table(6) := '40808004C018204080000102150A48002A0CBA2E1320408000010980314080000102042A1490005418745D26408000010212006380000102040854282001A830E8BA4C80000102042400C6000102040810A85040025061D07599000102040848008C0102';
wwv_flow_imp.g_varchar2_table(7) := '0408102050A18004A0C2A0EB320102040810900018030408102040A0420109408541D765020408102020013006081020408040850212800A83AECB04081020404002600C1020408000810A05240015065D9709102040808004C018204080000102150A48';
wwv_flow_imp.g_varchar2_table(8) := '002A0CBA2E1320408000010980314080000102042A1490005418745D26408000010212006380000102040854282001A830E8BA4C80000102042400C6000102040810A85040025061D07599000102040848008C01020408102050A18004A0C2A0EB320102';
wwv_flow_imp.g_varchar2_table(9) := '040810900018030408102040A0420109408541D765020408102020013006081020408040850212800A83AECB04081020404002600C1020408000810A05240015065D9709102040808004C018204080000102150A48002A0CBA2E13204080000109803140';
wwv_flow_imp.g_varchar2_table(10) := '80000102042A1490005418745D26408000010212006380000102040854282001A830E8BA4C80000102042400C6000102040810A85040025061D07599000102040848008C01020408102050A18004A0C2A0EB320102040810900018030408102040A04201';
wwv_flow_imp.g_varchar2_table(11) := '09408541D765020408102020013006081020408040850212800A83AECB04081020404002600C1020408000810A05240015065D9709102040808004C018204080000102150A48002A0CBA2E1320408000010980314080000102042A1490005418745D2640';
wwv_flow_imp.g_varchar2_table(12) := '8000010212006380000102040854282001A830E8BA4C80000102042400C6000102040810A85040025061D07599000102040848008C01020408102050A18004A0C2A0EB320102040810900018030408102040A0420109408541D765020408102020013006';
wwv_flow_imp.g_varchar2_table(13) := '081020408040850212800A83AECB04081020404002600C1020408000810A05240015065D9709102040808004C018204080000102150A48002A0CBA2E1320408000010980314080000102042A1490005418745D2640800001021200638000010204085428';
wwv_flow_imp.g_varchar2_table(14) := '2001A830E8BA4C80000102042400C6000102040810A85040025061D07599000102040848008C01020408102050A18004A0C2A0EB320102040810900018030408102040A0420109408541D765020408102020013006081020408040850212800A83AECB04';
wwv_flow_imp.g_varchar2_table(15) := '081020404002600C1020408000810A05240015065D9709102040808004C018204080000102150A48002A0CBA2E1320408000010980314080000102042A1490005418745D26408000010212006380000102040854282001A830E8BA4C80000102042400C6';
wwv_flow_imp.g_varchar2_table(16) := '000102040810A85040025061D07599000102040848008C01020408102050A18004A0C2A0EB320102040810900018030408102040A0420109408541D765020408102020013006081020408040850212800A83AECB04081020404002600C1020408000810A';
wwv_flow_imp.g_varchar2_table(17) := '05240015065D9709102040808004C018204080000102150A48002A0CBA2E1320408000010980314080000102042A1490005418745D26408000010212006380000102040854282001A830E8BA4C80000102042400C6000102040810A85040025061D07599';
wwv_flow_imp.g_varchar2_table(18) := '000102040848008C01020408102050A18004A0C2A0EB32010204081098474080C074096CAEACA48D95D5B4B91A3F57525ADF489B1B1B29E5D7E6E6E73F3FFFFF41CF6767D34C7EA5F839F3F9CFF8FFB9D934BBB898661616F3CF8534937F570810981E01';
wwv_flow_imp.g_varchar2_table(19) := '09C0F4C4524F6A13C83BF1F5BB77D3467E3DD8E9AFE49DFE6ACA7BF92793585F4F9BF915E5E1351FFCEBE7D5CDCCE46460E14152909381D9DDBBD35C7E45E2A01020D03F010940FF62A6C5B50AE41D7BECECD7EFC44EFF4EDAB877EFC977F63BB1CBDB8F';
wwv_flow_imp.g_varchar2_table(20) := '44633D8E2A7C51725230BB6B574E06F6A4B93DBB0749413E8CF0C5523F0910E8B08004A0C3C1D1340271D87EFDD6ADB4767379B0F3CFC7F2BB85F279521289C9DA67B969F914421C19983FB03FCDEDDBE7E840B7A2A53504FE858004E05F70F81F02DD10';
wwv_flow_imp.g_varchar2_table(21) := 'D8B87327EFF46F0E76FE9104F4A6E40465E3CEEDB4925F716A209280F90307D2EC9E3DBDE9828612A8454002504BA4F5B3F30271FE7EEDC68DB49EBFED6FAEE573F97D2F71F4229298FC9A995F4873F9A8C0FCC18383EB08FADE35ED27300D0212806988';
wwv_flow_imp.g_varchar2_table(22) := 'A23EF45A20CEABAF7EF6D960C7FFD5CBF07ADDB52F1B1F09CD5AEEE3DA67D70689C0C29123EE2AF852C72F0426232001988CBBAD12481BF7EF0F768AEBCBB7B2C6C3D7DF4F2BD0E6E7470596D3DCFE7C7A202702B34B4BD3DA59FD22D069010940A7C3A3';
wwv_flow_imp.g_varchar2_table(23) := '71D3281057EFAF5DBD9AD66FDFC9DD6B7FC7BF98EFDB3FB8776FDA9FCFBB1FCCAF7DF92AFD85F9F9B490CFC9CFCFCDA5857C7FFFC2ECDCE0F7F05DCBB700AE6EE4579E2FE0C1EF1B69756D2DDDCAEDBC91AF4558CEAF1BB7F379FD3CAF407B252702CBCB';
wwv_flow_imp.g_varchar2_table(24) := 'F9752BCDEDDD93E68F1E1DDC4DD05EFD6A2240A02420012809594EA02581B8D77EEDCAD5C179FEB676FCF379C77EE2F0E17432BF8EEEDB9F0EE49DFD52FEB727298BF9FD8BA9BCCEFD9C14DCCC49C1D55BCBE9C2B56BE9627EADE57FDB59C989404E2E22';
wwv_flow_imp.g_varchar2_table(25) := '198AEB03E69F3A9A667292A21020307A819957DFF841FB5F4146DF6E5B20D02B81B8106EF5F2953CE1CECE7698B3F95BFCF1C10EFF483A91AFAE3F9ABFE9CF4CE8BEFBCD7C0BE0D5BCF3BE98FB76E1DA67E9524E08367678C7C2CC5C3E5271ECA97C9DC0';
wwv_flow_imp.g_varchar2_table(26) := '815EC5576309F4514002D0C7A869736F04E23CFFEAA54B0FEEE1DF41AB8F1D3A9CCE9C3C914E1F399AE21B7B17CB4A3E1A70EEB3ABE9C30B17D3E5EBD776D4C4984B60E1F871D707EC48D1CA049A052400CD3E9612D8B6C06A1CEECF57BE6FF770FFBE7C';
wwv_flow_imp.g_varchar2_table(27) := 'FEFECCC9A7D3D7F237E27D4BBBB6DD8E49AC78EBFEBDF4413EE2F1E1854FD3AD7C0DC1F6CACCE022C1857C5A402140A07D010940FBA66AAC5C60337F135EF9F4D36D7FEB7FEAE0A1F41BA79F4FCFE66FFDD3503EC94703FEE9DC47E9CA8DEBDBEA4E1C0D';
wwv_flow_imp.g_varchar2_table(28) := '587CFAE93C9740378F7C6CAB535622D0010109400782A009D3231017B4ADE643E0DB39D77F22DF12F7CDE74FA793537AFEFB42BE56E01F3F3A972E0E8E8A3C59CC07D706E4532073F99A0785008176042400ED38AA85405ABD726530D1CD931EF23F996F';
wwv_flow_imp.g_varchar2_table(29) := '817BF5F40BE958CC9D5F41B99C9F6DF0F7E7CEA60BF956C8272B714AE0705A78EAA9275BCDBB091078A48004E0912CFE91C0F002717BDFCAF9F34F7CC87FEFAEDDE93B2FBD949ECB57F5D7583ECE770DFCF4BDF7D2ED7B779FA8FB835302A74EB95DF089';
wwv_flow_imp.g_varchar2_table(30) := 'D4BC99C0570524005F35F12F04861688F9FBEFFFF29783C7E40EBB52DCCAF74A3ED4FFAD679F497379429E9ACB7A9E80E81F3EF9657A3B9F1A78925B08671617D3D233CF78AE40CD8347DF772C2001D831A10A6A15D8B8BF92567EF9497E70CFF0F7F6C7';
wwv_flow_imp.g_varchar2_table(31) := '79FEEFBEF8523A9827EC517E2570234F30F4E3F7DF7BA2EB03E2A2C0C5679ECDB70A2EFEAA22BF112030B4800460682A6F24F02B818DBB77F337FFF329E56FB0C3949999D9F4FA8BBF965E79FAD4306FAFF63D6F7F7A3EBDF9FE3FA7CDFC58E1A14A3E82';
wwv_flow_imp.g_varchar2_table(32) := 'B2F4CCA914A7051402049E4C60F6C9DEEEDD0408ACDFBA9DEEE7C3D6C3EEFCE35CFFBF7BFD753BFF21864E244861156643959C80452C22260A01024F26200178322FEFAE5C20763471C15F1AF21BEAB3C78EA53FFCF6B7D353955CE1DFC6F008AB300BBB';
wwv_flow_imp.g_varchar2_table(33) := 'A14A8E45C444123094963711F8524002F025855F08340BC461FF98E06798DBFC66D24CFAF64B2FA7DF7BE5D73B3B756F736F27BB34A63B0EBB300CCB72D9DCD1E44BE5FABD83C0F4094800A62FA67A340281B8E06F70CE7F886FFE7195FFF7BEF9CD7CC8';
wwv_flow_imp.g_varchar2_table(34) := 'FFE911B4A4AE2AC3302CC3B458726C2246112B850081B2C0109FAA7225DE41609A05E256BFB8DA7F9873FEF178DEDF7FEDB5F47CBEDA5F6947202CC3346C8B255F1330B83323C74C2140A0594002D0EC6369E50231C9CFE03EFF216EF5DBB5B894FEED6F';
wwv_flow_imp.g_varchar2_table(35) := 'BE9E4EECF728DBB6874D98866D18974ADC963988598E9D4280C0E30524008FB7B184C0E0E2B2CD95F221E57872DFBFCF57AF1FC93F95D108846D188775A944CC06176B96DE6839818A05240015075FD79B05626EFFB8F0AF54E25BE91F7CEBD5FCC8DEF2';
wwv_flow_imp.g_varchar2_table(36) := 'B7D3525D96370B8471580F73242062173154081078B48004E0D12EFEB5728178AADFDA67D78A0A715EFAFBAFDAF917A15A7C432401613ECC350111C388A54280C0570524005F35F12F950BC439E478A46FE976BFB832FDDF7CEB5B0EFB4F60BCC4E980B0';
wwv_flow_imp.g_varchar2_table(37) := '2FDF1DB0F9E0F1CC435CC331816ED82481890A480026CA6FE35D14887BFD37D79BE7F78F7BD37FF7D77FC3057F130C605C18183128CD1310B17C307FC3041B6BD3043A282001E8605034697202AB57AE0E75DEFFF5FC185FB7FA4D2E4E5F6C396210B128';
wwv_flow_imp.g_varchar2_table(38) := '9507D7035C2DBDCD720255090C71636D551E3A5BB1C0C6FDFBF9BCFF67458198A2B60F93FCACE4DBE06EDCBD93EEAEACE6D74ABA935F77731FEFE4D7DD95FC333F812FCA9EFC64C2DDF942C63DF9DCFAEEFCDA931FB5BB7BF05A480777EF498B73DD7E64';
wwv_flow_imp.g_varchar2_table(39) := '71C4E2D2F56BE993CB971B6317B19DDBBF2F3F3DD0C59A8D501656232001A826D43A5A1258BD7429BF65B3F16DF1909A7F95A7A7ED6A899DFC27F9C2B78FAF5E4E97F2CF8D21662EBC79EB56BA996E3DB24BB3F92986C78F1C4ECF1D3D969ECD3F2339E8';
wwv_flow_imp.g_varchar2_table(40) := '628998FC8FE55BE9F6BDA6BB36F2F50039C64BCF3DD7C52E681381B10B781CF0D8C96DB08B02EB376FA6950B171A9B168FF48D27D575EDC13ED7F3B7FC8FF3B7DB4F2E5F499FDDBCD1D8879D2E3C72E0607E48CF53E9B97CE8FD503E3AD0A572252732FF';
wwv_flow_imp.g_varchar2_table(41) := 'FBCD378B8F125E3C7932CD1D3059539762A72D931190004CC6DD563B243098EDEFECB9E2857FDFCEE79AE371B55D29E7AE5E4D6F7DF8615ABE3399DBDCF6EFD99B5E3B73269D3E7AB42B24E9ED4FCFA7BF7BEFBDC6F6CCCCCDA7A5174EA7998E9FDA68EC';
wwv_flow_imp.g_varchar2_table(42) := '8485045A10700AA0054455F45B602D5FF857BAEAFF44FEC6DB959DFFC5E59BE9CD7FFE205D1DF1B7FD525423F1F8E13FFD637A3B1F1578FDD7BED6893B222246BFCC89D1C5866B3922D611F38513C74B5DB49CC0540BB80B60AAC3AB7325818D7C21DCDA';
wwv_flow_imp.g_varchar2_table(43) := '8DE6C3E671AFF9775F2C5F695EDAD64E97C7A1FE377EFEF3F4837C987BD23BFFAD7D89B6449BA26DD1C649978855697E808879C45E2150B380230035475FDFD35AFEB658BAF0EF95E74FA783F94AF949953BAB2BE9AD73E7D287E7F3FC04858B1427D5C6';
wwv_flow_imp.g_varchar2_table(44) := 'D8EEF92B97D3A779EADD33A79E4EAF9D3E9DF62C4CE682C18855C4EC9FCE7ED8C0B13988FDE233CF34BCC72202D32DE008C074C757EF1A04E2B6BFF5DBCDDF58E3AAFF6F3D3BB99DC4A5E5E5F43F7FFAD3F4C1F9F39DDEF97FC11C094AB435DA1C6D9F54';
wwv_flow_imp.g_varchar2_table(45) := '899845EC9A4AC43EC68042A0560147006A8DBC7E7F7ECF7FF36D7FDFC917FECDCD4EE63EF8F7F32D6B3F7EF71769636363FBD1CAA72FE6F2B4B9330B0B69263FB7202E801BFC9C9F1BFC8C8A63EAE3CDB5F5073FF3F9F1C1FFAFAEA6F53B3939DAE6B6EF';
wwv_flow_imp.g_varchar2_table(46) := 'E5DB11FFFCAD9FA5EFBEFCF5F4E2F1F19F6B8F9845ECFECF3FFC7D835D3E0A90AF1558CCF30828046A149000D418757D4EF1B8D8F57CDF78533999AF6E7FEEF0E1A6B78C64597C8BFEE9D9B3E9171F7DB4ADFA63073FB7374F78B36FEF60E79F66661AEB';
wwv_flow_imp.g_varchar2_table(47) := '99C9F7F6CF3CEA68FDE6E62009D8B8753B1F29B935480C1A2B7A6861242E3F7AE7ED743D5F2CF89D175E284ED9FBD0EA3BFEDF885DC4F0C2E034CFA3AB8B31B0797425F7FF51008F5EC7BF1298160109C0B444523F9E486075709578F3B7FF574FBFF044';
wwv_flow_imp.g_varchar2_table(48) := '75B6F1E695FC6DFCAF7FF14EE34EEB91DBC97314CC1F3C98EF6FDF9F66DBBA5E21270E737B7312915F0BE9F8E0A2B9F59BCB0F2E9A1C6282A12FDA1989CC8DFC44BE7FFDF56FA4C59C9C8CB3440C9B1280B8FE23C642CC0DA010A84DC03500B5455C7FD3';
wwv_flow_imp.g_varchar2_table(49) := '661CDECE3BB2A612B7FD1DDBB7AFE92DAD2FBB75FF5EFA5F3FFB596187F5F066F34E3ADF86B7EBCC0B69E1F8B1F676FE0F6F26FF7F2416B18DD8566C33E5EFF4C396D80947DFA28FE32C11C388655389B110634221509B8004A0B688EBEFE7B7FD357FFB';
wwv_flow_imp.g_varchar2_table(50) := 'FF66BE8A7C9C25BEF9FFC53FFCE3134DEA339BBF992F9D7E3E7F7B3DF1E5F9FC71B4394E31C43663DBD186614BCC1B107D8CBE8EB3946399AF0528DC0A3ACEF6DA168171094800C6256D3B9D11287DFB7FEAE0A174728C53C5C639FF38EC3FEC8C7E33F3';
wwv_flow_imp.g_varchar2_table(51) := '0B69E9D967D352BE856D920FB6896D471BA22DD1A6614AF431FA3ACEDB19239611D3A6521A134DEB5A46A0AF021280BE464EBBB725B091AF6CDF5C6B3EDCFB1BF99BED384B5CF0D77C9EFA57AD99DDBDFBC137EF7C657F57CA6C6ECBE068406EDB3025FA';
wwv_flow_imp.g_varchar2_table(52) := '1A7D1E6729C534C6448C0D85404D0212809AA2ADAF692D3FF4A7A9ECCB3BB3670F8DEFCAFFB8D56FD8ABFDE3BCFBE0DB7607E7B08F79F5A36D0FAE0D68127EB02CFA1C7D1F578998466C9B4A696C34AD6B19813E0A4800FA18356DDE9E40BE2D6D3D3F31';
wwv_flow_imp.g_varchar2_table(53) := 'AEA99C3939BE7BC263A29CB8CFBF5C66D2C2B16383F3EEA55BFACA758DF01DF9AE81B83620DA3ACC0582D1F7714E16548AED606C6C73DE8311AAAA9AC0C804240023A35571D70486F903FFB5FCA8DB719498DEF7AFF38374CA93FCE49DEAA953697E02F3';
wwv_flow_imp.g_varchar2_table(54) := '116CD721DA1A6D2E2501D1F730088B7194626C874810C7D14EDB20302E0109C0B8A46D67E2026B855BFF8EC561E2A5F1CCF91F73FBC76C79A5B2901392B93CA14FDF4AB439DA5E2A611016E32811DB887153298D91A6752D23D037010940DF22A6BDDB13';
wwv_flow_imp.g_varchar2_table(55) := 'C8B3DA6DDCBDDBB8EE997CF87A1C259E98170FF62995389FDEA76FFE0FF727DA3ECC35016131AEA70896623C182379AC28046A109000D410657D7CB0F36F98BD2E1E1F7BFAC8D1B148BDF9E1D9E26D7071B5FFE2143CAF3EFA107D692A714B60988CA344';
wwv_flow_imp.g_varchar2_table(56) := '8C1B1F159CC74829511C473B6D83C038042400E350B68D890BACDF69FEF67F3CCE5B8F619ADA8BCB37078FCD6D02897BEA07E7D00B73F837D5D19965716160BE1EA0344F403C4A386C465D22C611EBA6521A2B4DEB5A46A04F0212803E454B5BB72DB091';
wwv_flow_imp.g_varchar2_table(57) := '0FBB379593879BA78B6D5AF74996BDF9CF1F14DF3E98D9AF83B7FA151BFE9837C42D82D1A75219C6A654C730CB4BB12E8D9561B6E13D04FA202001E84394B4716702F9EAEE8D7BCD73D09F18C3CC7FE7F20438576FDE68EC4B4CAD1B13EB4C5B893E95A6';
wwv_flow_imp.g_varchar2_table(58) := '0D0E9B301A7529C57A3056DC0E38EA30A8BF030212800E044113462BB01E17FF355CD8359F0F0B1F7D8239EDB7DBDAB73EFCB0B06ABEDFFFA9F295F3854A3ABBF841DF9A1F205436DA79F722D611F3C796780C72E182D1C7AE6B01811E0948007A142C4D';
wwv_flow_imp.g_varchar2_table(59) := 'DD9E40E9A2AE13F99CF0CC88CFB7C755EEA5B9FEE7F2518849CEEDBF3DDDE1D78ABE451F9B4A188DFA8E808875C4BCA994C64CD3BA9611E88B8004A02F91D2CE6D0B6C16EEB73F59D8196C7BC35B56FC383F73BEB1CCCCE66FFFE3B90BA1B11D235E38E8';
wwv_flow_imp.g_varchar2_table(60) := '63EE6B53295A35AD3CE4B252CC4B6366C8CD781B814E0B347F123BDD748D23309CC046210138BA6FFF7015EDE05D9F5CBED2B8F6FCC183637DA46F636346B8301E251C7D6D2A25ABA675875D568A7969CC0CBB1DEF23D06501094097A3A36DAD086CAE36';
wwv_flow_imp.g_varchar2_table(61) := '3FFDEFC0AED1CEFE772727209F152EFE9B3B30FA24A415CC162A29F535ACC26C94A514F3D2981965DBD44D605C0212807149DBCE44040687721B2E005C5C584C4B4D1784B5D0EA4F3EBBD6584B7C2B9E1D7112D2D880312F8CBE469F9B4AC9AC69DD6196';
wwv_flow_imp.g_varchar2_table(62) := '45CC23F68F2D79CC380DF0581D0BA6444002302581D48D470B6CAC347FFB3F3886ABFF3FBE7AF9D18DFBFC5FE7F6EE6B5C3E8D0B4B7D2E99B561528A7D69ECB4D106751098A480046092FAB63D7281CDC293E6F68FF89EFB95F5F574A9700460B6870FFB';
wwv_flow_imp.g_varchar2_table(63) := 'D969E04A7D0EB3B01B6529C5BE347646D936751318878004601CCAB6313181D2C55C07479C00DCC8B7FF6D343C83204F4C9FE646DC8689E1376C78D0E7DCF7C795300BBB519652EC4B6367946D53378171083CFE13388EADDB0681510BAC6F346E61DF88';
wwv_flow_imp.g_varchar2_table(64) := 'CFBDDF2D9C8218EC08473C074123C0A416E63E97129F92DD4E9B5E8C7D61ECEC74FBD62730690109C0A42360FB2315D82C4CE9BA50B8186DA78DBB5BB89A7D666161A79BE8EDFAA5BE97EC76DAF152EC4B6367A7DBB73E81490B4800261D01DB1FAD4029';
wwv_flow_imp.g_varchar2_table(65) := '0168380CDD46C34AB7B395AE866FA30D5DADA3D4F792DD4EFBB5508A7D61ECEC74FBD62730690109C0A42360FB2315D86C3AFF9EB73C3FE2A7EEDDBD7FBFB17F3373CDB7C335AEDCF385A5BE97EC76DAFD52EC4B6367A7DBB73E81490B4800261D01DB1F';
wwv_flow_imp.g_varchar2_table(66) := 'AD40E15BDCC2DC683F02774A09C0884F418C167767B5178F0014EC76B6F5948AB12F8C9D9D6EDFFA04262D30DABF7E93EE9DED572F503A8FBB303B3752A3BB2B852300F3A3DDFE483BB7C3CA670A7D2FD9ED70F3A914FBD2D8D9E9F6AD4F60D202128049';
wwv_flow_imp.g_varchar2_table(67) := '47C0F6472B50F816573A0CBCD3C6DDB977AFB18AD2B7E0C6957BBEB0D4F792DD4EBB5F8C7D61ECEC74FBD62730690109C0A42360FBA31568980638363C3BE25BF0D6D6D69AFB57BA10AD79ED7E2F2DF4BD68B7C3DE17635F183B3BDCBCD5094C5C400230';
wwv_flow_imp.g_varchar2_table(68) := 'F1106800010204081018BF800460FCE6B6488000010204262E2001987808348000010204088C5F4002307E735B244080000102131790004C3C041A408000010204C62F200118BFB92D122040800081890B4800261E020D204080000102E31790008CDFDC';
wwv_flow_imp.g_varchar2_table(69) := '160910204080C0C4052400130F8106102040800081F10B4800C66F6E8B040810204060E2021280898740030810204080C0F8052400E337B745020408102030710109C0C443A001040810204060FC021280F19BDB22010204081098B8800460E221D00002';
wwv_flow_imp.g_varchar2_table(70) := '04081020307E0109C0F8CD6D9100010204084C5C400230F1106800010204081018BF800460FCE6B6488000010204262E2001987808348000010204088C5F4002307E735B244080000102131790004C3C041A408000010204C62F200118BFB92D12204080';
wwv_flow_imp.g_varchar2_table(71) := '0081890B4800261E020D204080000102E31790008CDFDC160910204080C0C4052400130F8106102040800081F10B4800C66F6E8B040810204060E2021280898740030810204080C0F8052400E337B745020408102030710109C0C443A001040810204060';
wwv_flow_imp.g_varchar2_table(72) := 'FC021280F19BDB22010204081098B8800460E221D0000204081020307E819957DFF8C1E6F8376B8B049E40607333ADDFBE9336EEDE4D9B6B6B69733DBFE2677EA58D8D27A8C85B09B42C303B9B66E6E71FBCE61EFC9CDDBD3BCDEDDD93D2CC4CCB1B531D';
wwv_flow_imp.g_varchar2_table(73) := '817605E6DBAD4E6D04DA11D8CC3BF68D5BB7D27ABCF2CE3F6DDAD1B723AB965605F238DD5C5919BCBEACF75AFE6D66769004CCEDDB9766F36B26270A0A81AE094800BA1691DADB93BFEDAF5DBB96563FCB7F4537D66BD7D0FFBE0AE4847590BCE60436CD';
wwv_flow_imp.g_varchar2_table(74) := 'CEA5852387D3FCE1C38E0AF4359E53DA6E09C09406B68FDD5ABB7123AD5DBDFAE0D07E1F3BA0CD041E259013D9D52B57D2DAF5EB69FEE8D1347FF0E0A3DEE5DF088C5D40023076721B7C5820CEE5AF9CFF346DDCBBFBF022FF4F606A04629CAF5EBC98D6';
wwv_flow_imp.g_varchar2_table(75) := '6FDC4C8BA79E1E5C3730359DD3915E0A3831D5CBB04D4FA337EEDD4BF73FFAC8CE7F7A42AA27058148741F8CF97B85775A4C60B4021280D1FAAABD41607D7939DDFFF81387FC1B8C2C9A4E81381A10633F3E030A814909480026255FF976E30FDFCAA717';
wwv_flow_imp.g_varchar2_table(76) := '5CDD5FF938A8BAFBF942C1F80C4802AA1E0513EDBC6B0026CA5FE7C6E3B0FFCA858BB9F3C34F4131976FA3FADA8993E9951327D2F1BD7BD3FEA5A5B47F61312DCDC961EB1C45DDE8F5FDF58DB4BCBA9296EFDF4F976EDF4E6FE773FC1F5CCC3BF5A1E7A7';
wwv_flow_imp.g_varchar2_table(77) := 'D81C7C16961616D2ECAE5DDDE8945654236022A06A42DD8D8E0E0E7DE673FEF17398B27FD7EEF4FD57BE915E3B7E22ED9A9B1B6615EF213051817BEBEBE9AD4B17D31B6FBF939687BCB03526135A7AFE7917064E3472F56D5C02505FCC27DAE3FB1F7D3C';
wwv_flow_imp.g_varchar2_table(78) := 'D4057FF37956B57FF38DAFA7DF7DF6F9B4E85BFE446366E3DB1358C94707FEE6938FD25FBEF38BB49667AF2C95D99CEC2E3DFF5CE96D9613684DC02980D62855541288FBFC87B9D52FBEF5FFF177BF9B9EDBBFBF54A5E5043A2B1089EBF74FBF905E3C72';
wwv_flow_imp.g_varchar2_table(79) := '34FDD98F7F5C3C1A109F8DF88C9827A0B3219DBA8639813A7521ED68876286BF3CC94FA99C387438FDC9F7BE67E75F82B2BC370291C8C6988EB15D2A83CF48FEAC2804C62120011887B26D0CA6F72D9DF78F6FFEFFE9B77E2B1D5C5C244660AA04624CC7';
wwv_flow_imp.g_varchar2_table(80) := 'D88E31DE54E2331253612B04C6212001188772E5DB8807FB0CE6F66F708873FE71D8DFCEBF01C9A25E0BC4D88E311E63BDA9C467253E330A81510B4800462DACFEC153FD4A0FF6890BFE9CF33758A65D20C6788CF5C6929F1D104FC254088C5A4002306A';
wwv_flow_imp.g_varchar2_table(81) := '61F50F9E8AD6C4108745E36A7F85400D0231D64BA702E249820A81510B4800462D5C7BFDF982A6F5DB771A15E23E7FB7FA35125938450283BB03F2986F2A83CF8C8B019B882C6B414002D002A22A1E2FF0E00FD9E3CF67C60C7F31C98F42A0268118F331';
wwv_flow_imp.g_varchar2_table(82) := 'F61F5BF234C1A5C4F9B1EB5A40604881861138640DDE46A04160E36EF3237E637A5F33FC35005A34950231E663EC3795D267A7695DCB080C2320011846C97BB62D50BAF52FE6F65708D428501AFBA5CF4E8D66FADCAE8004A05D4FB53D24B0599802351E';
wwv_flow_imp.g_varchar2_table(83) := 'ECA310A851A034F64B9F9D1ACDF4B95D010940BB9E6A7B48A0F42D269EEAA710A851A034F64B9F9D1ACDF4B95D010940BB9E6A7B48A0F4472C1EE9AB10A851A034F64B9F9D1ACDF4B95D010940BB9E6A7B58A030A3D99227FD3D2CE6FF2B11288EFDC267';
wwv_flow_imp.g_varchar2_table(84) := 'A71226DD1CA180046084B8AA2640800001025D159000743532DA458000010204462820011821AEAA091020408040570524005D8D8C76112040800081110A48004688AB6A0204081020D0550109405723A35D0408102040608402128011E2AA9A00010204';
wwv_flow_imp.g_varchar2_table(85) := '0874554002D0D5C86817010204081018A180046084B8AA2640800001025D159000743532DA458000010204462820011821AEAA091020408040570524005D8D8C76112040800081110A48004688AB6A0204081020D0550109405723A35D04081020406084';
wwv_flow_imp.g_varchar2_table(86) := '02128011E2AA9A000102040874554002D0D5C86817010204081018A180046084B8AA2640800001025D159000743532DA458000010204462820011821AEAA091020408040570524005D8D8C76112040800081110A48004688AB6A0204081020D055010940';
wwv_flow_imp.g_varchar2_table(87) := '5723A35D0408102040608402128011E2AA9A000102040874554002D0D5C86817010204081018A180046084B8AA2640800001025D159000743532DA458000010204462820011821AEAA091020408040570524005D8D8C76112040800081110A48004688AB';
wwv_flow_imp.g_varchar2_table(88) := '6A0204081020D0550109405723A35D0408102040608402128011E2AA9A0001020408745560BEAB0DD32E0204DA1358DBD8481FDEB89EDEB97C395DBAB99C6EDEB99396EFDD1B6C60FFAE5DE9C09E3DE9F881FDE91BC78EA533070FA5F959DF0DDAD35713';
wwv_flow_imp.g_varchar2_table(89) := '816E0A4800BA1917AD22D08AC0F2CA4A7AE3EC87E96767CFA5FB6BAB8FACF3FEADD574E5D672FAE0D2C5F47FDF7F3F2DCD2FA4DF7CE174FAFE0B67D2FEC5C547AEE31F0910E8BF8004A0FF31D403025F1158DBD84C7F75EE6CFAE17BEFA695B5B5AF2C6F';
wwv_flow_imp.g_varchar2_table(90) := 'FA8748147E94138137CF9E4DDF7BE9E5F47BA75FC84704669A56B18C00811E0A48007A18344D26D024B0BCB29AFEFB9B7F973EBA7AA5E96DC5659138FCC5DB3F4FEF5FBA94FEC3EBDFCE4703168AEB78030102FD1170A2AF3FB1D2520245810BF9DCFE9F';
wwv_flow_imp.g_varchar2_table(91) := 'FECD0F77BCF3DFBAA14824A2CEA85B2140607A042400D3134B3DA95C20BEF9FFB71FFD28DDB8DBFE8E3AEA8CBA631B0A0102D3212001988E38EA45E50271CE3F0EFB8F62E7FF056DD41DDB886D290408F45F4002D0FF18EA0181C1057F3B3DE73F0C636C';
wwv_flow_imp.g_varchar2_table(92) := '232E2E540810E8BF808B00FB1F433DA85C206EF58BABFD872907F7ED4F2F9D3A954E1E3A94F67E7E51DFED7C58FFC2F5EBE9BDF3E7D38D7C3B60A9C4B67EFB9967DC225882B29C40C70524001D0F90E6112809C47DFEA55BFD66F3C43EDFC9B7F4BD74E2';
wwv_flow_imp.g_varchar2_table(93) := '789AC9FF6D2D0777CDA583274FA6974F9E48EF5DBC947E9A77F01B79E2A0C795D8566CF38F5EFEFAE3DEE2DF0910E8818053003D08922612789C40CCF01793FC3495D8F9FFFE6BAFA5974F9CF8CACE7FEB7A9118C47BE2BDB14E53896DC6B6150204FA2B';
wwv_flow_imp.g_varchar2_table(94) := 'D0FC29EF6FBFB49C40150231BDEFE366F8FB0220BEF99FD87FE08BFF2DFE8CF7C63A4D25B619DB560810E8AF8004A0BFB1D3720283B9FD9B1806E7FCF361FF272D71AA20D66D2AF15C01850081FE0A4800FA1B3B2D273078B04F13435CF0F7F039FFA6F7';
wwv_flow_imp.g_varchar2_table(95) := '7FB12CD689759B4A3C54482140A0BF021280FEC64ECB090C9EEAD7C41057FB6FB794D68D270A2A0408F4574002D0DFD86939812F1FE9FB388A2F6EF57BDCF2A67F2FADFBC5E3849BEAB08C0081EE0A4800BA1B1B2D235014285D00383F3B57ACE3716F28';
wwv_flow_imp.g_varchar2_table(96) := 'AD5BDAF6E3EAF5EF040874434002D08D386805010204081018AB800460ACDC36468000010204BA212001E8461CB48200010204088C55400230566E1B234080000102DD10900074230E5A418000010204C62A2001182BB78D1120408000816E084800BA11';
wwv_flow_imp.g_varchar2_table(97) := '07AD204080000102631590008C95DBC608B42BB034DFFC44EFB58DF56D6FB0B46E69DBDBDEB0150910188B8004602CCC3642603402FB77ED6EACF8F6CA6AE3F2A685A5754BDB6EAADB320204262F2001987C0CB480C0B6050EECD9D3B8EE85EBDB7F646F';
wwv_flow_imp.g_varchar2_table(98) := '69DDD2B61B1B66210102131790004C3C041A4060FB02C70F343FB2F7FDF3E7B75D7969DDD2B6B7BD612B122030160109C058986D84C06804BE71EC5863C5D76F2DA7F72E5D6C7CCFA316C63AB16E53296DBB695DCB081098BC800460F231D00202DB1638';
wwv_flow_imp.g_varchar2_table(99) := '73F0505A9A5F685CFF27EFBE9B2E2DDF6C7CCFD685F1DE58A7A9C43663DB0A0102FD159000F437765A4E20CDCFCEA6DF7CE174A3C4C6C646FAF3B7DE1AEA48407CF38FF7C63A4D25B619DB560810E8AF40F33D44FDED979613A846E0FB2F9C496F9E3D9B';
wwv_flow_imp.g_varchar2_table(100) := '56D6D61EDBE7D8A1FFBF77DE49EF7EF2CBF4E2A953E9E4A14369EFE283230771B57F5CF017E7FC4B87FD63038BF9D6C3D8A6428040BF052400FD8E9FD61348FB1717D3F75E7A39FDC5DB3F2F6AC40EFE27EFFEA2F8BEA637C4B6629B0A0102FD16700CAF';
wwv_flow_imp.g_varchar2_table(101) := 'DFF1D37A020381DF3BFD427AEEE8D1916BC436625B0A0102FD179000F43F867A40209F8F9F497FFCFA77D2C1DDCDF302EC842AEA8E6DC4B6140204FA2F2001E87F0CF580C040607F3EA7FF1F7FE777469204C4CE3FEA8E6D2804084C878004603AE2A817';
wwv_flow_imp.g_varchar2_table(102) := '04060227F3CC807FF2BBDF6BF574401CF68F3AA36E850081E9117011E0F4C4524F080C04E25BFA7FFEEEEFA4BF3A7736FDF0BD771BEF0E68228BABFDE382BF38E7EFB07F93946504FA292001E867DCB49A40A340ECB0FFE0CC99F4DBCF3C93DE38FB61FA';
wwv_flow_imp.g_varchar2_table(103) := 'D9D973E9FEDA700F068A497EE23EFFB8D5CFD5FE8DCC1612E8B58004A0D7E1D37802CD02B103FFA397BF9EFEF0C597D28737AEA7772E5F4E976E2EA79B77EEA4E57B77072BC753FDE2C13E31B77F4CEF1B33FC99E4A7D9D55202D3202001988628EA0381';
wwv_flow_imp.g_varchar2_table(104) := '8240ECD05F3A7C64F02ABCD56202042A117011602581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109';
wwv_flow_imp.g_varchar2_table(105) := '402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF04';
wwv_flow_imp.g_varchar2_table(106) := '08102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0';
wwv_flow_imp.g_varchar2_table(107) := '554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EF0408102040A0120109402581';
wwv_flow_imp.g_varchar2_table(108) := 'D64D0204081020B0554002B055C3EF0408102040A0120109402581D64D0204081020B0554002B055C3EFED0BCC360FB1FBEB1BED6F538D047A20501CFB85CF4E0FBAA8891D1768FEEBDCF1C66B5EF70566E6E71B1BB9BCBAD2B8DC4202D32A501AFBA5CF';
wwv_flow_imp.g_varchar2_table(109) := 'CEB4BAE8D7F8042400E3B3AE724BA53F62CBF7EF57E9A2D3044A63BFF4D9214860A70212809D0A5ABF516066AEF908C0A5DBB71BD7B790C0B40A94C67EE9B333AD2EFA353E0109C0F8ACABDC52E95BCCDB172F56E9A2D3044A63BFF4D9214860A7021280';
wwv_flow_imp.g_varchar2_table(110) := '9D0A5ABF516076F7EEC6E51F5CBC90EEADAF37BEC74202D32610633EC67E53297D769AD6B58CC0300212806194BC67DB02737BF7A434F3F861B6BEB191DEBAE428C0B681ADD84B8118F331F61F5BF26766F0D979EC1B2C20B07381C7FF65DE79DD6A2090';
wwv_flow_imp.g_varchar2_table(111) := '77FE33C53F646FBCFD4E5A713BA0D15289408CF518F34DE541E23CD3F416CB08EC584002B06342159404E6F6ED6B7CCBF2BDBBE96F3EF9A8F13D161298168118EB31E69B4AE933D3B4AE6504861590000C2BE57DDB16988D046076AE71FDBF7CE717E9E3';
wwv_flow_imp.g_varchar2_table(112) := 'E5E5C6F75848A0EF0231C663AC3796FC59197C661ADF6421819D0B4800766EA88682C04C9ED16CE1C8E1C677ADADAFA53FFBF18FD38D151303354259D85B8118DB31C663AC3795F8ACC4674621306A01A36CD4C2EA1F08CC1FCE7FD44AB302E6C3A2FFF5';
wwv_flow_imp.g_varchar2_table(113) := '273F910418335327103BFF18DBA543FFF11989CF8A42601C0212807128DBC6E062C0F9A3478B1217AF5F4B7FFAC31F3A1D5094F286BE08C461FF18D331B64B65F019C917CE2A04C62120011887B26D0C04E60F1E4CB3BB9AE7058837C6B7A4FFF2B77F9B';
wwv_flow_imp.g_varchar2_table(114) := 'DE3877D6DD01C64E6F050657FBE7311C63B9F4CD3F3A199F8DF88C2804C62530F3EA1B3FD81CD7C66C87C0E6DA5ABAFFD147297E0E53F6E73F8ADF7FE51BE9B5E327D2AEB9E60B0987A9CF7B088C5A2026F989FBFCE356BF6176FCD19E38F4BFF4FCF3C5';
wwv_flow_imp.g_varchar2_table(115) := 'D364A36EBBFAEB129000D415EF4EF476E3DEBD74FFE34F52DA6C9808E5A196CEE58BA2BE76E2647AE5C489747CEFDEB47F6929ED5F584C4B730E623D44E57FC728108FF48DA7FAC5837D626EFF98DE3766F86B9CE4E7E1F6E5497F969E7B361F01D8F5F0';
wwv_flow_imp.g_varchar2_table(116) := '12FF4F60A402128091F2AAFC7102EBF9BCE8CAA73115AA03508F33F2EF3508CCA4C5A74FA6B9FDFB6BE8AC3E764CC0D7A78E05A496E6C41FBCF8C3D7344D702D16FA59A940FEE66FE75F69EC3BD2EDE667B576A4919A319D0291042C2D2CA495F3E787BE';
wwv_flow_imp.g_varchar2_table(117) := '26603A25F4AA368138E7BF78EA94C3FEB505BE63FD7504A06301A9AD3971DE332E7E1AE6EE80DA6CF4773A0562AC3F18F3CEF94F6784FBD32B4700FA13ABA96DE9832BA09F4B6B376EA4B5AB571D0D98DA48D7DDB1C1243F792E0CB7FAD53D0EBAD47B09';
wwv_flow_imp.g_varchar2_table(118) := '4097A251795BE20FE3FC810369EDDAB5B4FA599E346563BD7211DD9F0A813CB77F4CEF3B98E1CF243F5311D269E98404605A22392DFDC87F20E78F1C4973870EA58D5BB7D27ABC6EDF79A25B06A785423F7A2C902FF08B47FAC653FDE2C13EE6F6EF712C';
wwv_flow_imp.g_varchar2_table(119) := 'A7B8E91280290E6E9FBB167F30E7F2D18078A5CDCD4112B071F7EEE0F4C0667E984A4C2434984C6863F8B904FAECA1ED1D15C8E3340EED0F5E730F7ECEEEDE3DD8F927DFF63B1A34CDFA424002F085849FDD15C87F48E7F6ED1DBCBADB482D23408040BF';
wwv_flow_imp.g_varchar2_table(120) := '04DC05D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400';
wwv_flow_imp.g_varchar2_table(121) := 'AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D6';
wwv_flow_imp.g_varchar2_table(122) := '12204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A08102040';
wwv_flow_imp.g_varchar2_table(123) := '8040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D01020408106845';
wwv_flow_imp.g_varchar2_table(124) := '4002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF';
wwv_flow_imp.g_varchar2_table(125) := '78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA8400';
wwv_flow_imp.g_varchar2_table(126) := '01020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D61220408000';
wwv_flow_imp.g_varchar2_table(127) := '8156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF0424';
wwv_flow_imp.g_varchar2_table(128) := '00FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA3';
wwv_flow_imp.g_varchar2_table(129) := '4A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D0102';
wwv_flow_imp.g_varchar2_table(130) := '04081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F4';
wwv_flow_imp.g_varchar2_table(131) := '4B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400';
wwv_flow_imp.g_varchar2_table(132) := 'AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D6';
wwv_flow_imp.g_varchar2_table(133) := '12204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A08102040';
wwv_flow_imp.g_varchar2_table(134) := '8040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D01020408106845';
wwv_flow_imp.g_varchar2_table(135) := '4002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF';
wwv_flow_imp.g_varchar2_table(136) := '78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA840001020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D612204080008156042400AD30AA8400';
wwv_flow_imp.g_varchar2_table(137) := '01020408F44B4002D0AF78692D010204081068454002D00AA34A081020408040BF042400FD8A97D61220408000815604FE3FB0DE18188E2B61040000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16884331735387086758)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(16884335042677086765)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:3yhrn6vMomFS9lJSiUELavVJBvfPg1Nm_2g2zEGMqLs'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/security/authorizations/contribution_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(16884335288100086765)
,p_name=>'Contribution Rights'
,p_static_id=>'contribution-rights'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'name', 'Administrator,Contributor',
  'type', 'A')).to_clob
,p_error_message=>'Insufficient privileges, user is not a Contributor'
,p_version_scn=>'SH256:ciFz4rcxddalYIUr3Jinzh7tWbPXCTrEEDvj0GvJb6Y'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/security/authorizations/reader_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(16884335119014086765)
,p_name=>'Reader Rights'
,p_static_id=>'reader-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', wwv_flow_string.join(wwv_flow_t_varchar2(
    'if nvl(apex_app_setting.get_value(',
    '    p_name => ''ACCESS_CONTROL_SCOPE''),''x'') = ''ALL_USERS'' then',
    '    -- allow user not in the ACL to access the application',
    '    return true;',
    'else',
    '    -- require user to have at least one role',
    '    return apex_acl.has_user_any_roles (',
    '        p_application_id => :APP_ID, ',
    '        p_user_name      => :APP_USER);',
    'end if;')))).to_clob
,p_error_message=>'You are not authorized to view this application, either because you have not been granted access, or your account has been locked. Please contact the application administrator.'
,p_version_scn=>'SH256:rraFlo6EMInHtSUuxfoZXPob0ulO3Y_yKNkQ5x_t8NI'
,p_caching=>'BY_USER_BY_SESSION'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/security/app_access_control/administrator
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(16884334471538086763)
,p_static_id=>'ADMINISTRATOR'
,p_name=>'Administrator'
,p_description=>'Role assigned to application administrators.'
,p_version_scn=>'SH256:dheqzA6FvJpxO1XvRjEkdmp8Sopp4a5_9FwX9SJ6d2A'
);
end;
/
prompt --application/shared_components/security/app_access_control/contributor
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(16884334729979086764)
,p_static_id=>'CONTRIBUTOR'
,p_name=>'Contributor'
,p_description=>'Role assigned to application contributors.'
,p_version_scn=>'SH256:E1I9yvnWl7TTVCZZdLycGZM5J4upKtPrWG-og_uLylc'
);
end;
/
prompt --application/shared_components/security/app_access_control/reader
begin
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(16884334864069086764)
,p_static_id=>'READER'
,p_name=>'Reader'
,p_description=>'Role assigned to application readers.'
,p_version_scn=>'SH256:vmP-ozbK0YK2PWJBw-FIve6SxhPxsqFi7yI6JPE-efc'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(16884336316029086769)
,p_name=>'ACCESS_CONTROL_SCOPE'
,p_value=>'ACL_ONLY'
,p_is_required=>'N'
,p_valid_values=>'ACL_ONLY, ALL_USERS'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_comments=>'The default access level given to authenticated users who are not in the access control list'
,p_version_scn=>'SH256:wtFSXAJO6ZfBIDZaLT-NWeHYfr8jXR6d7K_DuhjTxbQ'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(16884336071328086768)
,p_name=>'FEEDBACK_ATTACHMENTS_YN'
,p_value=>'Y'
,p_is_required=>'N'
,p_valid_values=>'Y, N'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_version_scn=>'SH256:zBoHxELbCF64JiYwSzQdItfu58AlSVUWmbfwVhVGpyo'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/access_roles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884540956215087507)
,p_lov_name=>'ACCESS_ROLES'
,p_static_id=>'access-roles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select role_name d, role_id r',
'from APEX_APPL_ACL_ROLES where application_id = :APP_ID ',
'order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:hw1yHwou0QVtzlsCnrLSXndSn95AkdZHJv9ZCO7rHeg'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884345960141086820)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(16884345960141086820)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884346655001086822)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884346219331086821)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/desktop_theme_styles
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884366947806087242)
,p_lov_name=>'DESKTOP THEME STYLES'
,p_static_id=>'desktop-theme-styles'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.name d,',
'       s.theme_style_id r',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = :app_id',
'   and t.application_id = s.application_id',
'   and t.theme_number   = s.theme_number',
'   and t.is_current     = ''Yes''',
' order by 1'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:BV99rFiD2E3hUCMQwqdJUP9mSBtytAbj6XTz8AGFmsA'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/user_interface/lovs/email_username_format
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884548173878087514)
,p_lov_name=>'EMAIL_USERNAME_FORMAT'
,p_static_id=>'email-username-format'
,p_lov_query=>'.'||wwv_flow_imp.id(16884548173878087514)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:og77UyB456nZ1KlCr4DAkFaNaKZm9jBHGC16mBmSJsk'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884548482898087515)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Email Addresses'
,p_lov_return_value=>'EMAIL'
,p_static_id=>'email'
);
end;
/
prompt --application/shared_components/user_interface/lovs/feedback_rating
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884563900892087534)
,p_lov_name=>'FEEDBACK_RATING'
,p_static_id=>'feedback-rating'
,p_lov_query=>'.'||wwv_flow_imp.id(16884563900892087534)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:QHID2_AL91pivdhRvWMf8rTxRdNvsqexHwq5MFyhCN4'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884565045779087536)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>'Negative'
,p_lov_return_value=>'1'
,p_static_id=>'1'
,p_lov_template=>'<span title="#DISPLAY_VALUE#" aria-label="#DISPLAY_VALUE#"><span class="fa fa-frown-o fa-2x feedback-negative" aria-hidden="true" ></span></span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884564666145087536)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Neutral'
,p_lov_return_value=>'2'
,p_static_id=>'2'
,p_lov_template=>'<span title="#DISPLAY_VALUE#" aria-label="#DISPLAY_VALUE#"><span class="fa fa-emoji-neutral fa-2x feedback-neutral" aria-hidden="true" ></span></span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884564296750087535)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Positive'
,p_lov_return_value=>'3'
,p_static_id=>'3'
,p_lov_template=>'<span title="#DISPLAY_VALUE#" aria-label="#DISPLAY_VALUE#"><span class="fa fa-smile-o fa-2x feedback-positive" aria-hidden="true" ></span></span>'
);
end;
/
prompt --application/shared_components/user_interface/lovs/feedback_status
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884575767976087547)
,p_lov_name=>'FEEDBACK_STATUS'
,p_static_id=>'feedback-status'
,p_lov_query=>'.'||wwv_flow_imp.id(16884575767976087547)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:PpuBEbIoOUhSzFsElNFuOJRnL162R3kqFnYCQDsmzNw'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884576050442087548)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'No Action'
,p_lov_return_value=>'0'
,p_static_id=>'0'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884576415633087548)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Acknowledged'
,p_lov_return_value=>'1'
,p_static_id=>'1'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884576871783087549)
,p_lov_disp_sequence=>3
,p_lov_disp_value=>'Open'
,p_lov_return_value=>'3'
,p_static_id=>'3'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884577299051087549)
,p_lov_disp_sequence=>4
,p_lov_disp_value=>'Closed'
,p_lov_return_value=>'4'
,p_static_id=>'4'
);
end;
/
prompt --application/shared_components/user_interface/lovs/timeframe_4_weeks
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884384776683087274)
,p_lov_name=>'TIMEFRAME (4 WEEKS)'
,p_static_id=>'timeframe-4-weeks'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select disp,',
'       val as seconds',
'  from table( apex_util.get_timeframe_lov_data )',
' order by insert_order'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'SECONDS'
,p_display_column_name=>'DISP'
,p_version_scn=>'SH256:MHjq8a1C6UKgUTdUiXoLyw_rytnwJPhwCeLln9D4WW8'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/user_interface/lovs/user_theme_preference
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884367656958087244)
,p_lov_name=>'USER_THEME_PREFERENCE'
,p_static_id=>'user-theme-preference'
,p_lov_query=>'.'||wwv_flow_imp.id(16884367656958087244)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:svCOQpyt_FwMXtjCj17rqgC9rZFoEhbVqAwu8f6IkL8'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884367910473087245)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Allow all End Users to choose Theme Style'
,p_lov_return_value=>'Yes'
,p_static_id=>'yes'
);
end;
/
prompt --application/shared_components/user_interface/lovs/view_as_report_chart
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16884493191978087446)
,p_lov_name=>'VIEW_AS_REPORT_CHART'
,p_static_id=>'view-as-report-chart'
,p_lov_query=>'.'||wwv_flow_imp.id(16884493191978087446)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:-NiiYPWYjIc3Pc-aCWde6UlxvjCf8ukbfArqZU7onD4'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884493818171087448)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'Add Chart Page'
,p_lov_return_value=>'CHART'
,p_static_id=>'chart'
,p_lov_template=>'<span class="fa fa-pie-chart" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16884493445928087447)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Add Report Page'
,p_lov_return_value=>'REPORT'
,p_static_id=>'report'
,p_lov_template=>'<span class="fa fa-table" aria-hidden="true"></span><span class="u-VisuallyHidden">#DISPLAY_VALUE#</span>'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(16884336742569086770)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(16884619149326087619)
,p_group_name=>'User Settings'
,p_static_id=>'user-settings'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(16884327824600086742)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154712Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16884602625366087594)
,p_short_name=>'Administration'
,p_static_id=>'administration'
,p_link=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10000
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16884328141213086742)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16886653954252127482)
,p_short_name=>unistr('\0627\0644\062A\0642\0627\0631\064A\0631')
,p_static_id=>unistr('\0627\0644\062A\0642\0627\0631\064A\0631')
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261124154712Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154712Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(16884329080504086744)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:RRpkFWomFRPQkkM81H_a31TNkSuq29xNgPxr4A2Y_Gg'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124164005Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884327143739086739)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884332681191086759)
,p_build_option_name=>'Feature: About Page'
,p_static_id=>'feature-about-page'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:XJT0LyDPwECBH8IlgFn2KNvjd0rsRDXoOWkE0Llo7dI'
,p_feature_identifier=>'APPLICATION_ABOUT_PAGE'
,p_build_option_comment=>'About this application page.'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884331954436086759)
,p_build_option_name=>'Feature: Access Control'
,p_static_id=>'feature-access-control'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:oflPhSoxb6RLGIrI0NPG8HuaDVyLNnJobFXxm8ThcXA'
,p_feature_identifier=>'APPLICATION_ACCESS_CONTROL'
,p_build_option_comment=>'Incorporate role based user authentication within your application and manage username mappings to application roles.'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884332007919086759)
,p_build_option_name=>'Feature: Activity Reporting'
,p_static_id=>'feature-activity-reporting'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:lzgblhVTHdsLZ2SVZQtKCpccbHJ-NIdtYcemlW_ATts'
,p_feature_identifier=>'APPLICATION_ACTIVITY_REPORTING'
,p_build_option_comment=>'Include numerous reports and charts on end user activity.'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884332388758086759)
,p_build_option_name=>'Feature: Configuration Options'
,p_static_id=>'feature-configuration-options'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:9DZMtxxhBz9UCnZNQtIbo0Dy2HGKowerd3vWs4_gEhU'
,p_feature_identifier=>'APPLICATION_CONFIGURATION'
,p_build_option_comment=>'Allow application administrators to enable or disable specific functionality, associated with an Oracle APEX build option, from within the application.'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884332176201086759)
,p_build_option_name=>'Feature: Feedback'
,p_static_id=>'feature-feedback'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:4w9c61-62VcsI0g96MpTWgQTDraGR_8MLzAozytdVqo'
,p_feature_identifier=>'APPLICATION_FEEDBACK'
,p_build_option_comment=>'Provide a mechanism for end users to post general comments back to the application administrators and developers.'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884619352564087620)
,p_build_option_name=>'Feature: Push Notifications'
,p_static_id=>'feature-push-notifications'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:3WlknQG5FntlPjuOlArqfjFp2TNiokODRfRu8mMBFuw'
,p_feature_identifier=>'APPLICATION_PUSH_NOTIFICATIONS'
,p_build_option_comment=>'Allow users to subscribe to push notifications on their devices.'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884332731494086759)
,p_build_option_name=>'Feature: Theme Style Selection'
,p_static_id=>'feature-theme-style-selection'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:QRbJopHL0jPGfJBmzVDfxlGvtK3A5q4-lkLWnG9Vv6I'
,p_feature_identifier=>'APPLICATION_THEME_STYLE_SELECTION'
,p_build_option_comment=>'Allow administrators to select a default color scheme (theme style) for the application. Administrators can also choose to allow end users to choose their own theme style. '
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16884619678079087620)
,p_build_option_name=>'Feature: User Settings'
,p_static_id=>'feature-user-settings'
,p_build_option_status=>'INCLUDE'
,p_version_scn=>'SH256:JnASmz458-j5t7kNO3o77354WxlsY67o7JM4yPsoWsg'
,p_feature_identifier=>'APPLICATION_USER_SETTINGS'
,p_build_option_comment=>'The user settings page is a drawer that links to all user settings pages.'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(16884327446212086740)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261124154024Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154024Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'MAQAD - Event Seat Management'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884345334485086818)
,p_plug_name=>'MAQAD - Event Seat Management'
,p_static_id=>'maqad-event-seat-management'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>unistr('\0627\0644\062A\0642\0627\0631\064A\0631')
,p_alias=>unistr('\0627\0644\062A\0642\0627\0631\064A\0631')
,p_step_title=>unistr('\0627\0644\062A\0642\0627\0631\064A\0631')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261124154711Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124165028Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16886653219623127445)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16884327824600086742)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261124154712Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154712Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10405776135248961532)
,p_plug_name=>unistr('\0627\0631\0634\0627\062F\0627\062A \0627\0644\062D\0636\0648\0631')
,p_static_id=>unistr('\0627\0631\0634\0627\062F\0627\062A-\0627\0644\062D\0636\0648\0631')
,p_title=>unistr('\0627\0631\0634\0627\062F\0627\062A \0627\0644\062D\0636\0648\0631')
,p_parent_plug_id=>wwv_flow_imp.id(16886653219623127445)
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div dir="rtl">',
unistr('  <h3>\0625\0631\0634\0627\062F\0627\062A \0627\0644\062D\0636\0648\0631</h3>'),
'  <ul>',
unistr('    <li>\0627\0644\062A\0623\0643\062F \0645\0646 \0631\0642\0645 \0627\0644\0645\0642\0639\062F.</li>'),
unistr('    <li>\0627\0644\062D\0636\0648\0631 \0642\0628\0644 \0628\062F\0621 \0627\0644\0641\0639\0627\0644\064A\0629.</li>'),
unistr('    <li>\0627\0644\0627\062D\062A\0641\0627\0638 \0628\062A\0630\0643\0631\0629 \0627\0644\062D\062C\0632.</li>'),
'  </ul>',
'</div>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124161302Z')
,p_updated_on=>wwv_flow_imp.dz('20261124165028Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(10405773580959961506)
,p_name=>unistr('\062A\0642\0631\064A\0631 \062D\062C\0648\0632\0627\062A \0627\0644\0645\0642\0639\062F')
,p_static_id=>unistr('\062A\0642\0631\064A\0631-\062D\062C\0648\0632\0627\062A-\0627\0644\0645\0642\0639\062F')
,p_title=>unistr('\062A\0642\0631\064A\0631 \062D\062C\0648\0632\0627\062A \0627\0644\0645\0642\0639\062F')
,p_parent_plug_id=>wwv_flow_imp.id(16886653219623127445)
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>'SELECT * FROM MAQAD_BOOKINGS'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'Y'
,p_prn_format=>'PDF'
,p_prn_output_link_text=>'Print'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width_units=>'PERCENTAGE'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>unistr('\062A\0642\0631\064A\0631 \062D\062C\0648\0632\0627\062A \0627\0644\0645\0642\0639\062F')
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_on=>wwv_flow_imp.dz('20261124160158Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775676534961527)
,p_query_column_id=>9
,p_column_alias=>'ATTENDEE_NAME'
,p_column_display_sequence=>90
,p_column_heading=>'Attendee Name'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775711209961528)
,p_query_column_id=>10
,p_column_alias=>'BOOKING_DATE'
,p_column_display_sequence=>100
,p_column_heading=>'Booking Date'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775869773961529)
,p_query_column_id=>11
,p_column_alias=>'BOOKING_STATUS'
,p_column_display_sequence=>110
,p_column_heading=>'Booking Status'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775351512961524)
,p_query_column_id=>6
,p_column_alias=>'EVENT_DATE'
,p_column_display_sequence=>60
,p_column_heading=>'Event Date'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775009876961521)
,p_query_column_id=>3
,p_column_alias=>'EVENT_ID'
,p_column_display_sequence=>30
,p_column_heading=>'Event Id'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775198372961522)
,p_query_column_id=>4
,p_column_alias=>'EVENT_TITLE'
,p_column_display_sequence=>40
,p_column_heading=>unistr('\0627\0633\0645 \0627\0644\0641\0639\0627\0644\064A\0629')
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155834Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775202730961523)
,p_query_column_id=>5
,p_column_alias=>'EVENT_TYPE'
,p_column_display_sequence=>50
,p_column_heading=>'Event Type'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124160158Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775482945961525)
,p_query_column_id=>7
,p_column_alias=>'HALL_NAME'
,p_column_display_sequence=>70
,p_column_heading=>'Hall Name'
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405773689309961507)
,p_query_column_id=>1
,p_column_alias=>'ID'
,p_column_display_sequence=>10
,p_column_heading=>'Id'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405774954898961520)
,p_query_column_id=>2
,p_column_alias=>'RECORD_ID'
,p_column_display_sequence=>20
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261124155834Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775584141961526)
,p_query_column_id=>8
,p_column_alias=>'SEAT_NUMBER'
,p_column_display_sequence=>80
,p_column_heading=>unistr('\0631\0642\0645 \0627\0644\0645\0642\0639\062F')
,p_column_alignment=>'CENTER'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155950Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10405775985792961530)
,p_query_column_id=>12
,p_column_alias=>'TICKET_PRICE_SAR'
,p_column_display_sequence=>120
,p_column_heading=>'Ticket Price Sar'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124155219Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10405776027983961531)
,p_plug_name=>unistr('\0639\0646 \062A\0637\0628\064A\0642 \0645\0642\0639\062F')
,p_static_id=>unistr('\0639\0646-\062A\0637\0628\064A\0642-\0645\0642\0639\062F')
,p_title=>unistr('\0639\0646 \062A\0637\0628\064A\0642 \0627\0644\0645\0642\0639\062F')
,p_parent_plug_id=>wwv_flow_imp.id(16886653219623127445)
,p_region_template_options=>'#DEFAULT#:is-expanded:t-Region--scrollBody'
,p_plug_template=>2667762537863948531
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'<div dir="rtl" style="text-align:right;">',
unistr('  <h2>\0645\0631\062D\0628\0627\064B \0628\0643 \0641\064A \0645\064E\0642\0639\062F \D83C\DF9F\FE0F</h2>'),
'',
unistr('  <p>\0623\0647\0644\0627\064B \0648\0633\0647\0644\0627\064B \0628\0643\060C <b>&APP_USER.</b></p>'),
'',
'  <p>',
unistr('    \0645\064E\0642\0639\062F \0647\0648 \062A\0637\0628\064A\0642 \0644\062A\0646\0638\064A\0645 \0648\0625\062F\0627\0631\0629'),
unistr('    \0645\0642\0627\0639\062F \0627\0644\0641\0639\0627\0644\064A\0627\062A \0648\0627\0644\0645\0624\062A\0645\0631\0627\062A\060C'),
unistr('    \0648\0645\062A\0627\0628\0639\0629 \0627\0644\062D\062C\0648\0632\0627\062A \0628\0637\0631\064A\0642\0629 \0633\0647\0644\0629 \0648\0645\0646\0638\0645\0629.'),
'  </p>',
'',
unistr('  <h3>\0645\0645\064A\0632\0627\062A \0627\0644\062A\0637\0628\064A\0642:</h3>'),
'  <ul>',
unistr('    <li>\0639\0631\0636 \0627\0644\0641\0639\0627\0644\064A\0627\062A \0648\0627\0644\0645\0624\062A\0645\0631\0627\062A.</li>'),
unistr('    <li>\0645\0639\0631\0641\0629 \0623\0631\0642\0627\0645 \0627\0644\0645\0642\0627\0639\062F.</li>'),
unistr('    <li>\0645\062A\0627\0628\0639\0629 \062D\0627\0644\0629 \0627\0644\062D\062C\0648\0632\0627\062A.</li>'),
unistr('    <li>\0627\0633\062A\0639\0631\0627\0636 \0628\064A\0627\0646\0627\062A \0627\0644\062D\0636\0648\0631.</li>'),
'  </ul>',
'',
'  <a href="f?p=&APP_ID.:1:&APP_SESSION.">',
unistr('    \0627\0644\0639\0648\062F\0629 \0625\0644\0649 \0627\0644\0635\0641\062D\0629 \0627\0644\0631\0626\064A\0633\064A\0629'),
'  </a>',
'</div>',
''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124160912Z')
,p_updated_on=>wwv_flow_imp.dz('20261124162032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'MAQAD - Event Seat Management - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884337317518086772)
,p_plug_name=>'MAQAD - Event Seat Management'
,p_static_id=>'maqad-event-seat-management'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884339762973086809)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16884337317518086772)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884338662293086807)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884337317518086772)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884339418714086808)
,p_name=>'P9999_PERSISTENT_AUTH'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884337317518086772)
,p_prompt=>'Remember me'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884339049204086808)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884337317518086772)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled and not apex_authentication.persistent_auth_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884338280067086805)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884337317518086772)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884344060650086815)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16884344060650086815
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884343685743086814)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>16884343685743086814
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884340131830086810)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16884340131830086810
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884341247956086812)
,p_page_process_id=>wwv_flow_imp.id(16884340131830086810)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884341894360086812)
,p_page_process_id=>wwv_flow_imp.id(16884340131830086810)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P9999_PERSISTENT_AUTH'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884340713390086811)
,p_page_process_id=>wwv_flow_imp.id(16884340131830086810)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884342227535086813)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16884342227535086813
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884343278295086814)
,p_page_process_id=>wwv_flow_imp.id(16884342227535086813)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884342740816086813)
,p_page_process_id=>wwv_flow_imp.id(16884342227535086813)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154025Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10000
begin
wwv_flow_imp_page.create_page(
 p_id=>10000
,p_name=>'Administration'
,p_alias=>'ADMINISTRATION'
,p_step_title=>'Administration'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>The administration page allows application owners (Administrators) to configure the application and maintain common data used across the application.',
'By selecting one of the available settings, administrators can potentially change how the application is displayed and/or features available to the end users.</p>',
'<p>Access to this page should be limited to Administrators only.</p>'))
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884611834202087605)
,p_plug_name=>'Access Control'
,p_static_id=>'access-control'
,p_parent_plug_id=>wwv_flow_imp.id(16884611442004087605)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884616132423087613)
,p_plug_name=>'Access Control Actions'
,p_static_id=>'access-control-actions'
,p_parent_plug_id=>wwv_flow_imp.id(16884611834202087605)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(16884607766307087600)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884612680092087606)
,p_plug_name=>'ACL Information'
,p_static_id=>'acl-information'
,p_parent_plug_id=>wwv_flow_imp.id(16884611834202087605)
,p_region_css_classes=>'margin-sm'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--horizontal:t-Alert--noIcon:t-Alert--warning:t-Alert--accessibleHeading'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_acl_scope varchar2(45);',
'begin',
'    l_acl_scope := apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' );',
'',
'    if l_acl_scope = ''ALL_USERS'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ALL_USERS'');',
'    elsif l_acl_scope = ''ACL_ONLY'' then',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_ONLY'');',
'    else',
'        return apex_lang.message(''APEX.FEATURE.ACL.INFO.ACL_VALUE_INVALID'', l_acl_scope);',
'    end if;',
'end;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884611040607087604)
,p_plug_name=>'Activity Reports'
,p_static_id=>'activity-reports'
,p_parent_plug_id=>wwv_flow_imp.id(16884609894979087603)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>60
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(16884604497359087596)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884602068985087593)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16884327824600086742)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884609894979087603)
,p_plug_name=>'Column 1'
,p_static_id=>'column-1'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884611442004087605)
,p_plug_name=>'Column 2'
,p_static_id=>'column-2'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884610218358087603)
,p_plug_name=>'Configuration'
,p_static_id=>'configuration'
,p_parent_plug_id=>wwv_flow_imp.id(16884609894979087603)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(16884602859550087594)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(16884332388758086759)
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884616582585087614)
,p_plug_name=>'Feedback'
,p_static_id=>'feedback'
,p_parent_plug_id=>wwv_flow_imp.id(16884611442004087605)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884618797857087619)
,p_plug_name=>'Feedback'
,p_static_id=>'feedback-2'
,p_parent_plug_id=>wwv_flow_imp.id(16884616582585087614)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(16884609091459087602)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16884616922383087614)
,p_name=>'Report'
,p_static_id=>'report'
,p_parent_plug_id=>wwv_flow_imp.id(16884616582585087614)
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-AVPList--rightAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.display_value                              as feedback_status, ',
'       (select count(*)',
'          from apex_team_feedback f',
'         where f.application_id  = :APP_ID',
'           and f.feedback_status = l.return_value ) as feedback_count ',
'  from apex_application_lov_entries l',
' where l.application_id      = :APP_ID',
'   and l.list_of_values_name = ''FEEDBACK_STATUS''',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2103942766914282568
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884618088391087617)
,p_query_column_id=>2
,p_column_alias=>'FEEDBACK_COUNT'
,p_column_display_sequence=>2
,p_column_heading=>'Feedback Count'
,p_column_format=>'999G999G999G999G999G999G990'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884617654326087616)
,p_query_column_id=>1
,p_column_alias=>'FEEDBACK_STATUS'
,p_column_display_sequence=>1
,p_column_heading=>'Feedback Status'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16884613017676087606)
,p_name=>'User Counts Report'
,p_static_id=>'user-counts-report'
,p_parent_plug_id=>wwv_flow_imp.id(16884611834202087605)
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--removeHeader js-removeLandmark:t-Region--stacked:t-Region--scrollBody:t-Region--noPadding'
,p_component_template_options=>'#DEFAULT#:t-AVPList--rightAligned'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select r.role_name,',
'       (select count(*)',
'          from apex_appl_acl_user_roles ur',
'         where r.role_id = ur.role_id) user_count,',
'       r.role_id',
'  from apex_appl_acl_roles r',
' where r.application_id = :APP_ID',
' group by r.role_name, r.role_id',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2103942766914282568
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884614579541087611)
,p_query_column_id=>3
,p_column_alias=>'ROLE_ID'
,p_column_display_sequence=>3
,p_column_heading=>'Role Id'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884613795842087609)
,p_query_column_id=>1
,p_column_alias=>'ROLE_NAME'
,p_column_display_sequence=>1
,p_column_heading=>'Role Name'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884614164609087610)
,p_query_column_id=>2
,p_column_alias=>'USER_COUNT'
,p_column_display_sequence=>2
,p_column_heading=>'User Count'
,p_column_format=>'999G999G999G999G999G999G990'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884610660466087604)
,p_plug_name=>'User Interface'
,p_static_id=>'user-interface'
,p_parent_plug_id=>wwv_flow_imp.id(16884609894979087603)
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(16884603620644087595)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_plug_query_num_rows=>15
,p_required_patch=>wwv_flow_imp.id(16884332731494086759)
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884612260361087605)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884611834202087605)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI:t-Button--iconLeft'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Add User'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10042:&APP_SESSION.::&DEBUG.:RP,10042::'
,p_icon_css_classes=>'fa-user-plus'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884615239155087612)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(16884612260361087605)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884615667500087613)
,p_event_id=>wwv_flow_imp.id(16884615239155087612)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884613017676087606)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10010
begin
wwv_flow_imp_page.create_page(
 p_id=>10010
,p_name=>'Configuration Options'
,p_alias=>'CONFIGURATION-OPTIONS'
,p_page_mode=>'MODAL'
,p_step_title=>'Configuration Options'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332388758086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Configuration settings allow you to make specific functionality either available (enabled) or unavailable (disabled) to end users.</p>',
'<p>If a specific function is not 100% ready, or needs to be temporarily removed, click <strong>Disabled</strong>. ',
'Once it should be made available, simply click <strong>Enabled</strong>.</p>',
'<p><em><strong>Note:</strong> Changes made here will not be reflected for individual end users currently running the application. Once the end user signs out and then signs back in the revised feature settings will be invoked.</em></p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154025Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884347024133086824)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884347294213086824)
,p_plug_name=>'Configuration Options'
,p_static_id=>'configuration-options'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    build_option_id     ID, ',
'    build_option_name   application_option,',
'    apex_item.hidden(1, build_option_id) ||',
'    apex_item.hidden(2, build_option_status) ||',
'    apex_item.switch ( ',
'         p_idx        => 3,',
'         p_value      => build_option_status,',
'         p_on_value   => ''Include'',',
'         p_on_label   => m.enabled,',
'         p_off_value  => ''Exclude'',',
'         p_off_label  => m.disabled,',
'         p_item_id    => ''BO_OPT_'' || rownum,',
'         p_item_label => ( case when build_option_status = ''Include'' then',
'                               apex_lang.message( ''APEX.FEATURE.CONFIG.IS_ENABLED'', apex_escape.html(build_option_name) )',
'                           when build_option_status = ''Exclude'' then',
'                               apex_lang.message( ''APEX.FEATURE.CONFIG.IS_DISABLED'', apex_escape.html(build_option_name) )',
'                           end )) "STATUS",',
'    component_comment   description,',
'    last_updated_on        updated,',
'    lower(last_updated_by) updated_by,',
'    build_option_status current_status',
'  from apex_application_build_options,',
'  (select apex_lang.message(''APEX.FEATURE.CONFIG.ENABLED'') enabled, apex_lang.message(''APEX.FEATURE.CONFIG.DISABLED'') disabled from sys.dual) m',
' where application_id = :APP_ID ',
' and (feature_identifier not in ( ''APPLICATION_ACCESS_CONTROL'',''APPLICATION_CONFIGURATION'') or feature_identifier is null)'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884355259550087210)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16884355259550087210
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884356887607087222)
,p_db_column_name=>'APPLICATION_OPTION'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Feature'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884358980077087229)
,p_db_column_name=>'CURRENT_STATUS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Current Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884357654095087225)
,p_db_column_name=>'DESCRIPTION'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Description'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884356460628087219)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884357268586087224)
,p_db_column_name=>'STATUS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Status'
,p_allow_filtering=>'N'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884358042290087226)
,p_db_column_name=>'UPDATED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Updated'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884358554600087228)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884361775525087234)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'APPLICATION_OPTION:STATUS:DESCRIPTION:UPDATED:UPDATED_BY'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884362799440087236)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884347024133086824)
,p_button_name=>'APPLY_CHANGES'
,p_static_id=>'apply-changes'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(16884363607345087237)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884363131695087237)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Update'
,p_static_id=>'update'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for i in 1..apex_application.g_f01.count loop',
'    for c1 in ( select application_id, build_option_name, build_option_status',
'                from apex_application_build_options',
'                where apex_application.g_f01(i) = build_option_id',
'                   and application_Id = :APP_ID) loop',
'        if c1.build_option_status != apex_application.g_f03(i) then',
'            apex_util.set_build_option_status(  p_application_id => :APP_ID,',
'                                                p_id => apex_application.g_f01(i),',
'                                                p_build_status => upper(apex_application.g_f03(i)) );',
'        end if;',
'    end loop;',
'end loop;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Configuration Options updated. '
,p_internal_uid=>16884363131695087237
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10020
begin
wwv_flow_imp_page.create_page(
 p_id=>10020
,p_name=>'Application Appearance'
,p_alias=>'APPLICATION-APPEARANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Appearance'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332731494086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the default color scheme used to display the application.</p>',
'<p>If <strong>Allow all End Users to choose Theme Style</strong> is checked, then each end user can select from the available theme styles by clicking the <em>Customize</em> link in the bottom left corner of the Home page.</p>'))
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884363968658087237)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884364011204087237)
,p_plug_name=>'Configure Appearance'
,p_static_id=>'configure-appearance'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884365017984087239)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884363968658087237)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884365539700087239)
,p_button_id=>wwv_flow_imp.id(16884365017984087239)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884366015282087241)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16884363968658087237)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(16884366526990087241)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:RP::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884366899492087242)
,p_name=>'P10020_DESKTOP_THEME_STYLE_ID'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884364011204087237)
,p_use_cache_before_default=>'NO'
,p_prompt=>'Theme Style'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select s.theme_style_id',
'from apex_application_theme_styles s,',
'    apex_application_themes t',
'where s.application_id = t.application_id',
'    and s.theme_number = t.theme_number',
'    and s.application_id = :app_id',
'    and s.is_current = ''Yes'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DESKTOP THEME STYLES'
,p_cHeight=>1
,p_grid_label_column_span=>3
,p_display_when=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select null',
'  from apex_application_theme_styles s,',
'       apex_application_themes t',
' where s.application_id = t.application_id',
'   and s.theme_number   = t.theme_number',
'   and s.application_id = :app_id'))
,p_display_when_type=>'EXISTS'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_restricted_characters=>'WEB_SAFE'
,p_inline_help_text=>'The default Theme Style applies to all users.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884367594985087244)
,p_name=>'P10020_END_USER_STYLE'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884364011204087237)
,p_use_cache_before_default=>'NO'
,p_prompt=>'End User Theme Preference'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select a.theme_style_by_user_pref',
'  from apex_applications a',
' where a.application_id  = :app_id'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'USER_THEME_PREFERENCE'
,p_grid_label_column_span=>0
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'If checked, end users may choose their own Theme Style using the Customize link.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884369033274087247)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save End User Style Preference'
,p_static_id=>'save-end-user-style-preference'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_enabled boolean := case when :P10020_END_USER_STYLE = ''Yes'' then true else false end;',
'begin',
'    for l_theme in ( select theme_number',
'                       from apex_applications',
'                      where application_id  = :APP_ID )',
'    loop',
'        if l_enabled then',
'            apex_theme.enable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'        else',
'            apex_theme.disable_user_style (',
'                p_application_id => :APP_ID,',
'                p_theme_number   => l_theme.theme_number );',
'            apex_theme.clear_all_users_style(:APP_ID);',
'        end if;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>16884369033274087247
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884368684872087247)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Save Theme Style'
,p_static_id=>'save-theme-style'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10020_DESKTOP_THEME_STYLE_ID is not null then',
'    for l_theme in (select theme_number',
'                      from apex_application_themes',
'                     where application_id = :app_id',
'                       and is_current     = ''Yes'')',
'    loop',
'        apex_util.set_current_theme_style (',
'            p_theme_number   => l_theme.theme_number,',
'            p_theme_style_id => :P10020_DESKTOP_THEME_STYLE_ID',
'            );',
'    end loop;',
'end if;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Application Appearance Settings Saved.'
,p_internal_uid=>16884368684872087247
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154029Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10030
begin
wwv_flow_imp_page.create_page(
 p_id=>10030
,p_name=>'Activity Dashboard'
,p_alias=>'ACTIVITY-DASHBOARD'
,p_page_mode=>'MODAL'
,p_step_title=>'Activity Dashboard'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261124154029Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884370290694087248)
,p_plug_name=>'Filters'
,p_static_id=>'filters'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884369458571087248)
,p_plug_name=>'Hourly Page Events'
,p_static_id=>'hourly-page-events'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16884369530662087248)
,p_region_id=>wwv_flow_imp.id(16884369458571087248)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_time_axis_type=>'enabled'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16884371443078087250)
,p_chart_id=>wwv_flow_imp.id(16884369530662087248)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'with nw as (',
'    -- APEX_ACTIVITY_LOG uses dates; convert system time to local time zone.',
'    select from_tz( cast( sysdate as timestamp ), to_char( systimestamp, ''TZR'' ) ) at local as tm from sys.dual',
'),',
'window as (',
'    select',
'         trunc(nw.tm - ((level-1)/24),''HH'') start_tm,',
'         trunc(nw.tm - ((level-2)/24),''HH'') end_tm,',
'         trunc(sysdate-((level-1)/24),''HH'') log_start_tm,',
'         trunc(sysdate-((level-2)/24),''HH'') log_end_tm',
'    from nw',
'    connect by level <= round( 24 * ( 1/24/60/60 * nvl(:P10030_TIMEFRAME,1) ) )',
')',
'select w.start_tm log_time,',
'       ( select count(*)',
'           from apex_activity_log l',
'          where l.flow_id = :app_id',
'            and l.time_stamp between w.log_start_tm and w.log_end_tm ) as value',
'from window w',
'order by 1'))
,p_max_row_count=>350
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LOG_TIME'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16884372694064087252)
,p_chart_id=>wwv_flow_imp.id(16884369530662087248)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_type=>'datetime-short'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'on'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16884372023089087251)
,p_chart_id=>wwv_flow_imp.id(16884369530662087248)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16884370147273087248)
,p_name=>'Latest Activity'
,p_static_id=>'latest-activity'
,p_template=>4075786578761660127
,p_display_sequence=>50
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_new_grid_row=>false
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc       as username,',
'       max(time_stamp) as last_activity',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'   and userid_lc  is not null',
' group by userid_lc',
' order by 2 desc'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No activities found'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884381508898087270)
,p_query_column_id=>2
,p_column_alias=>'LAST_ACTIVITY'
,p_column_display_sequence=>2
,p_column_heading=>'Last Activity'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884381123771087269)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884369621572087248)
,p_plug_name=>'Most Active Pages'
,p_static_id=>'most-active-pages'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16884369736558087248)
,p_region_id=>wwv_flow_imp.id(16884369621572087248)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16884376409281087256)
,p_chart_id=>wwv_flow_imp.id(16884369736558087248)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select x.step_id||''. ''||(select page_name from apex_application_pages p where p.application_id = :app_id and page_id = x.step_id) label, ',
'        value',
'from ( select step_id,',
'              count(*) as value',
'         from apex_activity_log',
'        where flow_id = :app_id',
'          and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'          and step_id is not null',
'        group by step_id',
'        order by 2 desc',
'     ) x'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16884377059634087257)
,p_chart_id=>wwv_flow_imp.id(16884369736558087248)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16884377691362087257)
,p_chart_id=>wwv_flow_imp.id(16884369736558087248)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16884370004625087248)
,p_name=>'Recent Errors'
,p_static_id=>'recent-errors'
,p_template=>4075786578761660127
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h240:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select sqlerrm    label,',
'       time_stamp value',
'  from apex_activity_log',
' where flow_id    = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'   and sqlerrm    is not null',
' order by 2 desc, 1'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>20
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884378874236087263)
,p_query_column_id=>1
,p_column_alias=>'LABEL'
,p_column_display_sequence=>1
,p_column_heading=>'Label'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884379263632087264)
,p_query_column_id=>2
,p_column_alias=>'VALUE'
,p_column_display_sequence=>2
,p_column_heading=>'Value'
,p_column_format=>'SINCE'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884369898888087248)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:i-h320:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16884369912913087248)
,p_region_id=>wwv_flow_imp.id(16884369898888087248)
,p_chart_type=>'bar'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_orientation=>'horizontal'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_zoom_and_scroll=>'off'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>false
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16884373987627087253)
,p_chart_id=>wwv_flow_imp.id(16884369912913087248)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') ) as label,',
'       count(*) as value',
'from apex_activity_log',
'where flow_id = :app_id',
'and time_stamp >= sysdate - ( 1/24/60/60 * :P10030_TIMEFRAME )',
'group by nvl( userid_lc, apex_lang.message(''APEX.FEATURE.TOP_USERS.USERNAME.NOT_IDENTIFIED'') )',
'order by 2 desc'))
,p_max_row_count=>10
,p_ajax_items_to_submit=>'P10030_TIMEFRAME'
,p_series_type=>'bar'
,p_items_value_column_name=>'VALUE'
,p_items_label_column_name=>'LABEL'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16884374576339087254)
,p_chart_id=>wwv_flow_imp.id(16884369912913087248)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16884375158817087254)
,p_chart_id=>wwv_flow_imp.id(16884369912913087248)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884382845744087272)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884369458571087248)
,p_button_name=>'VIEW_ACTIVITY_BY_USER'
,p_static_id=>'view-activity-by-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10031:&APP_SESSION.::&DEBUG.:RP,10031::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884383672264087273)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884369898888087248)
,p_button_name=>'VIEW_ACTIVITY_BY_USER2'
,p_static_id=>'view-activity-by-user2'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10031:&APP_SESSION.::&DEBUG.:RP,10031::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884383246084087273)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884369621572087248)
,p_button_name=>'VIEW_ACTIVITY_DETAILS'
,p_static_id=>'view-activity-details'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10034:&APP_SESSION.::&DEBUG.:RP,10034::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884384054772087274)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884370004625087248)
,p_button_name=>'VIEW_RECENT_ERRORS'
,p_static_id=>'view-recent-errors'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--noUI'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'View Details'
,p_button_position=>'EDIT'
,p_button_redirect_url=>'f?p=&APP_ID.:10032:&APP_SESSION.::&DEBUG.:RP,10032::'
,p_icon_css_classes=>'fa-angle-right'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884370317019087248)
,p_name=>'P10030_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884370290694087248)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884370446692087248)
,p_name=>'Change Filters'
,p_static_id=>'change-filters'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10030_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884385646118087276)
,p_event_id=>wwv_flow_imp.id(16884370446692087248)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884369458571087248)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884386154264087277)
,p_event_id=>wwv_flow_imp.id(16884370446692087248)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884369898888087248)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884386668502087278)
,p_event_id=>wwv_flow_imp.id(16884370446692087248)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-3'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884369621572087248)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884387175387087278)
,p_event_id=>wwv_flow_imp.id(16884370446692087248)
,p_event_result=>'TRUE'
,p_action_sequence=>40
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-4'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884370004625087248)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884387688663087279)
,p_event_id=>wwv_flow_imp.id(16884370446692087248)
,p_event_result=>'TRUE'
,p_action_sequence=>50
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-5'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884370147273087248)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10031
begin
wwv_flow_imp_page.create_page(
 p_id=>10031
,p_name=>'Top Users'
,p_alias=>'TOP-USERS'
,p_page_mode=>'MODAL'
,p_step_title=>'Top Users'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.hour-graph { display: table; width: 100%; }',
'span.hour { display: table-cell; padding: 0; font-size: 11px; text-align: center; min-width: 32px; }',
'span.hour-label { opacity: 0.5; }',
'span.hour-value { display: block; }',
'span.hour { background-color: var(--ut-palette-success); color:  var(--ut-palette-success-contrast); }',
'span.hour.is-null { background-color: var(--ut-component-highlight-background-color); color: var(--ut-component-text-default-color); }',
'span.hour.is-over1k { background-color: var(--ut-palette-primary); color:  var(--ut-palette-primary-contrast); }'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this report and chart to see the users with the most page views for the specified timeframe.</p>',
'<p>Select the reporting timeframe (Default = 1 day) and choose between the report and chart icons at the top of the page.</p>',
'<p>For the interactive report, use the search field, or select the <strong>User</strong> column heading, to select a specific user. You can perform numerous functions by clicking the <strong>Actions</strong> button, such as columns displayed / hidden'
||', rows per page, filter, and so forth. Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884436087670087372)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884435956122087372)
,p_plug_name=>'Top Users'
,p_static_id=>'top-users'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select the_user,',
'    ''<div class="hour-graph">''||',
'        ''<span class="hour''|| case when h00 = 0 then '' is-null'' when h00 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 0</span> <span class="hour-value">''|| ',
'        case when h00 > 999 then to_char((h00/1000),''99999999D0'') ||''k'' else to_char(h00) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h01 = 0 then '' is-null'' when h01 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 1</span> <span class="hour-value">''|| ',
'        case when h01 > 999 then to_char((h01/1000),''99999999D0'') ||''k'' else to_char(h01) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h02 = 0 then '' is-null'' when h02 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 2</span> <span class="hour-value">''|| ',
'        case when h02 > 999 then to_char((h02/1000),''99999999D0'') ||''k'' else to_char(h02) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h03 = 0 then '' is-null'' when h03 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 3</span> <span class="hour-value">''|| ',
'        case when h03 > 999 then to_char((h03/1000),''99999999D0'') ||''k'' else to_char(h03) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h04 = 0 then '' is-null'' when h04 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 4</span> <span class="hour-value">''|| ',
'        case when h04 > 999 then to_char((h04/1000),''99999999D0'') ||''k'' else to_char(h04) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h05 = 0 then '' is-null'' when h05 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 5</span> <span class="hour-value">''|| ',
'        case when h05 > 999 then to_char((h05/1000),''99999999D0'') ||''k'' else to_char(h05) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h06 = 0 then '' is-null'' when h06 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 6</span> <span class="hour-value">''|| ',
'        case when h06 > 999 then to_char((h06/1000),''99999999D0'') ||''k'' else to_char(h06) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h07 = 0 then '' is-null'' when h07 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 7</span> <span class="hour-value">''|| ',
'        case when h07 > 999 then to_char((h07/1000),''99999999D0'') ||''k'' else to_char(h07) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h08 = 0 then '' is-null'' when h08 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 8</span> <span class="hour-value">''|| ',
'        case when h08 > 999 then to_char((h08/1000),''99999999D0'') ||''k'' else to_char(h08) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h09 = 0 then '' is-null'' when h09 > 999 then '' is-over1k'' end ||''"><span class="hour-label"> 9</span> <span class="hour-value">''|| ',
'        case when h09 > 999 then to_char((h09/1000),''99999999D0'') ||''k'' else to_char(h09) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h10 = 0 then '' is-null'' when h10 > 999 then '' is-over1k'' end ||''"><span class="hour-label">10</span> <span class="hour-value">''|| ',
'        case when h10 > 999 then to_char((h10/1000),''99999999D0'') ||''k'' else to_char(h10) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h11 = 0 then '' is-null'' when h11 > 999 then '' is-over1k'' end ||''"><span class="hour-label">11</span> <span class="hour-value">''|| ',
'        case when h11 > 999 then to_char((h11/1000),''99999999D0'') ||''k'' else to_char(h11) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h12 = 0 then '' is-null'' when h12 > 999 then '' is-over1k'' end ||''"><span class="hour-label">12</span> <span class="hour-value">''|| ',
'        case when h12 > 999 then to_char((h12/1000),''99999999D0'') ||''k'' else to_char(h12) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h13 = 0 then '' is-null'' when h13 > 999 then '' is-over1k'' end ||''"><span class="hour-label">13</span> <span class="hour-value">''|| ',
'        case when h13 > 999 then to_char((h13/1000),''99999999D0'') ||''k'' else to_char(h13) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h14 = 0 then '' is-null'' when h14 > 999 then '' is-over1k'' end ||''"><span class="hour-label">14</span> <span class="hour-value">''|| ',
'        case when h14 > 999 then to_char((h14/1000),''99999999D0'') ||''k'' else to_char(h14) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h15 = 0 then '' is-null'' when h15 > 999 then '' is-over1k'' end ||''"><span class="hour-label">15</span> <span class="hour-value">''|| ',
'        case when h15 > 999 then to_char((h15/1000),''99999999D0'') ||''k'' else to_char(h15) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h16 = 0 then '' is-null'' when h16 > 999 then '' is-over1k'' end ||''"><span class="hour-label">16</span> <span class="hour-value">''|| ',
'        case when h16 > 999 then to_char((h16/1000),''99999999D0'') ||''k'' else to_char(h16) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h17 = 0 then '' is-null'' when h17 > 999 then '' is-over1k'' end ||''"><span class="hour-label">17</span> <span class="hour-value">''|| ',
'        case when h17 > 999 then to_char((h17/1000),''99999999D0'') ||''k'' else to_char(h17) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h18 = 0 then '' is-null'' when h18 > 999 then '' is-over1k'' end ||''"><span class="hour-label">18</span> <span class="hour-value">''|| ',
'        case when h18 > 999 then to_char((h18/1000),''99999999D0'') ||''k'' else to_char(h18) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h19 = 0 then '' is-null'' when h19 > 999 then '' is-over1k'' end ||''"><span class="hour-label">19</span> <span class="hour-value">''|| ',
'        case when h19 > 999 then to_char((h19/1000),''99999999D0'') ||''k'' else to_char(h19) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h20 = 0 then '' is-null'' when h20 > 999 then '' is-over1k'' end ||''"><span class="hour-label">20</span> <span class="hour-value">''|| ',
'        case when h20 > 999 then to_char((h20/1000),''99999999D0'') ||''k'' else to_char(h20) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h21 = 0 then '' is-null'' when h21 > 999 then '' is-over1k'' end ||''"><span class="hour-label">21</span> <span class="hour-value">''|| ',
'        case when h21 > 999 then to_char((h21/1000),''99999999D0'') ||''k'' else to_char(h21) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h22 = 0 then '' is-null'' when h22 > 999 then '' is-over1k'' end ||''"><span class="hour-label">22</span> <span class="hour-value">''|| ',
'        case when h22 > 999 then to_char((h22/1000),''99999999D0'') ||''k'' else to_char(h22) end ||''</span></span>''||',
'        ''<span class="hour''|| case when h23 = 0 then '' is-null'' when h23 > 999 then '' is-over1k'' end ||''"><span class="hour-label">23</span> <span class="hour-value">''|| ',
'        case when h23 > 999 then to_char((h23/1000),''99999999D0'') ||''k'' else to_char(h23) end ||''</span></span>''||',
'        ''</div>'' hours,',
'        page_events,',
'    median_elapsed,',
'    rows_fetched,',
'    ir_searches,',
'    errors,',
'    most_recent',
'    from (  ',
'    select userid_lc                    as the_user,',
'        count(*)                        as page_events,',
'        median(elap)                    as median_elapsed,',
'        sum(num_rows)                   as rows_fetched,',
'        sum(decode(ir_search,null,0,1)) as ir_searches,',
'        sum(decode(sqlerrm,null,0,1))   as errors,',
'        max(time_stamp)                 as most_recent,',
'        sum(decode(to_char(time_stamp,''HH24''),0,1,0)) h00,',
'        sum(decode(to_char(time_stamp,''HH24''),1,1,0)) h01,',
'        sum(decode(to_char(time_stamp,''HH24''),2,1,0)) h02,',
'        sum(decode(to_char(time_stamp,''HH24''),3,1,0)) h03,',
'        sum(decode(to_char(time_stamp,''HH24''),4,1,0)) h04,',
'        sum(decode(to_char(time_stamp,''HH24''),5,1,0)) h05,',
'        sum(decode(to_char(time_stamp,''HH24''),6,1,0)) h06,',
'        sum(decode(to_char(time_stamp,''HH24''),7,1,0)) h07,',
'        sum(decode(to_char(time_stamp,''HH24''),8,1,0)) h08,',
'        sum(decode(to_char(time_stamp,''HH24''),9,1,0)) h09,',
'        sum(decode(to_char(time_stamp,''HH24''),10,1,0)) h10,',
'        sum(decode(to_char(time_stamp,''HH24''),11,1,0)) h11,',
'        sum(decode(to_char(time_stamp,''HH24''),12,1,0)) h12,',
'        sum(decode(to_char(time_stamp,''HH24''),13,1,0)) h13,',
'        sum(decode(to_char(time_stamp,''HH24''),14,1,0)) h14,',
'        sum(decode(to_char(time_stamp,''HH24''),15,1,0)) h15,',
'        sum(decode(to_char(time_stamp,''HH24''),16,1,0)) h16,',
'        sum(decode(to_char(time_stamp,''HH24''),17,1,0)) h17,',
'        sum(decode(to_char(time_stamp,''HH24''),18,1,0)) h18,',
'        sum(decode(to_char(time_stamp,''HH24''),19,1,0)) h19,',
'        sum(decode(to_char(time_stamp,''HH24''),20,1,0)) h20,',
'        sum(decode(to_char(time_stamp,''HH24''),21,1,0)) h21,',
'        sum(decode(to_char(time_stamp,''HH24''),22,1,0)) h22,',
'        sum(decode(to_char(time_stamp,''HH24''),23,1,0)) h23',
'    from apex_activity_log l',
'    where flow_id = :APP_ID',
'        and time_stamp >= sysdate - ( 1/24/60/60 * :P10031_TIMEFRAME )',
'        and userid is not null',
'    group by userid_lc) x'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884437270235087372)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16884437270235087372
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884455940953087409)
,p_db_column_name=>'ERRORS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884453946197087391)
,p_db_column_name=>'HOURS'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Activity by Hour'
,p_column_type=>'STRING'
,p_display_text_as=>'WITHOUT_MODIFICATION'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884455517390087406)
,p_db_column_name=>'IR_SEARCHES'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'IR Search'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884454720435087401)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884456399485087415)
,p_db_column_name=>'MOST_RECENT'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Most_Recent'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884454318000087395)
,p_db_column_name=>'PAGE_EVENTS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Page Events'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884455105746087404)
,p_db_column_name=>'ROWS_FETCHED'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Rows Fetched'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884453584435087386)
,p_db_column_name=>'THE_USER'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884484130209087440)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'THE_USER:HOURS:PAGE_EVENTS'
,p_sort_column_1=>'PAGE_EVENTS'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'MOST_RECENT'
,p_sort_direction_2=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884436323821087372)
,p_plug_name=>'Top Users Chart'
,p_static_id=>'top-users-chart'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'VAL_OF_ITEM_IN_COND_EQ_COND2'
,p_plug_display_when_condition=>'P10031_VIEW_AS'
,p_plug_display_when_cond2=>'CHART'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16884436432370087372)
,p_region_id=>wwv_flow_imp.id(16884436323821087372)
,p_chart_type=>'donut'
,p_height=>'600'
,p_lazy_loading=>true
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>.02
,p_pie_selection_effect=>'highlight'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function( options ){ ',
'',
'    this.pieSliceLabel = function(dataContext) {',
'        var series_name,',
'            percent = Math.round(dataContext.value/dataContext.totalValue*100);',
'        ',
'        if ( dataContext.seriesData ) {',
'            series_name = dataContext.seriesData.name;',
'        } else {',
'            series_name = ''Other'';',
'        }',
'        return series_name + " " + percent + "% ( " + dataContext.value + " )";',
'    }',
'    ',
'    // Set chart initialization options ',
'    options.dataLabel = pieSliceLabel; ',
'    return options; ',
'}'))
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16884492552377087446)
,p_chart_id=>wwv_flow_imp.id(16884436432370087372)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select userid_lc as userid,',
'       count(*) as page_views',
'  from apex_activity_log',
' where flow_id     = :app_id',
'   and time_stamp >= sysdate - ( 1/24/60/60 * :P10031_TIMEFRAME )',
'   and userid     is not null',
' group by userid_lc',
' order by 2'))
,p_ajax_items_to_submit=>'P10031_TIMEFRAME'
,p_series_type=>'donut'
,p_items_value_column_name=>'PAGE_VIEWS'
,p_items_label_column_name=>'USERID'
,p_items_label_rendered=>true
,p_items_label_position=>'outsideSlice'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884436814367087372)
,p_name=>'P10031_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884436087670087372)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884436506964087372)
,p_name=>'P10031_VIEW_AS'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884436087670087372)
,p_prompt=>'View As'
,p_source=>'REPORT'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'VIEW_AS_REPORT_CHART'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_escape_on_http_output=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'execute_validations', 'Y',
  'number_of_columns', '2',
  'page_action_on_selection', 'SUBMIT')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884436208628087372)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10031_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884491168209087444)
,p_event_id=>wwv_flow_imp.id(16884436208628087372)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884435956122087372)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884494507934087449)
,p_event_id=>wwv_flow_imp.id(16884436208628087372)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh-2'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884435956122087372)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10032
begin
wwv_flow_imp_page.create_page(
 p_id=>10032
,p_name=>'Application Error Log'
,p_alias=>'APPLICATION-ERROR-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Application Error Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of all unexpected errors logged by this application.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back t'
||'o the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884413947423087352)
,p_plug_name=>'Application Error Log'
,p_static_id=>'application-error-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id,',
'       userid,',
'       time_stamp err_time,',
'       sqlerrm,',
'       sqlerrm_component_type,',
'       sqlerrm_component_name',
'  from apex_activity_log',
' where flow_id = :app_id',
'   and sqlerrm is not null'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884414699934087353)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16884414699934087353
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884421723761087361)
,p_db_column_name=>'ERR_TIME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Err Time'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884422173537087364)
,p_db_column_name=>'SQLERRM'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884427925927087367)
,p_db_column_name=>'SQLERRM_COMPONENT_NAME'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884422560471087366)
,p_db_column_name=>'SQLERRM_COMPONENT_TYPE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Context'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884415904596087357)
,p_db_column_name=>'STEP_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884416349713087359)
,p_db_column_name=>'USERID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884430934639087371)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STEP_ID:USERID:ERR_TIME:SQLERRM:SQLERRM_COMPONENT_TYPE:SQLERRM_COMPONENT_NAME:'
,p_sort_column_1=>'ERROR_TIME'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10033
begin
wwv_flow_imp_page.create_page(
 p_id=>10033
,p_name=>'Page Performance'
,p_alias=>'PAGE-PERFORMANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Performance'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the page performance and popularity. The report is ordered by <strong>Weighted Performance</strong> which is calculated by multiplying the Median Elapsed time and number of Page Views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884399715694087312)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884399615380087312)
,p_plug_name=>'Page Performance'
,p_static_id=>'page-performance'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select step_id page,',
'    (   select page_name',
'        from apex_application_pages p',
'        where p.page_id = l.step_id',
'            and p.application_id = :app_id ) page_name,',
'    median(elap)                   median_elapsed,',
'    count(*) * median(elap)        weighted_performance,',
'    sum(decode(sqlerrm,null,0,1))  errors,',
'    count(distinct userid)         distinct_users,',
'    count(distinct session_id)     application_sessions,',
'    count(*)                       page_views,',
'    max(elap)                      max_elapsed,',
'    sum(nvl(num_rows,0))           total_rows,',
'    sum(decode(page_mode,''P'',1,0)) partial_page_views,',
'    sum(decode(page_mode,''D'',1,0)) full_page_views,',
'    min(elap)                      min_elapsed,',
'    avg(elap)                      avg_elapsed',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10033_TIMEFRAME )',
'    and userid is not null',
'group by step_id'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884400223623087312)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16884400223623087312
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884403967365087327)
,p_db_column_name=>'APPLICATION_SESSIONS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Application Sessions'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884406752307087340)
,p_db_column_name=>'AVG_ELAPSED'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Avg Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884403537981087326)
,p_db_column_name=>'DISTINCT_USERS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Distinct Users'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884403171012087324)
,p_db_column_name=>'ERRORS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Errors'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884405958711087336)
,p_db_column_name=>'FULL_PAGE_VIEWS'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Full Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884404797601087330)
,p_db_column_name=>'MAX_ELAPSED'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Max Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884402366374087321)
,p_db_column_name=>'MEDIAN_ELAPSED'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Median Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884406319024087338)
,p_db_column_name=>'MIN_ELAPSED'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Min Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D9999'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884401507850087317)
,p_db_column_name=>'PAGE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884401926451087320)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884404356016087329)
,p_db_column_name=>'PAGE_VIEWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884405590201087334)
,p_db_column_name=>'PARTIAL_PAGE_VIEWS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Partial Page Views'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884405101476087332)
,p_db_column_name=>'TOTAL_ROWS'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Total Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884402730831087323)
,p_db_column_name=>'WEIGHTED_PERFORMANCE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Weighted Performance'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D99'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884411773951087349)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE:PAGE_NAME:MEDIAN_ELAPSED:WEIGHTED_PERFORMANCE:ERRORS:DISTINCT_USERS:APPLICATION_SESSIONS:PAGE_VIEWS'
,p_sort_column_1=>'WEIGHTED_PERFORMANCE'
,p_sort_direction_1=>'DESC'
,p_sort_column_2=>'PAGE_VIEWS'
,p_sort_direction_2=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884399569691087312)
,p_name=>'P10033_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884399715694087312)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884399844324087312)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10033_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884413220671087351)
,p_event_id=>wwv_flow_imp.id(16884399844324087312)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884399615380087312)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154031Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154031Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10034
begin
wwv_flow_imp_page.create_page(
 p_id=>10034
,p_name=>'Page Views'
,p_alias=>'PAGE-VIEWS'
,p_page_mode=>'MODAL'
,p_step_title=>'Page Views'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the most recent page views.</p>',
'<p>Select the reporting timeframe (Default = 1 day) at the top of the page as necessary.<br>',
'Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features. Click the <strong>Reset</strong> button to reset the interactive report back to t'
||'he default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884388337152087279)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--slimPadding:t-ButtonRegion--noUI:t-Form--large'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884388216446087279)
,p_plug_name=>'Page Views'
,p_static_id=>'page-views'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ',
'    step_id||''. ''||(select page_name',
'                    from apex_application_pages p',
'                    where p.page_id = l.step_id',
'                        and p.application_id = :APP_ID) page_name,',
'    userid_lc     user_id,',
'    time_stamp    timestamp,',
'    elap          elapsed,',
'    step_id       page,',
'    decode(page_mode,''P'',''Partial'',''D'',''Full'',page_mode) page_mode,',
'    component_name,',
'    num_rows,',
'    ir_search,',
'    sqlerrm  error',
'from apex_activity_log l',
'where flow_id = :app_id',
'    and time_stamp >= sysdate - ( 1/24/60/60 * :P10034_TIMEFRAME )',
'    and userid is not null',
'    and step_id is not null',
'order by time_stamp desc'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884388848015087280)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16884388848015087280
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884392559003087296)
,p_db_column_name=>'COMPONENT_NAME'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Component Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884391339427087291)
,p_db_column_name=>'ELAPSED'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Elapsed'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990D0000'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884393704351087300)
,p_db_column_name=>'ERROR'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Error'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884393330152087299)
,p_db_column_name=>'IR_SEARCH'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'IR Search'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884392981308087297)
,p_db_column_name=>'NUM_ROWS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Num Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884391756000087293)
,p_db_column_name=>'PAGE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884392159453087294)
,p_db_column_name=>'PAGE_MODE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Mode'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884390140739087286)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Page Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884390915727087289)
,p_db_column_name=>'TIMESTAMP'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Timestamp'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884390533793087288)
,p_db_column_name=>'USER_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'User'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884397490421087307)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE_NAME:USER_ID:TIMESTAMP:ELAPSED:PAGE_MODE'
,p_sort_column_1=>'TIMESTAMP'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884388143547087279)
,p_name=>'P10034_TIMEFRAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884388337152087279)
,p_prompt=>'Timeframe'
,p_source=>'900'
,p_source_type=>'STATIC'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'TIMEFRAME (4 WEEKS)'
,p_cHeight=>1
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884388461820087279)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P10034_TIMEFRAME'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884399051077087311)
,p_event_id=>wwv_flow_imp.id(16884388461820087279)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884388216446087279)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154030Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154030Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10035
begin
wwv_flow_imp_page.create_page(
 p_id=>10035
,p_name=>'Automations Log'
,p_alias=>'AUTOMATIONS-LOG'
,p_page_mode=>'MODAL'
,p_step_title=>'Automations Log'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page provides an interactive report of the automations log.</p>',
'<p>Review logged information about previous automation executions. The log contains start and end timestamps as well as details about processed rows (successful and with errors). Drill down into Messages to see individual messages for processed rows.'
||'</p>',
''))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884495089103087449)
,p_plug_name=>'Automations Log'
,p_static_id=>'automations-log'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select l.id,',
'       l.start_timestamp,',
'       a.name automation_name,',
'       l.status,',
'       l.successful_row_count,',
'       l.error_row_count,',
'       (select count(1) from apex_automation_msg_log m where m.automation_log_id = l.id) msg_count,',
'       l.is_job,',
'       l.end_timestamp',
'  from apex_appl_automations a, apex_automation_log l',
' where a.automation_id = l.automation_id',
' and l.application_id = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884495680407087449)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16884495680407087449
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884497757027087459)
,p_db_column_name=>'AUTOMATION_NAME'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Automation'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884500169400087468)
,p_db_column_name=>'END_TIMESTAMP'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Ended'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884498972805087463)
,p_db_column_name=>'ERROR_ROW_COUNT'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Error Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884496901760087455)
,p_db_column_name=>'ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884499748515087466)
,p_db_column_name=>'IS_JOB'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Scheduled'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884499304590087465)
,p_db_column_name=>'MSG_COUNT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Message'
,p_column_link=>'f?p=&APP_ID.:10036:&APP_SESSION.::&DEBUG.:RP,10036:P10036_LOG_ID:#ID#'
,p_column_linktext=>'#MSG_COUNT#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884497328549087458)
,p_db_column_name=>'START_TIMESTAMP'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Started'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884498103151087461)
,p_db_column_name=>'STATUS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Status'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884498511474087462)
,p_db_column_name=>'SUCCESSFUL_ROW_COUNT'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Successful Rows'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884503595882087472)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'START_TIMESTAMP:AUTOMATION_NAME:STATUS:SUCCESSFUL_ROW_COUNT:ERROR_ROW_COUNT:MSG_COUNT'
,p_sort_column_1=>'START_TIMESTAMP'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10036
begin
wwv_flow_imp_page.create_page(
 p_id=>10036
,p_name=>'Log Messages'
,p_alias=>'LOG-MESSAGES'
,p_page_mode=>'MODAL'
,p_step_title=>'Log Messages'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332007919086759)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884504597928087473)
,p_plug_name=>'Automation Execution'
,p_static_id=>'automation-execution'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16884506952001087476)
,p_name=>'Messages'
,p_static_id=>'messages'
,p_template=>2103954283454391425
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight:t-Report--inline'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select message_timestamp,',
'       message,',
'       message_type,',
'       pk_value',
'  from apex_automation_msg_log',
' where automation_log_id = :P10036_LOG_ID'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_query_row_count_max=>50
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884513003239087479)
,p_query_column_id=>2
,p_column_alias=>'MESSAGE'
,p_column_display_sequence=>2
,p_column_heading=>'Message'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884512685910087478)
,p_query_column_id=>1
,p_column_alias=>'MESSAGE_TIMESTAMP'
,p_column_display_sequence=>1
,p_column_heading=>'Timestamp'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_default_sort_dir=>'desc'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884513440671087480)
,p_query_column_id=>3
,p_column_alias=>'MESSAGE_TYPE'
,p_column_display_sequence=>3
,p_column_heading=>'Message Type'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884513876633087481)
,p_query_column_id=>4
,p_column_alias=>'PK_VALUE'
,p_column_display_sequence=>4
,p_column_heading=>'Primary Key Value'
,p_heading_alignment=>'LEFT'
,p_default_sort_column_sequence=>1
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884505344724087474)
,p_name=>'P10036_AUTOMATION_NAME'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884504597928087473)
,p_prompt=>'Automation'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884504956549087473)
,p_name=>'P10036_LOG_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884504597928087473)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884505790076087474)
,p_name=>'P10036_START_TIMESTAMP'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884504597928087473)
,p_prompt=>'Started'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884506110979087475)
,p_name=>'P10036_STATUS'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16884504597928087473)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884506559361087475)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Log Detail'
,p_static_id=>'get-log-detail'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select automation_name,',
'       start_timestamp,',
'       status',
'  into :P10036_AUTOMATION_NAME,',
'       :P10036_START_TIMESTAMP,',
'       :P10036_STATUS',
'  from apex_automation_log',
' where id = :P10036_LOG_ID;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>16884506559361087475
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10040
begin
wwv_flow_imp_page.create_page(
 p_id=>10040
,p_name=>'Configure Access Control'
,p_alias=>'CONFIGURE-ACCESS-CONTROL'
,p_page_mode=>'MODAL'
,p_step_title=>'Configure Access Control'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'U'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Select the appropriate choice for any authenticated users.<br> ',
'Selecting <strong>No</strong> makes the application more secure as only specified users can access the application. ',
'However, if your application has a large user community then maintaining users may be onerous, and you may prefer to choose <strong>Yes</strong> and only enter application Administrators, and possibly Contributors.<br>',
'If you select <strong>Yes</strong> then you must also select how users not included in the users list are treated.</p>',
'<p>Select between requiring email addresses and any alphanumeric value for Usernames.<br>',
'Generally, you should set this setting to <strong>E-mail Address</strong> if your application uses (or will be configured to use) a centralized authentication scheme such as Oracle Access Manager, or SSO.</p>',
'<p><em><strong>Note:</strong> This application supports the following 3 access levels: Reader, Contributor, and Administrator.',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'</em></p>'))
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884520771004087484)
,p_plug_name=>'Access Control Configuration'
,p_static_id=>'access-control-configuration'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884520878215087484)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884525162960087487)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16884520878215087484)
,p_button_name=>'APPLY_CHANGES'
,p_static_id=>'apply-changes'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CREATE'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884527333750087487)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884520878215087484)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884527858637087487)
,p_button_id=>wwv_flow_imp.id(16884527333750087487)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(16884528438368087488)
,p_branch_name=>'Branch to Admin Page'
,p_branch_action=>'f?p=&APP_ID.:10000:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884528719390087488)
,p_name=>'P10040_ALLOW_OTHER_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884520771004087484)
,p_prompt=>'Any authenticated user may access this application'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if apex_app_setting.get_value( p_name => ''ACCESS_CONTROL_SCOPE'' ) = ''ACL_ONLY'' then',
'    return ''N'';',
'else',
'    return ''Y'';',
'end if;'))
,p_source_type=>'FUNCTION_BODY'
,p_source_language=>'PLSQL'
,p_display_as=>'NATIVE_YES_NO'
,p_grid_label_column_span=>3
,p_field_template=>2322028657308407345
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_inline_help_text=>'Choose <strong>No</strong> if all users are defined in the access control list. Choose <strong>Yes</strong> if authenticated users not in the access control list may also use this application.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884529159677087489)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Set Access Control'
,p_static_id=>'set-access-control'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'begin',
'    if :P10040_ALLOW_OTHER_USERS = ''Y'' then',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ALL_USERS'');',
'    else',
'        apex_app_setting.set_value (',
'            p_name  => ''ACCESS_CONTROL_SCOPE'',',
'            p_value => ''ACL_ONLY'');',
'    end if;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_success_message=>'Access Control settings saved.'
,p_internal_uid=>16884529159677087489
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10041
begin
wwv_flow_imp_page.create_page(
 p_id=>10041
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This page shows a report of the application users and the access level granted.</p>',
'<p>Click on the column headings to sort and filter data, or click on the <strong>Actions</strong> button to customize column display and many additional advanced features.<br>',
'Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>',
'<p>Click the edit icon (yellow pencil) to edit the user details and access level, or to delete the user.</p>',
'<p>Click <strong>Add User</strong>, at the top of the report, to add a new user and their access level.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884529554507087489)
,p_plug_name=>'Manage User Access'
,p_static_id=>'manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select id,',
'   user_name_lc USERNAME,',
'   role_names ACCESS_ROLE',
'from APEX_APPL_ACL_USERS',
'where APPLICATION_ID = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884530301737087490)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10042:&APP_SESSION.::&DEBUG.:RP:P10042_ID:\#ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16884530301737087490
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884532443622087497)
,p_db_column_name=>'ACCESS_ROLE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Roles'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884531668495087494)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884532008684087496)
,p_db_column_name=>'USERNAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Username'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884534063453087500)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'USERNAME:ACCESS_ROLE'
,p_sort_column_2=>'USERNAME'
,p_sort_direction_2=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884534708815087501)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16884529554507087489)
,p_button_name=>'ADD_MULTIPLE_USERS'
,p_static_id=>'add-multiple-users'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Add Multiple Users'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10043:&APP_SESSION.::&DEBUG.:10043::'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884535134946087501)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16884529554507087489)
,p_button_name=>'ADD_USER'
,p_static_id=>'add-user'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:10042:&APP_SESSION.::&DEBUG.:10042::'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884529699876087489)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16884529554507087489)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884535818526087501)
,p_event_id=>wwv_flow_imp.id(16884529699876087489)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884529554507087489)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10042
begin
wwv_flow_imp_page.create_page(
 p_id=>10042
,p_name=>'Manage User Access'
,p_alias=>'MANAGE-USER-ACCESS1'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage User Access'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Use this form to enter users, their email address and set their access level. ',
'The settings defined under <em>Configure Access Control</em> will determine whether the username must be their email address or can be any alphanumeric entry.</p>',
'<p>This application supports the following 3 access levels: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create, edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>, in addition to Contributors capability, can also perform configuration of the application by accessing the Administration section of the application.</li>',
'</ul>',
'<p>When editing an existing user you can lock their account which will prevent them from accessing the application.</p>',
'<p><em><strong>Note:</strong>   If using Oracle APEX accounts then users entered here must also be defined as end users by a Workspace Administrator, who can also set their password.</em></p>'))
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884536431510087502)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884536303869087502)
,p_plug_name=>'Form on Manage User Access'
,p_static_id=>'form-on-manage-user-access'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_APPL_ACL_USERS'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884537412499087503)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884536431510087502)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884537900569087504)
,p_button_id=>wwv_flow_imp.id(16884537412499087503)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884539233385087505)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16884536431510087502)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add User'
,p_button_position=>'NEXT'
,p_button_condition=>'P10042_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884538436809087504)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16884536431510087502)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10042_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884538823806087505)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16884536431510087502)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P10042_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884540052199087506)
,p_name=>'P10042_APPLICATION_ID'
,p_source_data_type=>'NUMBER'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_item_source_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_item_default=>'&APP_ID.'
,p_source=>'APPLICATION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884539653869087505)
,p_name=>'P10042_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_item_source_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_source=>'ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884540848291087507)
,p_name=>'P10042_ROLE_IDS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_item_source_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_prompt=>'Roles'
,p_source=>'ROLE_IDS'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>When Access Control is enabled, Administrators have the ability to restrict access to certain application features for authenticated users. This application supports the following 3 roles: Reader, Contributor, and Administrator.</p>',
'<ul>',
'  <li><strong>Readers</strong> have read-only access to all information and can also view reports.</li>',
'  <li><strong>Contributors</strong> can create,edit and delete information and view reports.</li>',
'  <li><strong>Administrators</strong>,in addition to Contributors capability,can also perform configuration of the application.</li>',
'</ul>'))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884540452530087506)
,p_name=>'P10042_USER_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_item_source_plug_id=>wwv_flow_imp.id(16884536303869087502)
,p_prompt=>'Username'
,p_source=>'USER_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>60
,p_cMaxlength=>255
,p_read_only_when=>'P10042_ID'
,p_read_only_when_type=>'ITEM_IS_NOT_NULL'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(16884542070642087509)
,p_validation_name=>'Cannot remove yourself from administrator'
,p_static_id=>'cannot-remove-yourself-from-administrator'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10042_USER_NAME = :APP_USER and',
'    apex_acl.is_role_removed_from_user (',
'        p_application_id => :APP_ID,',
'        p_user_name      => :APP_USER,',
'        p_role_static_id => ''ADMINISTRATOR'',',
'        p_role_ids       => apex_string.split_numbers(',
'                                p_str => case when :REQUEST = ''DELETE'' then',
'                                             null',
'                                         else',
'                                             :P10042_ROLE_IDS',
'                                         end,',
'                                p_sep => '':'') ) then',
'    return false;',
'else',
'    return true;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'You cannot remove administrator role from yourself.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884543224439087510)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16884543224439087510
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884542414698087509)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_region_id=>wwv_flow_imp.id(16884536303869087502)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Manage User Access'
,p_static_id=>'initialize-form-manage-user-access'
,p_internal_uid=>16884542414698087509
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884542898769087510)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16884536303869087502)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Manage User Access'
,p_static_id=>'process-form-manage-user-access'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'N',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'N',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16884542898769087510
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10043
begin
wwv_flow_imp_page.create_page(
 p_id=>10043
,p_name=>'Add Multiple Users - Step 1'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-1'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884543667090087510)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884543759943087510)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884545801452087512)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884543667090087510)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884546344387087513)
,p_button_id=>wwv_flow_imp.id(16884545801452087512)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884543830155087510)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884543667090087510)
,p_button_name=>'NEXT'
,p_static_id=>'next'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--iconRight'
,p_button_template_id=>2086257187394300437
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Next'
,p_button_position=>'NEXT'
,p_icon_css_classes=>'fa-chevron-right'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(16884546890853087513)
,p_branch_action=>'f?p=&APP_ID.:10044:&APP_SESSION.::&DEBUG.:RP,10044::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(16884543830155087510)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884547635882087514)
,p_name=>'P10043_PRELIM_USERS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884543759943087510)
,p_prompt=>'Usernames'
,p_placeholder=>'Enter usernames here'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>80
,p_cMaxlength=>4000
,p_cHeight=>5
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_inline_help_text=>'Enter usernames separated by commas, semicolons, or whitespace. Existing or duplicate usernames will automatically be ignored.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884547239302087513)
,p_name=>'P10043_ROLE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884543759943087510)
,p_prompt=>'Roles'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'ACCESS_ROLES'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884548099571087514)
,p_name=>'P10043_USERNAME_FORMAT'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16884543759943087510)
,p_prompt=>'Username Format'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_CHECKBOX'
,p_named_lov=>'EMAIL_USERNAME_FORMAT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1')).to_clob
,p_multi_value_type=>'SEPARATED'
,p_multi_value_separator=>':'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884549159551087516)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Create Collections'
,p_static_id=>'create-collections'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_line      varchar2(32767);',
'    l_emails    apex_t_varchar2;',
'    l_username  varchar2(4000);',
'    l_at        number;',
'    l_dot       number;',
'    l_valid     boolean := true;',
'    l_domain    varchar2(4000);',
'begin',
'    -- create collections',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.create_or_truncate_collection(''ACL_BULK_USER_VALID'');',
'',
'    -- replace delimiting characters with commas',
'    l_line := :P10043_PRELIM_USERS;',
'    l_line := replace(l_line, chr(10), '' '');',
'    l_line := replace(l_line, chr(13), '' '');',
'    l_line := replace(l_line, chr(9),  '' '');',
'    l_line := replace(l_line, ''<'', '' '');',
'    l_line := replace(l_line, ''>'', '' '');',
'    l_line := replace(l_line, '';'', '' '');',
'    l_line := replace(l_line, '':'', '' '');',
'    l_line := replace(l_line, ''('', '' '');',
'    l_line := replace(l_line, '')'', '' '');',
'    l_line := replace(l_line, '' '', '','');',
'',
'    -- get one comma separated line of emails',
'    for j in 1 .. 1000 loop',
'        if instr(l_line, '',,'') > 0 then',
'            l_line := replace(l_line, '',,'', '','');',
'        else',
'            exit;',
'        end if;',
'    end loop;',
'',
'    -- get an array of emails',
'    l_emails := apex_string.split(l_line, '','');',
'',
'    -- add emails to a collection',
'    l_username := null;',
'    l_domain   := null;',
'    l_at       := 0;',
'    l_dot      := 0;',
'    for j in 1..l_emails.count loop',
'        l_valid    := true;',
'        l_username := upper(trim(l_emails(j)));',
'        l_username := trim(both ''.'' from l_username);',
'        l_username := replace(l_username, '' '', null);',
'        l_username := replace(l_username, chr(10), null);',
'        l_username := replace(l_username, chr(9), null);',
'        l_username := replace(l_username, chr(13), null);',
'        l_username := replace(l_username, chr(49824), null);',
'',
'        if l_username is not null then',
'            if nvl(:P10043_USERNAME_FORMAT,''x'') = ''EMAIL'' then',
'              -- Validate',
'              l_at     := instr(nvl(l_username, ''x''), ''@'');',
'              l_domain := substr(l_username, l_at+1);',
'              l_dot    := instr(l_domain, ''.'');',
'              if l_at < 2 then',
'                  -- invalid email',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_AT_SIGN''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'',
'              if l_dot = 0 and l_valid then',
'                  apex_collection.add_member(',
'                      p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                      p_c001            => l_username,',
'                      p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.MISSING_DOT''));',
'                  commit;',
'                  l_valid := false;',
'              end if;',
'            end if;',
'',
'            if l_valid and length(l_username) > 255 then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.USERNAME_TOO_LONG''));',
'                commit;',
'                l_valid := false;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select user_name username',
'                             from APEX_APPL_ACL_USERS',
'                            where user_name = l_username and application_id = :APP_ID)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.ALREADY_IN_ACL''));',
'                    commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                for c1 in (select c001',
'                             from apex_collections',
'                            where collection_name = ''ACL_BULK_USER_VALID''',
'                              and c001            = l_username)',
'                loop',
'                    apex_collection.add_member(',
'                        p_collection_name => ''ACL_BULK_USER_INVALID'',',
'                        p_c001            => l_username,',
'                        p_c002            => apex_lang.message(''APEX.FEATURE.ACL.BULK_USER.DUPLICATE_USER''));',
'                        commit;',
'                    l_valid := false;',
'                    exit;',
'                end loop;',
'            end if;',
'',
'            if l_valid then',
'                apex_collection.add_member(',
'                    p_collection_name => ''ACL_BULK_USER_VALID'',',
'                    p_c001            => l_username,',
'                    p_c002            => null,',
'                    p_c003            => :P10043_ROLE);',
'                    commit;',
'            end if;',
'',
'        end if;',
'        l_username := null;',
'    end loop;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(16884543830155087510)
,p_internal_uid=>16884549159551087516
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10044
begin
wwv_flow_imp_page.create_page(
 p_id=>10044
,p_name=>'Add Multiple Users - Step 2'
,p_alias=>'ADD-MULTIPLE-USERS-STEP-2'
,p_page_mode=>'MODAL'
,p_step_title=>'Add Multiple Users'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.a-ListView-item .fa {',
'  color: var(--ut-component-text-muted-color);',
'}',
'',
'.a-ListView-item .u-success-text {',
'  color: var(--ut-palette-success) !important;',
'}'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884331954436086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_deep_linking=>'N'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884543921305087510)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16884544225634087510)
,p_name=>'Exceptions'
,p_static_id=>'exceptions'
,p_parent_plug_id=>wwv_flow_imp.id(16884544053178087510)
,p_template=>2667762537863948531
,p_display_sequence=>60
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:is-collapsed:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select c001 username, c002 reason',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID''',
'order by 1'))
,p_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_INVALID'''))
,p_display_condition_type=>'EXISTS'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>10000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No data found.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884551483841087522)
,p_query_column_id=>2
,p_column_alias=>'REASON'
,p_column_display_sequence=>2
,p_column_heading=>'Reason'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16884551093505087521)
,p_query_column_id=>1
,p_column_alias=>'USERNAME'
,p_column_display_sequence=>1
,p_column_heading=>'Username'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884544423349087510)
,p_plug_name=>'Hidden Items'
,p_static_id=>'hidden-items'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884554343300087527)
,p_plug_name=>'No Valid Users Exist - Page Info'
,p_static_id=>'no-valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'<p>No valid new users found</p>'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884544302162087510)
,p_plug_name=>'&P10044_VALID_COUNT. Users to Add'
,p_static_id=>'p10044-valid-count-users-to-add'
,p_parent_plug_id=>wwv_flow_imp.id(16884544053178087510)
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--staticRowColors:t-Report--rowHighlightOff'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>50
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select distinct c001 username',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID''',
'order by 1'))
,p_plug_source_type=>'NATIVE_JQM_LIST_VIEW'
,p_plug_query_num_rows=>10000
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'list_view_features', 'ADVANCED_FORMATTING',
  'text_formatting', '&USERNAME!HTML.')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884553678851087525)
,p_plug_name=>'Valid Users Exist - Page Info'
,p_static_id=>'valid-users-exist-page-info'
,p_region_template_options=>'#DEFAULT#:margin-bottom-sm'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'return ''<p>'' ||',
'       apex_lang.message (',
'           ''APEX.FEATURE.ACL.BULK_USER.CREATE_CONFIRM'',',
'           apex_escape.html(:P10044_VALID_COUNT),',
'           apex_escape.html(:P10044_ROLE)',
'       ) ||',
'       ''</p>'';'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884544053178087510)
,p_plug_name=>'Wizard Container'
,p_static_id=>'wizard-container'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884555453050087528)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884543921305087510)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'PREVIOUS'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884555924023087528)
,p_button_id=>wwv_flow_imp.id(16884555453050087528)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884555096586087528)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884543921305087510)
,p_button_name=>'PREVIOUS'
,p_static_id=>'previous'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_URL'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Previous'
,p_button_position=>'PREVIOUS'
,p_button_redirect_url=>'javascript:history.back();'
,p_icon_css_classes=>'fa-chevron-left'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884544525811087510)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16884543921305087510)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add Users'
,p_button_position=>'NEXT'
,p_button_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_button_condition_type=>'EXISTS'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884557269344087530)
,p_name=>'P10044_INVALID_COUNT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884544423349087510)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884556407251087529)
,p_name=>'P10044_ROLE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884544423349087510)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select LISTAGG( role_name, '', '')',
'         WITHIN GROUP (ORDER BY role_name) role_name',
'from APEX_APPL_ACL_ROLES',
'where application_id = :APP_ID',
'and instr(:P10043_ROLE, role_id, 1) > 0'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884556817878087529)
,p_name=>'P10044_VALID_COUNT'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884544423349087510)
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select count(*)',
'  from apex_collections',
' where collection_name = ''ACL_BULK_USER_VALID'''))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'I'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884557658850087530)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add Users to Access Control List'
,p_static_id=>'add-users-to-access-control-list'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    l_user_role_ids apex_application_global.vc_arr2;',
'begin',
'    for c in (  select distinct c001 as username, c003 as user_roles',
'                from   apex_collections',
'                where  collection_name = ''ACL_BULK_USER_VALID'' )',
'    loop',
'         l_user_role_ids := apex_util.string_to_table(c.user_roles);',
'         for i in 1..l_user_role_ids.count loop',
'             apex_acl.add_user_role(p_application_id => :APP_ID, p_user_name => c.username, p_role_id => l_user_role_ids(i));',
'         end loop;',
'    end loop;',
'',
'    apex_collection.delete_collection(''ACL_BULK_USER_INVALID'');',
'    apex_collection.delete_collection(''ACL_BULK_USER_VALID'');',
'    :P10043_PRELIM_USERS := null;',
'end;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(16884544525811087510)
,p_process_success_message=>'User(s) added.'
,p_internal_uid=>16884557658850087530
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884558096586087530)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16884558096586087530
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10050
begin
wwv_flow_imp_page.create_page(
 p_id=>10050
,p_name=>'Feedback'
,p_alias=>'FEEDBACK'
,p_page_mode=>'MODAL'
,p_step_title=>'Feedback'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'.feedback-positive, .feedback-negative, .feedback-neutral { padding: 8px; border-radius: 100%; background-color: white; margin: 4px; }',
'.feedback-positive { color: var(--ut-feedback-positive-text-color, var(--ut-palette-success)); }',
'.feedback-neutral { color: var(--ut-feedback-neutral-text-color, var(--ut-palette-warning)); }',
'.feedback-negative { color: var(--ut-feedback-negative-text-color, var(--ut-palette-danger)); }'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_dialog_width=>'480'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'17'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884558569622087531)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884558416723087531)
,p_plug_name=>'Form on Feedback'
,p_static_id=>'form-on-feedback'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884561646341087532)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884558569622087531)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'EDIT'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884562198134087533)
,p_button_id=>wwv_flow_imp.id(16884561646341087532)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884558697692087531)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884558569622087531)
,p_button_name=>'SUBMIT'
,p_static_id=>'submit'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--gapLeft'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Submit Feedback'
,p_button_position=>'CREATE'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(16884569038183087540)
,p_branch_action=>'f?p=&APP_ID.:10051:&APP_SESSION.::&DEBUG.:RP::'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884562641562087533)
,p_name=>'P10050_APPLICATION_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884558416723087531)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884565719057087537)
,p_name=>'P10050_FEEDBACK'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16884558416723087531)
,p_prompt=>'Feedback'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>64
,p_cMaxlength=>4000
,p_cHeight=>4
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884563081412087534)
,p_name=>'P10050_PAGE_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884558416723087531)
,p_use_cache_before_default=>'NO'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884563837895087534)
,p_name=>'P10050_RATING'
,p_item_sequence=>35
,p_item_plug_id=>wwv_flow_imp.id(16884558416723087531)
,p_prompt=>'Experience'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_named_lov=>'FEEDBACK_RATING'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_escape_on_http_output=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884563453993087534)
,p_name=>'P10050_USER_AGENT'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884558416723087531)
,p_use_cache_before_default=>'NO'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select sys.owa_util.get_cgi_env(''user-agent'') x',
'from sys.dual'))
,p_source_type=>'QUERY'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(16884568546504087540)
,p_validation_name=>'At least One Feedback Required'
,p_static_id=>'at-least-one-feedback-required'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'if :P10050_FEEDBACK is null and :P10050_RATING is null then',
'    return false;',
'else',
'    return true;',
'end if;'))
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_BOOLEAN'
,p_error_message=>'Please provide feedback or your experience.'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884566131504087538)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Submit Feedback'
,p_static_id=>'submit-feedback'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_UTIL',
  'package_method', 'SUBMIT_FEEDBACK',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(16884558697692087531)
,p_process_success_message=>'Feedback Submitted'
,p_internal_uid=>16884566131504087538
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884567166622087539)
,p_page_process_id=>wwv_flow_imp.id(16884566131504087538)
,p_page_id=>10050
,p_name=>'p_application_id'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'APP_ID'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884566643908087539)
,p_page_process_id=>wwv_flow_imp.id(16884566131504087538)
,p_page_id=>10050
,p_name=>'p_comment'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P10050_FEEDBACK'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884567682103087539)
,p_page_process_id=>wwv_flow_imp.id(16884566131504087538)
,p_page_id=>10050
,p_name=>'p_page_id'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P10050_PAGE_ID'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884568199842087540)
,p_page_process_id=>wwv_flow_imp.id(16884566131504087538)
,p_page_id=>10050
,p_name=>'p_rating'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>true
,p_display_sequence=>4
,p_value_type=>'ITEM'
,p_value=>'P10050_RATING'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10051
begin
wwv_flow_imp_page.create_page(
 p_id=>10051
,p_name=>'Feedback Submitted'
,p_alias=>'FEEDBACK-SUBMITTED'
,p_page_mode=>'MODAL'
,p_step_title=>'Feedback Submitted'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884559023912087531)
,p_plug_name=>'Feedback Submitted'
,p_static_id=>'feedback-submitted'
,p_icon_css_classes=>'fa-check-circle'
,p_region_template_options=>'#DEFAULT#:t-Alert--wizard:t-Alert--customIcons:t-Alert--success'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884558997789087531)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16884559023912087531)
,p_button_name=>'CLOSE'
,p_static_id=>'close'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Close'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_button_css_classes=>'w40p'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884570247823087542)
,p_button_id=>wwv_flow_imp.id(16884558997789087531)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10053
begin
wwv_flow_imp_page.create_page(
 p_id=>10053
,p_name=>'Manage Feedback'
,p_alias=>'MANAGE-FEEDBACK'
,p_page_mode=>'MODAL'
,p_step_title=>'Manage Feedback'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Color feedback rating icons */',
'.feedback-positive { color: var(--ut-feedback-positive-text-color, var(--ut-palette-success)); }',
'.feedback-neutral { color: var(--ut-feedback-neutral-text-color, var(--ut-palette-warning)); }',
'.feedback-negative { color: var(--ut-feedback-negative-text-color, var(--ut-palette-danger)); }'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#:ui-dialog--stretch:t-Dialog--noPadding'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>Feedback can be entered by end users from any normal page within the application.</p>',
'<p>This report shows the feedback entered, any response enter by administrators, and the status of the feedback.</p>',
'<p>Click the edit icon (yellow pencil) to enter a response or update the feedback status.</p>',
'<p><em><strong>Note:</strong> If feedback recipients have been defined then feedback submissions will also be emailed to the email addresses in the feedback recipients list.</em></p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884560387749087531)
,p_plug_name=>'Manage Feedback'
,p_static_id=>'manage-feedback'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--noBorders'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select feedback_id id,',
'    page_id||''. ''||page_name page_name,',
'    created_on created,',
'    lower(created_by) created_by,',
'    feedback,',
'    feedback_rating rating,',
'    case feedback_rating',
'      when 1 then ''fa-frown-o feedback-negative'' ',
'      when 2 then ''fa-emoji-neutral feedback-neutral''  ',
'      when 3 then ''fa-smile-o feedback-positive''',
'    end rating_icon,',
'    feedback_status status,',
'    public_response response,',
'    http_user_agent user_agent,',
'    updated_on updated,',
'    lower(updated_by) updated_by,',
'    page_id',
'from apex_team_feedback f',
'where application_id = :APP_ID'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16884582845968087554)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:10054:&APP_SESSION.::&DEBUG.:RP:P10054_ID:\#ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16884582845968087554
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884584987081087561)
,p_db_column_name=>'CREATED'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Filed'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884585320920087562)
,p_db_column_name=>'CREATED_BY'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Filed By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884585707694087563)
,p_db_column_name=>'FEEDBACK'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Feedback'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884584132876087558)
,p_db_column_name=>'ID'
,p_display_order=>0
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'ID'
,p_column_type=>'NUMBER'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884588901186087573)
,p_db_column_name=>'PAGE_ID'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Page'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884584568786087560)
,p_db_column_name=>'PAGE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Page'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884586132821087565)
,p_db_column_name=>'RATING'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Rating'
,p_column_html_expression=>'<span class="fa #RATING_ICON#" aria-hidden="true" title="#RATING#"></span>'
,p_column_type=>'NUMBER'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_column_alignment=>'CENTER'
,p_rpt_named_lov=>wwv_flow_imp.id(16884563900892087534)
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884586510433087566)
,p_db_column_name=>'RATING_ICON'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'RATING ICON'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884587349280087568)
,p_db_column_name=>'RESPONSE'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Response'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884586950587087567)
,p_db_column_name=>'STATUS'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Status'
,p_column_type=>'NUMBER'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16884575767976087547)
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884588162613087571)
,p_db_column_name=>'UPDATED'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Updated'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'SINCE'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884588518389087572)
,p_db_column_name=>'UPDATED_BY'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Updated By'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16884587736778087569)
,p_db_column_name=>'USER_AGENT'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'User Agent'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16884593517538087578)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'PAGE_NAME:CREATED:CREATED_BY:FEEDBACK:RATING:STATUS:RESPONSE:UPDATED:UPDATED_BY'
,p_sort_column_1=>'UPDATED'
,p_sort_direction_1=>'DESC'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884560233947087531)
,p_name=>'Refresh Report'
,p_static_id=>'refresh-report'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16884560387749087531)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884594501287087579)
,p_event_id=>wwv_flow_imp.id(16884560233947087531)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16884560387749087531)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10054
begin
wwv_flow_imp_page.create_page(
 p_id=>10054
,p_name=>'Feedback'
,p_alias=>'FEEDBACK1'
,p_page_mode=>'MODAL'
,p_step_title=>'Feedback'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Color feedback rating icons */',
'.feedback-positive { color: var(--ut-feedback-positive-text-color, var(--ut-palette-success)); }',
'.feedback-neutral { color: var(--ut-feedback-neutral-text-color, var(--ut-palette-warning)); }',
'.feedback-negative { color: var(--ut-feedback-negative-text-color, var(--ut-palette-danger)); }'))
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(16884335042677086765)
,p_required_patch=>wwv_flow_imp.id(16884332176201086759)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'17'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884559723046087531)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884559695963087531)
,p_plug_name=>'Form Items Region'
,p_static_id=>'form-items-region'
,p_region_template_options=>'#DEFAULT#:t-Form--stretchInputs'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884571954791087544)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884559723046087531)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'EDIT'
,p_button_execute_validations=>'N'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16884572476561087544)
,p_button_id=>wwv_flow_imp.id(16884571954791087544)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884560041945087531)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16884559723046087531)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'EDIT'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P10054_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884559800214087531)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16884559723046087531)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--gapLeft'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CREATE'
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884574836089087546)
,p_name=>'P10054_FEEDBACK'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_prompt=>'Feedback'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884575686785087547)
,p_name=>'P10054_FEEDBACK_STATUS'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_prompt=>'Status'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'FEEDBACK_STATUS'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884574020628087545)
,p_name=>'P10054_FILED'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_prompt=>'Filed'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884573227220087544)
,p_name=>'P10054_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884573688832087545)
,p_name=>'P10054_PAGE_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_prompt=>'Page'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884574495931087546)
,p_name=>'P10054_RATING_ICON'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_prompt=>'Rating'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_begin_on_new_line=>'N'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'format', 'HTML',
  'send_on_page_submit', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884575236542087547)
,p_name=>'P10054_RESPONSE'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_prompt=>'Response'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>64
,p_cMaxlength=>4000
,p_cHeight=>4
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154032Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154032Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884577876171087550)
,p_name=>'P10054_USER_AGENT'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(16884559695963087531)
,p_prompt=>'User Agent'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884581475054087553)
,p_process_sequence=>40
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(16884560041945087531)
,p_internal_uid=>16884581475054087553
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884581853884087553)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16884581853884087553
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884580518651087552)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Delete Feedback'
,p_static_id=>'delete-feedback'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_UTIL',
  'package_method', 'DELETE_FEEDBACK',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(16884560041945087531)
,p_process_success_message=>'Feedback Deleted'
,p_internal_uid=>16884580518651087552
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884581094780087553)
,p_page_process_id=>wwv_flow_imp.id(16884580518651087552)
,p_page_id=>10054
,p_name=>'p_feedback_id'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P10054_ID'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884578203162087551)
,p_process_sequence=>10
,p_process_point=>'AFTER_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Data'
,p_static_id=>'load-data'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for l_feedback in (',
'   select page_id,',
'          page_name,',
'          case feedback_rating',
'                when 1 then ''<span class="fa fa-frown-o feedback-negative" aria-hidden="true" title="Negative"></span>'' ',
'                when 2 then ''<span class="fa fa-emoji-neutral feedback-neutral" aria-hidden="true" title="Neutral"></span>''  ',
'                when 3 then ''<span class="fa fa-smile-o feedback-positive" aria-hidden="true" title="Positive"></span>'' ',
'                end rating_icon,',
'          lower(created_by) || '' - '' || apex_util.get_since(created_on) filed,',
'          feedback,',
'          public_response,',
'          feedback_status,',
'          http_user_agent',
'     from apex_team_feedback',
'    where feedback_id = :P10054_ID )',
'loop',
'   :P10054_PAGE_ID         := l_feedback.page_id||''. ''||l_feedback.page_name;',
'   :P10054_FILED           := l_feedback.filed;',
'   :P10054_RATING_ICON     := l_feedback.rating_icon;',
'   :P10054_FEEDBACK        := l_feedback.feedback;',
'   :P10054_RESPONSE        := l_feedback.public_response;',
'   :P10054_FEEDBACK_STATUS := l_feedback.feedback_status;',
'   :P10054_USER_AGENT      := l_feedback.http_user_agent;',
'end loop;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>16884578203162087551
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16884578657145087551)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Reply to Feedback'
,p_static_id=>'reply-to-feedback'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_UTIL',
  'package_method', 'REPLY_TO_FEEDBACK',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(16884559800214087531)
,p_process_success_message=>'Action Processed.'
,p_internal_uid=>16884578657145087551
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884579152820087551)
,p_page_process_id=>wwv_flow_imp.id(16884578657145087551)
,p_page_id=>10054
,p_name=>'p_feedback_id'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P10054_ID'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884580130545087552)
,p_page_process_id=>wwv_flow_imp.id(16884578657145087551)
,p_page_id=>10054
,p_name=>'p_public_response'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'ITEM'
,p_value=>'P10054_RESPONSE'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16884579630949087552)
,p_page_process_id=>wwv_flow_imp.id(16884578657145087551)
,p_page_id=>10054
,p_name=>'p_status'
,p_direction=>'IN'
,p_data_type=>'NUMBER'
,p_has_default=>true
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P10054_FEEDBACK_STATUS'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10060
begin
wwv_flow_imp_page.create_page(
 p_id=>10060
,p_name=>'About'
,p_alias=>'ABOUT'
,p_step_title=>'About'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884336742569086770)
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(16884332681191086759)
,p_protection_level=>'C'
,p_help_text=>'All application help text can be accessed from this page. The links in the "Documentation" region give a much more in-depth explanation of the application''s features and functionality.'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884595570117087581)
,p_plug_name=>'About Page'
,p_static_id=>'about-page'
,p_region_template_options=>'#DEFAULT#:t-ContentBlock--padded:t-ContentBlock--h1:t-ContentBlock--lightBG'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2325543309974442989
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>'Text about this application can be placed here.'
,p_plug_query_num_rows=>15
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_10061
begin
wwv_flow_imp_page.create_page(
 p_id=>10061
,p_name=>'Help'
,p_alias=>'HELP'
,p_page_mode=>'MODAL'
,p_step_title=>'Help'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2103835248774687739
,p_page_template_options=>'#DEFAULT#'
,p_required_patch=>wwv_flow_imp.id(16884332681191086759)
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'25'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884596291666087582)
,p_plug_name=>'Search Dialog'
,p_static_id=>'search-dialog'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_function_body_language=>'PLSQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'for l_page in ( select page_title,',
'                       help_text',
'                  from apex_application_pages',
'                 where application_id = :APP_ID',
'                   and page_id = :P10061_PAGE_ID )',
'loop',
'    if l_page.help_text is null then',
'        return ''No help is available for this page.'';',
'    else',
'        return case when substr(l_page.help_text, 1, 3) != ''<p>'' then ''<p>'' end ||',
'               apex_application.do_substitutions(l_page.help_text) ||',
'               case when substr(trim(l_page.help_text), -4) != ''</p>'' then ''</p>'' end;',
'    end if;',
'end loop;'))
,p_plug_source_type=>'NATIVE_DYNAMIC_CONTENT'
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884596642652087583)
,p_name=>'P10061_PAGE_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884596291666087582)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_lov_display_extra=>'NO'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_20000
begin
wwv_flow_imp_page.create_page(
 p_id=>20000
,p_name=>'Settings'
,p_alias=>'SETTINGS'
,p_page_mode=>'MODAL'
,p_step_title=>'Settings'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884619149326087619)
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:t-Dialog--noPadding:js-dialog-class-t-Drawer--pullOutEnd:js-dialog-class-t-Drawer--md'
,p_required_patch=>wwv_flow_imp.id(16884619678079087620)
,p_protection_level=>'C'
,p_help_text=>'This page contains a list of settings applicable to the current application user.'
,p_page_component_map=>'23'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884624371525087627)
,p_plug_name=>'&APP_USER.'
,p_static_id=>'app-user'
,p_region_template_options=>'#DEFAULT#:t-HeroRegion--hideIcon'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_plug_display_condition_type=>'NOT_EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884624741879087628)
,p_plug_name=>'&APP_USER.'
,p_static_id=>'app-user-2'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--styleB'
,p_plug_template=>2076152157930740558
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'APEX_WORKSPACE_APEX_USERS'
,p_query_where=>'user_name = :APP_USER and workspace_id = :WORKSPACE_ID'
,p_include_rowid_column=>false
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_plug_display_condition_type=>'EXISTS'
,p_plug_display_when_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select 1 ',
'  from apex_application_auth ',
' where application_id            = :APP_ID ',
'   and is_current_authentication = ''Y'' ',
'   and scheme_type_code          = ''NATIVE_APEX_ACCOUNTS'''))
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(16884625250372087629)
,p_region_id=>wwv_flow_imp.id(16884624741879087628)
,p_layout_type=>'ROW'
,p_card_css_classes=>'a-CardView--noUI'
,p_title_adv_formatting=>false
,p_title_column_name=>'USER_NAME'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'EMAIL'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'INITIALS'
,p_icon_class_column_name=>'EMAIL'
,p_icon_position=>'START'
,p_media_adv_formatting=>false
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884625724103087629)
,p_plug_name=>'Settings'
,p_static_id=>'settings'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-MediaList--showBadges:u-colors'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(16884623296296087625)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2071422514019082236
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/pages/page_20010
begin
wwv_flow_imp_page.create_page(
 p_id=>20010
,p_name=>'Push Notifications'
,p_alias=>'PUSH-NOTIFICATIONS'
,p_page_mode=>'MODAL'
,p_step_title=>'Settings - Push Notifications'
,p_warn_on_unsaved_changes=>'N'
,p_autocomplete_on_off=>'OFF'
,p_group_id=>wwv_flow_imp.id(16884619149326087619)
,p_javascript_code_onload=>'apex.pwa.initPushSubscriptionPage();'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_required_patch=>wwv_flow_imp.id(16884619352564087620)
,p_protection_level=>'C'
,p_help_text=>'This page contains the settings for controlling push notification subscription for the current user.'
,p_page_component_map=>'17'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_last_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884621067767087623)
,p_plug_name=>'Push Notifications'
,p_static_id=>'push-notifications'
,p_region_css_classes=>'a-pwaPush--subscriptionRegion'
,p_icon_css_classes=>'fa-bell-o'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--wizard:t-Alert--customIcons:t-Alert--info:t-Alert--removeHeading js-removeLandmark:t-Form--xlarge'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'BELOW'
,p_plug_source=>'Push notifications have to be enabled for each device you want to receive the notifications on. The first time you enable push notifications, you will have to grant permission to your browser. This setting can be changed at any time.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16884620653410087622)
,p_plug_name=>'Push Notifications Not Supported'
,p_static_id=>'push-notifications-not-supported'
,p_region_css_classes=>'a-pwaPush--subscriptionRegion--not-supported u-DisplayNone'
,p_icon_css_classes=>'fa-bell-slash-o'
,p_region_template_options=>'#DEFAULT#:t-Alert--colorBG:t-Alert--wizard:t-Alert--customIcons:t-Alert--warning:t-Alert--removeHeading js-removeLandmark:t-Form--xlarge'
,p_plug_template=>2044111091335791563
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'BELOW'
,p_plug_source=>'Push notifications are not currently supported in your browser.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16884620272106087621)
,p_button_sequence=>10
,p_button_name=>'BACK'
,p_static_id=>'back'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--link:t-Button--iconLeft'
,p_button_template_id=>2086257187394300437
,p_button_image_alt=>'Settings'
,p_button_redirect_url=>'f?p=&APP_ID.:20000:&APP_SESSION.::&DEBUG.:::'
,p_button_css_classes=>'t-Button--inlineLink'
,p_icon_css_classes=>'fa-chevron-left'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16884621521183087624)
,p_name=>'P20010_ENABLE_PUSH'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16884621067767087623)
,p_prompt=>'Enable push notifications on this device'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#:margin-top-sm'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16884621876365087624)
,p_name=>'Change P20010_ENABLE_PUSH'
,p_static_id=>'change-p20010-enable-push'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P20010_ENABLE_PUSH'
,p_condition_element=>'P20010_ENABLE_PUSH'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'Y'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884622236915087624)
,p_event_id=>wwv_flow_imp.id(16884621876365087624)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Subscribe to push notifications'
,p_static_id=>'subscribe-to-push-notifications'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.pwa.subscribePushNotifications();')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16884622784445087625)
,p_event_id=>wwv_flow_imp.id(16884621876365087624)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_name=>'Unsubscribe from push notifications'
,p_static_id=>'unsubscribe-from-push-notifications'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', 'apex.pwa.unsubscribePushNotifications();')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261124154033Z')
,p_updated_on=>wwv_flow_imp.dz('20261124154033Z')
,p_created_by=>'445146963@TVTC.EDU.SA'
,p_updated_by=>'445146963@TVTC.EDU.SA'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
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
