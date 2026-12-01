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
,p_release=>'26.2.2'
,p_default_workspace_id=>9945669643536124158
,p_default_application_id=>165651
,p_default_id_offset=>0
,p_default_owner=>'WKSP_PROYECTO2FBDGP6'
);
end;
/
 
prompt APPLICATION 165651 - Wheels Alpes
--
-- Application Export:
--   Application:     165651
--   Name:            Wheels Alpes
--   Date and Time:   17:12 Tuesday December 1, 2026
--   Exported By:     F.MEJIAL@UNIANDES.EDU.CO
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     32
--       Items:                   89
--       Validations:              1
--       Processes:               24
--       Regions:                 65
--       Buttons:                 28
--       Dynamic Actions:          1
--     Shared Components:
--       Logic:
--         Items:                  1
--         Processes:              1
--         Build Options:          1
--       Navigation:
--         Lists:                  2
--         Breadcrumbs:            1
--           Entries:             24
--       Security:
--         Authentication:         2
--         Authorization:          3
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   2
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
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
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_PROYECTO2FBDGP6')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'Wheels Alpes')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'WHEELS-ALPES')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'A53530165B604DB07CD1B868641C35378AEF6FE59814617E9A9F38E75E4F89FD'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(10005108465195708326)
,p_application_tab_set=>0
,p_logo_type=>'T'
,p_logo_text=>'Wheels Alpes'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'Wheels Alpes'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201022519Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461346220138
,p_version_scn=>'15864370347083'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(10004565494248282339)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(10004566268615282345)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004560182505282331)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004560442676282332)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004560765006282332)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004561095020282333)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004561398258282333)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004561613553282333)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004561938217282334)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004562223413282334)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004562574172282335)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004562881847282335)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004563108610282335)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004563474895282336)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004563791062282336)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(10004564027563282337)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(10004566268615282345)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10004579519595282400)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10004580139315282401)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(10004579519595282400)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10004580619522282402)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(10004579519595282400)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(10004565494248282339)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:5mIxJmUZygf9Alk3RBRE9yU1-FLOksh5A6ULA1MGrSc'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170131Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18561098939294960561)
,p_list_item_display_sequence=>230
,p_list_item_link_text=>'255'
,p_static_id=>'255'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
,p_created_on=>wwv_flow_imp.dz('20261129202948Z')
,p_updated_on=>wwv_flow_imp.dz('20261129202948Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10034656585731727482)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Actualizar estado de viaje.'
,p_static_id=>'actualizar-estado-de-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:50:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10006916171503454379)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'50'
,p_created_on=>wwv_flow_imp.dz('20261102020230Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021311Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10290892889139638159)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Buscar Viajes'
,p_static_id=>'buscar-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:90:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'90'
,p_created_on=>wwv_flow_imp.dz('20261102143703Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143703Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18548769564345999068)
,p_list_item_display_sequence=>210
,p_list_item_link_text=>'Calificar pasajero'
,p_static_id=>'calificar-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:240:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'240'
,p_created_on=>wwv_flow_imp.dz('20261129194517Z')
,p_updated_on=>wwv_flow_imp.dz('20261129194517Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10280502570529052987)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Crear Cuenta Pasajero'
,p_static_id=>'crear-cuenta-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:70:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'70'
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18447658594521330636)
,p_list_item_display_sequence=>170
,p_list_item_link_text=>unistr('Crear rese\00F1a')
,p_static_id=>unistr('crear-rese\00F1a')
,p_list_item_link_target=>'f?p=&APP_ID.:210:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'210'
,p_created_on=>wwv_flow_imp.dz('20261129150713Z')
,p_updated_on=>wwv_flow_imp.dz('20261129150713Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18463505321130670863)
,p_list_item_display_sequence=>190
,p_list_item_link_text=>unistr('Editar rese\00F1a')
,p_static_id=>unistr('editar-rese\00F1a')
,p_list_item_link_target=>'f?p=&APP_ID.:220:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'220'
,p_created_on=>wwv_flow_imp.dz('20261129160355Z')
,p_updated_on=>wwv_flow_imp.dz('20261129160355Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18561565450231966284)
,p_list_item_display_sequence=>240
,p_list_item_link_text=>unistr('Gestionar Rese\00F1a')
,p_static_id=>unistr('gestionar-rese\00F1a')
,p_list_item_link_target=>'f?p=&APP_ID.:255:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'255'
,p_created_on=>wwv_flow_imp.dz('20261129203045Z')
,p_updated_on=>wwv_flow_imp.dz('20261129203045Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10031563719019635069)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Gestionar solicitudes'
,p_static_id=>'gestionar-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10006916171503454379)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'40'
,p_created_on=>wwv_flow_imp.dz('20261102014706Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015935Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10036852149561179554)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_list_item_link_target=>'f?p=&APP_ID.:60:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10006916171503454379)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'60'
,p_created_on=>wwv_flow_imp.dz('20261102021357Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021617Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10004576848799282393)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10286366926484147617)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Mi Cuenta'
,p_static_id=>'mi-cuenta'
,p_list_item_link_target=>'f?p=&APP_ID.:80:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-forms'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'80'
,p_created_on=>wwv_flow_imp.dz('20261102141911Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141911Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18463054394054649694)
,p_list_item_display_sequence=>180
,p_list_item_link_text=>unistr('Mis rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_list_item_link_target=>'f?p=&APP_ID.:200:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'200'
,p_created_on=>wwv_flow_imp.dz('20261129160023Z')
,p_updated_on=>wwv_flow_imp.dz('20261129160023Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10300912045476844936)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Mis Solicitudes'
,p_static_id=>'mis-solicitudes'
,p_list_item_link_target=>'f?p=&APP_ID.:110:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'110'
,p_created_on=>wwv_flow_imp.dz('20261102151131Z')
,p_updated_on=>wwv_flow_imp.dz('20261102151131Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18858825607785341984)
,p_list_item_display_sequence=>270
,p_list_item_link_text=>'Perfil comparativo de conductores por universidad'
,p_static_id=>'perfil-comparativo-de-conductores-por-universidad'
,p_list_item_link_target=>'f?p=&APP_ID.:302:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'302'
,p_created_on=>wwv_flow_imp.dz('20261130170002Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170002Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10023908266479416395)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Publicar Viaje'
,p_static_id=>'publicar-viaje'
,p_list_item_link_target=>'f?p=&APP_ID.:30:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10006916171503454379)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'30'
,p_created_on=>wwv_flow_imp.dz('20261102011039Z')
,p_updated_on=>wwv_flow_imp.dz('20261102014524Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10019526545998712334)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Registrar vehiculo'
,p_static_id=>'registrar-vehiculo'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(10006916171503454379)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
,p_created_on=>wwv_flow_imp.dz('20261102005605Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010925Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18465799075538728922)
,p_list_item_display_sequence=>200
,p_list_item_link_text=>unistr('Rese\00F1as de un conductor')
,p_static_id=>unistr('rese\00F1as-de-un-conductor')
,p_list_item_link_target=>'f?p=&APP_ID.:230:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'230'
,p_created_on=>wwv_flow_imp.dz('20261129161336Z')
,p_updated_on=>wwv_flow_imp.dz('20261129161336Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18552138408051049098)
,p_list_item_display_sequence=>220
,p_list_item_link_text=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_list_item_link_target=>'f?p=&APP_ID.:250:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'250'
,p_created_on=>wwv_flow_imp.dz('20261129195337Z')
,p_updated_on=>wwv_flow_imp.dz('20261129195337Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10432071402790251843)
,p_list_item_display_sequence=>150
,p_list_item_link_text=>'RFA1 - Tablero de Conductores'
,p_static_id=>'rfa1-tablero-de-conductores'
,p_list_item_link_target=>'f?p=&APP_ID.:123:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'123'
,p_created_on=>wwv_flow_imp.dz('20261103003920Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003920Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18859024098549346977)
,p_list_item_display_sequence=>280
,p_list_item_link_text=>'RFA1 - Tablero de Reputacion de conductor'
,p_static_id=>'rfa1-tablero-de-reputacion-de-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:303:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'303'
,p_created_on=>wwv_flow_imp.dz('20261130170052Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170052Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10434604617617883298)
,p_list_item_display_sequence=>160
,p_list_item_link_text=>'RFA2 - Tablero de Pasajeros'
,p_static_id=>'rfa2-tablero-de-pasajeros'
,p_list_item_link_target=>'f?p=&APP_ID.:124:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'124'
,p_created_on=>wwv_flow_imp.dz('20261103004148Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18859090055654350885)
,p_list_item_display_sequence=>290
,p_list_item_link_text=>'RFA2 - Tablero de reputacion del pasajero'
,p_static_id=>'rfa2-tablero-de-reputacion-del-pasajero'
,p_list_item_link_target=>'f?p=&APP_ID.:304:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'304'
,p_created_on=>wwv_flow_imp.dz('20261130170131Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170131Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10404174716669541491)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'RFC1 - Demanda por localidad'
,p_static_id=>'rfc1-demanda-por-localidad'
,p_list_item_link_target=>'f?p=&APP_ID.:120:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'120'
,p_created_on=>wwv_flow_imp.dz('20261102205810Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205810Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18858716933702334772)
,p_list_item_display_sequence=>250
,p_list_item_link_text=>'RFC1 - Top 10 conductores'
,p_static_id=>'rfc1-top-10-conductores'
,p_list_item_link_target=>'f?p=&APP_ID.:300:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'300'
,p_created_on=>wwv_flow_imp.dz('20261130165850Z')
,p_updated_on=>wwv_flow_imp.dz('20261130165850Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(18859729126290644370)
,p_list_item_display_sequence=>260
,p_list_item_link_text=>'RFC2 - Evolucion de la reputacion de un conductor'
,p_static_id=>'rfc2-evolucion-de-la-reputacion-de-un-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:301:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'301'
,p_created_on=>wwv_flow_imp.dz('20261130165930Z')
,p_updated_on=>wwv_flow_imp.dz('20261130165930Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10409344809444813728)
,p_list_item_display_sequence=>130
,p_list_item_link_text=>'RFC2 - Ingresos por localidad'
,p_static_id=>'rfc2-ingresos-por-localidad'
,p_list_item_link_target=>'f?p=&APP_ID.:121:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'121'
,p_created_on=>wwv_flow_imp.dz('20261102214332Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214332Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10423159387595620989)
,p_list_item_display_sequence=>140
,p_list_item_link_text=>'RFC3 - Viajes por Conductor'
,p_static_id=>'rfc3-viajes-por-conductor'
,p_list_item_link_target=>'f?p=&APP_ID.:122:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'122'
,p_created_on=>wwv_flow_imp.dz('20261102225412Z')
,p_updated_on=>wwv_flow_imp.dz('20261102225412Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(10295088503859748256)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Solicitar Cupo'
,p_static_id=>'solicitar-cupo'
,p_list_item_link_target=>'f?p=&APP_ID.:100:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-file-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'100'
,p_created_on=>wwv_flow_imp.dz('20261102145524Z')
,p_updated_on=>wwv_flow_imp.dz('20261102145524Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000B0F494441547801EC9DDFAB5CD515C7F7448B24607F05928291D04A6369D3AB557C6A4B73F1E6A5A585D23F4194D27FA10F3779E8BF508A258F7D2C8596F6E5DE';
wwv_flow_imp.g_varchar2_table(2) := '7263B54F9AA8631415FC85113410050545D41CCFE74C563C77EE3967CE9CBDCE9C397BAD4BD69C7DF6CFB5BFEB337BEFB933737328F88F2B10A1800314219E370DC101720AA2147080A2E4F3C60E903310A5800314259F3776809C8128053A031435AA37';
wwv_flow_imp.g_varchar2_table(3) := '4E4601072899500E3311076818DD9319D5014A2694C34CC4011A46F7644675809209E53013718086D13D9951570FD002E9EE7B72F754D9362EFEF7D7D6ADACC702F9565E3C3840F7EFED9CD9D8DB3977DFDEEEDEC6DE6E967D1E5E295BC8B27F5AB7B21E';
wwv_flow_imp.g_varchar2_table(4) := '68845E18DAAD9C98B901070188890B3037C2642F84C97616C299E03F2D15986C875C33B42B031506F8592940020E13776034A33D034A60D2EC79515F2B0188E596C939388BC2A1513ED9466B34D7E86D511FBD03349B08CF9045AE78B9AE0280B4734EB7';
wwv_flow_imp.g_varchar2_table(5) := 'CF83BDF506906C5721DFAB83FF0CA4C0649BB326B1E8CB815E00C261FDEDAA2F09D2EE97B326B120267DCC541D201CC5E13E9CF53EBB2B404C884DF71EAA5BAA0394F99655ADF41AE4F6111B5580383067FEFB9C3540A5DA0562438CAA4BBBE5AA013473';
wwv_flow_imp.g_varchar2_table(6) := 'CC5F6D750BC32A5B4DF297F97AAFCED4000ABE7585F1FCE83DD155009AAD3EE391CF3D0D41EB40AD025058EFD527F8CF410532A5984503E4ABCFC1E08C2127CB5FEC68AC42D1008D412CF7B15A814C6115520048EF40563D4DCFED4B812C5F8562FB8E02';
wwv_flow_imp.g_varchar2_table(7) := '4863098C9D80B78F532036865100DD5020386EFADE3A5681D818460114EBBCB71F5E814998FC22C68B488026DB3183AF7B5B0BFEC59E833A03C437052C086C618E31B1EC0C9005617D8E8B157080166BE4351A14E80C50F6C5E4DE867EBDC888029D0132';
wwv_flow_imp.g_varchar2_table(8) := 'A28F8969C62C060E900944FA9BA403D487B686FA74801A82FDD9F5EB016BA862BEC801AA4100703ECF01C248D754339FED00552000308073FCDB4703469ABC8AAAE6B31CA039040005600067EBF4E98091268FB2B9EAE66F1DA012020002280003385244';
wwv_flow_imp.g_varchar2_table(9) := '9A3CCAA823F97E0DFEBFF50804800120DC030CD7B26D9C3C59DC5287BAC58D3F38403000108041FAEC4F1EE072C08EDD79679032EADEF8F8930375E233C6D7836F6179CC0022BF848D7BEE098042BACA2813883EBDFA7655157379E60162F521EAC0F3E3';
wwv_flow_imp.g_varchar2_table(10) := 'BB4E906C3420A22E95A42D69AB661A200090D5A70D3C020975E5506D7D2B330D90045F561401A4CD550ED540D8A67EAA75CC0244E06F7CF27171EE61455936C0B295D1077D2DDB3E95FA660192ADEBF8D7BF11AE7DF45127A3ADF5ADCC2440E51563E7D9';
wwv_flow_imp.g_varchar2_table(11) := 'CB21C6DE7BFF7AB19894FB2C3256FB30D868260192D5E70F3FFD59D0B0874E7E37B095C9996AB0680E30B0398064A5009CC77EF0C3A061BF7FA0FA978F03C473E5439A03485609C0D152FBC1FC5D7BFA1238495B315300010F5B0DAB8F7680AD6E63A600';
wwv_flow_imp.g_varchar2_table(12) := 'FA227FD9DE169C4BF9E1F8D1DD9D803DFEF24B0B9BC936666D153205901C9E9BB62F01E7917FFC3D3CFDD61B85FDF9FF4F85FB2F3C1E28AB2349B6B1BAF254F3CD00242BC3A2EDEB2F972F17D06CFDE874F8D32F7F55186900A08C6B9D8D711BAB9B4BDB';
wwv_flow_imp.g_varchar2_table(13) := '7C3300B511841586550760366F7EFE8776A4BF77EC3B0558D421AFCA641B5B66ABACEA674C79E6007AF0D8F1DAF85CBAF65E6DD9C3A7BE5F9435D5292AE40F1CD6F38B897F660092A0369D559AE07AE3830F1602D1D4F7C2C623AD6007A0255E81EDBE78';
wwv_flow_imp.g_varchar2_table(14) := '655F38DFFCF0C320794D07F07D8D8CDC9801887872C8E55A67AC2072C8FEE37FFE1D2E3C73A9B0BF3EF564D144CA8A9B9A07C6E0774D35C5C9659B02A84DF458610494D7AFBD1B30DA5DF8EDEF8AB73D48BB7DA5800980E4FCF3D089BBBE9A79430A889E';
wwv_flow_imp.g_varchar2_table(15) := '7BE4B180010E5756A78626B78A640C19F356416A899BF3310150CCCBEAB6E0DCD4D3DCC50440B71D3EB2F2C0C640BB72672306340150843E9D9B0E016D6767231A9A02E8E9ABEF4448E54DAB143005509500DA79D620350190BC91AA0D4B537F438CD9E4';
wwv_flow_imp.g_varchar2_table(16) := '4F5F65C903F4E9DB578BCF2B23206F94726D6BBC71DAE6B340E5FE640C7E99C8D8E5B214D3CB03342215082081E4AB3718AE0305D736C66782F82C509BBAE53A7C5191F1181B1FCA65A9A5930588C0114002C99F6B916F92F619C0F26AC5988C8D0FF8D2';
wwv_flow_imp.g_varchar2_table(17) := 'E7B843F69D2440048CC0114002591678D187C2CA75BBA6E59BAE8C8D0FF8824F5DFB5BE776C901C4E1958011380228E2F35564F2E48C22F99AD7AAED0E1F18179FF04D73BC75E82B298078FF493EF74CE0EA045EE61C54D7C77CBE6C5F9C7FE6CBF00588';
wwv_flow_imp.g_varchar2_table(18) := 'F00D1FE7CBC77C9F1440F20CAF0A22419273509FDB18DF9767AC7993B1C5C7F9F2B1DE270510DB04CF743983CC07856D6C3E4FEB5EB6AFBA31C8C7377CD41A731DFA592140FD4E57B686E3DFFA66E340AC4E9C8334B7B1A6EDABEC8CF826BE96CBC69A4E';
wwv_flow_imp.g_varchar2_table(19) := '06A0B6EF7ECBEAA4B98DC9EA237DD7C120DB5B5B5FEBFA59A7FC640012512548725F75D55C85DAAE3E557EA490971C406D82222B85C62AD476F569E3D718EB9804884069AC42D6571F74340B90AC42BCDFD5F5406D7DF5310D1093E76535D72E5BD9A3BB';
wwv_flow_imp.g_varchar2_table(20) := '3B342DFE379F2261F4610C2B502FA1D9BD7225C8DF37E465BD6C476D06A32E6DA84B1FF445DAA2990388BFC84AC009FCA1C347C2E153A78AB8B31DB5D9CA8087BA34A2EDED478F1620D2277D936FC94C014480F98BACC043E0EFB87BF65F1BDC71E2EE22';
wwv_flow_imp.g_varchar2_table(21) := 'E69C878A44CD0380093CB4A7DAD7728048D3277D3306F956CC0C402FBC73B5F873BE0496801378D2D8A123870379A4F94352AC3218F71869CE3C021875CBED4993475D20622CD216CC04400474FADA6B453C596D087871537A204F206095C1A498B49C79';
wwv_flow_imp.g_varchar2_table(22) := 'A8435D29932B799471CF588C493A754B1E200249400924F0B0DA90AE3220E05C433D4CEA90C628A38EE4CF5F29A31EF98CC9D8A453B66401E22CC2C19640CA61B9099E7290A987491E694CEE9BAED40334C6646C7C4819A4E400E20CF2B7FF3D519C7738';
wwv_flow_imp.g_varchar2_table(23) := 'D81248392C37055EBB8C31D9D2F00190C427ED7186EE2F1980F82A31B0948DED844076151900B0AEEDD9D2688F95FDC2D7AE7DAE5BBB640062EB0096B29117233800601A7D68FA15E38F76DB6400D216C6FB6BA78003D44E27AF55A340678026B765AFD4';
wwv_flow_imp.g_varchar2_table(24) := 'F4E9D98614E80C90218D929F6ACC62E00055E1E179AD1570805A4BE515AB14E80CD0F33FDF7AB5AA43CF1B9F0231B1EC0C10324D42B818FC67E40A64E7632610055016B2276206F7B6E357200AA0BCB1AF40236720368679FBEE0A3CB779D601EA2EDF5A';
wwv_flow_imp.g_varchar2_table(25) := 'B48C8D61144028E0E72054101BDB358B3AFF305B0580E29DC011B7712A100D104BA0AF42E30CFE74F3ECB958CFA301C28149F055081DC6653A3153018855685CE2B9B71AAB0F2AAA004447C157A1990CA378D4597D98AA1A4033A2F51CC339B73E14C8CE';
wwv_flow_imp.g_varchar2_table(26) := 'CF62A5D3B71A40B883637EA04689A56D250D880D31D21C4C15201CF303352AACA7F5111B758038501F0AD9E67A4A68D72B62426CB415500708077114875932B9771B4E0162402C88491F5EF402108EE2F0F39B5BF94A9445FFBA9CFEDCBA28909D2706C4';
wwv_flow_imp.g_varchar2_table(27) := 'A24BEB366D7A0348069F1DDA1C22D1637557DD575B757EF70E100303D174732B5F4D1D24F4E8CB72812FB25DA1F554E16D8A367EAE04207184494D6F81E430892E3157DA0A387D6F578C356F2B0548069FE6CF8E996D4D78C6CC7E8BED40893E8BAE0083';
wwv_flow_imp.g_varchar2_table(28) := '666837CD9F904380233E0E02900CCE9503DEB404D4E4F670AF58984C7E63DD440BB94E6F0233CD35433B341CD20607687EF27C43406C7AE6E17F5937D142AEF37A0D7DBF76000D2D888FBF9C020ED0727A79ED39051CA03941FC7639051CA0E5F44AA7B6';
wwv_flow_imp.g_varchar2_table(29) := 'D24C1C202521AD76E300598DBCD2BC1D202521AD76E300598DBCD2BC1D202521AD76E300598DBCD2BC1D202521ED74B37FA60ED07E3DFC6E49051CA02505F3EAFB15F8120000FFFFC30FBEB2000000064944415403008F302A7B8F8F4C0F000000004945';
wwv_flow_imp.g_varchar2_table(30) := '4E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10004567689093282348)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700000F14494441547801EC9DD1EF154715C737A8692001B5289840F3D39234462969C13E591F4CE0459F8C7F02A131FE0B3EFB2F1843C3631F9B3EE90B244D6B7DAAA0';
wwv_flow_imp.g_varchar2_table(2) := 'A9687CA14AA08945E9439B40885A7B3F0B677BEEDEBBBF9DDD9DDDBBB3F325BFB9337366E6CC39DF39DFD973EF0F2E07CEBC79EDFF2AC220D7183850E88F10C818011120E3C397EB452102280AB2464004C8FAF8E57CC604D0E10B01A5408A81CC11D013';
wwv_flow_imp.g_varchar2_table(3) := '20F300C8DD7D1120F708C8DC7F1120F300C8DD7D1120C70890CF1502224005851A39222002E478EAF2B9424004A8A05023470444801C4F5D3E5708880015146AE48040DD4711A08E88FA592120026475DC72B68E8008504744FDAC101001B23A6E395B47';
wwv_flow_imp.g_varchar2_table(4) := '4004A823A27E5608644480ACCE55CE062220020402A569CB44400458E6B9CAAB4004448040A0346D99088800CB3C577915888008100854D2D3647C2302224023341AC8010111208753968F8D0888008DD06820070444801C4E593E362220023442A38125';
wwv_flow_imp.g_varchar2_table(5) := '20D0E68308D08690C6178D8008B0E8E395736D0888006D08697CD10888008B3E5E39D7868008D08690C6178DC08209B0E8739373911010012201293569222002A4796EB23A120222402420A5264D04448034CF4D56474240048804E4ACD4C89860044480';
wwv_flow_imp.g_varchar2_table(6) := '60A83471890888004B3C55F9148C8008100C95262E1101116089A72A9F8211100182A1D2C41410E86AA308D015B148F33F7DF0B07874E76E596847522B351D1110013A0216633A01FFE8EE9DE2D3870FCA52B6578488A15B3ABA21200274C36BF06C0BFE';
wwv_flow_imp.g_varchar2_table(7) := 'BA2291A08EC8347D11601A9CCB5D9A82BF1C5CBD88042B1026FE110126027C5BF05F78F16C41F12688041E8DF1DB0B22C0F860F5DDE13FF7EF1704B65F4FE01F3B7CB8A0D0F663CC85305EA6F638088800E3E05A692590FFBB22402558350878027FD52C';
wwv_flow_imp.g_varchar2_table(8) := '7F68232B3B4F5E448227408C5C890023034C20FB2DCE9C3A55DEFA5E467B1B09787230A6321E0222C078D8969FF17BF504FFF3274E7AD15A1B1230C7847C4CCAEF0AACAF3A3E0222407C4C4B8DDCDE0470D959BD10D8FB05FF6A4AF9C31CE6969DD50B3A';
wwv_flow_imp.g_varchar2_table(9) := 'D0B56AEA6704044480114025607DDE4F4013D8A15B319735361F5DE8B4FE462D416F044480DED06D5F48A012B0364A2013D0D60FAD59C35A9B8F4EDE505B5F751C0444803838565A0854EB1C7FFA6841205BBF6BCD5A74D83AC8656DD571101001E2E058';
wwv_flow_imp.g_varchar2_table(10) := '6AA907E899BDBD523EE4C5EBE0FD80DE140F417373AD08B089492F09C1EF6F7FD2173ED5E9A5CC2D4207BA4C0409940A191AC36B11603886A5061FFCA42DA42FE540841774A1D354D57FB760F21CEBA13E8B0043115CADE7F65F55D58F4F5B2AE1C0465D';
wwv_flow_imp.g_varchar2_table(11) := 'A752A181803E592E023C01A26F45F0FBDB9F7485B4A5AFBEA675E844B78D2B15322486D522C030FC8A7AF093AE0C54D9B81CDD3E15827C8D9335108480081004D3F649F5002440B7CF8C27F5A9909E02C3711501066058BFFD07A80A5E5A4F85F4863818';
wwv_flow_imp.g_varchar2_table(12) := 'BAAD131326C0567F2613D66FFFF76EDD2A5E7BFBAD490A7B7947EBB6F831B5F7474004D81F9FC6517FFB374E9A68604EB64CE472B46D44801E50CEF1C6D52FC77A1CE46A8908B002A1EB8FBF717FFEFD978B3F5D7C6527E5CA4F7E5A993E475256C6CDB8';
wwv_flow_imp.g_varchar2_table(13) := '2102743C9C7AA0BDF2EDEF74D4106FFAB9A78F56CAF489500545A78608D009AEF5C9DCFEEB92897A6E1B6F439D9C6E9A9A0D0888000DC034897DFAB3CBDBDFEC3B77ECB835CB6F99D37B810A8EA086081004D3E349FE86F537EFE3D1DDBC9206BDB4F7AD';
wwv_flow_imp.g_varchar2_table(14) := '6A736F632554A3110111A0119ACD017FFB6F8EEE4EF2B3B36777B779E23B8B008107584F2D86A43F97FFF6D7E2D2B5ABC50B572E978536B2405336A6F11430A1DE0C1B1261B508108653F1BF870FAA997DD39FEB1FDD2F03FE57BF7FA778F7F6DF2B7DB4';
wwv_flow_imp.g_varchar2_table(15) := '914188BE44F06950A578818DD82E89008188D69F0081CBAA6904F6C5375EAFFA4D0D88C0DCA6F126B94F83F43EA009A54DB908B089C95609A9850D744D7FB8F9096C5BFFECB16F14975EFE41F1CB1FFDB82CE7BF7BBA4066E3CC658DF543EA7A1A14B246';
wwv_flow_imp.g_varchar2_table(16) := '738A42040888027FA3F649357E7DE346B50BC17EF17BE78A6F1E3952C97EB8B75720F324F06BAA892D0D6FDBD02756CB568B1916013A1EE54B274F745C51ACE5FB047B9302486063BC2FE8FA14F0B679D29A4ED59B0888009B986C48FC6DEA7FF1B43171';
wwv_flow_imp.g_varchar2_table(17) := '8BC0E7F3DCFE5BA6AC89FC53606D20A0D3D5B600958B9F9210017677163EFFF7B9F618163DFBF5AF556AAFDFFBB06A776D789BBBAECD69BE0830F269FB5BF9FD7FFD7BD4DDEAE4F44FAE51374E58B908D072783E88FC9BCC96655B87DFBFF7CFAD722FBC';
wwv_flow_imp.g_varchar2_table(18) := 'F6979B55B7EBA74D2C1C6A233A722A2240CB69FB5F80F937992DCBAA616E651F9457FE70BD1AAB37DEBC7DBB12F93595B063C3DBDE716936D34580098EDAFF928AA70024F0C1FE8F8F3F2E90F9DBDFAFE962A25FE79F5E5D74E434570468396D1F443E9F';
wwv_flow_imp.g_varchar2_table(19) := '6F59B636CC53C0FFF5094840B0FFE2B7BF2928AFBEF3BB02992D622E6BAC5FA8311A0222C068D0AE2B269F27B0D7A59B3DFE99237337472419030111600C541B7412D8FCFB6188E0737CDAC818D3CDDF00DE486211602460F7530B115E3D7FA1FA87F4B4';
wwv_flow_imp.g_varchar2_table(20) := '91EDB74663E3202002B4E0EA7FA194C2EDEC6DF4B6B7B899EDB00890EDD1A7E1F8D8568A0063232CFDB346400498F5F1C8B8B11110015A103E70F05035A3EB5F4FAE164ED8F0367ADB273421A9AD4480A48E4BC6C6464004888DA8F42585C08C0990148E';
wwv_flow_imp.g_varchar2_table(21) := 'B33176C8BF21988D13131A2202B4807DE0D0C16A8682AB8262310D11609FA3E4DFD5FA6F837BF7EE07FBCC9EDF10BF08C387F959361F8B448086B320707CF0374C9B9DB84E527CC097D9193A138344802D0741C01038F521BEA9A12E1BD2BF74ED6AF915';
wwv_flow_imp.g_varchar2_table(22) := '89FEA3CB21FA58BBCD467CC127C655D6111001D6F128081402C6C4FE3FA746162B58F9B608829582DEB512A9E36DC7277C8BA47A316A44007794040881622202E8F913278BE3EE7F62B1B19875AC37D790CAECC2666CC70793E11B3E5A5FB5BE19AE8A01';
wwv_flow_imp.g_varchar2_table(23) := '0283003101814300D13FFED5AF5095A5CF37B6950B277E319BF1015F6C7B7CC457EBE75EEB09B08A000282C05835CB1F0286C0293BAB97E347BEBC7A9DFF8F7F03EC6DC6177C320FF0159FAD9F739D3D01080402C28280402160AC4F7DECF061AAB28C99';
wwv_flow_imp.g_varchar2_table(24) := 'B3971B0C78F1B6799B51894FF8469B82CFF84E3BE7923501080002C10280002150ACEF6B726AEBC77A236CFA62D4F5FC7F9B4E7CC3471BC37730B0FE1CEAA96DC896001C3C01608013180488F5F7ABE7FE3EC0F2FF6D3EE023BEDA1818F86FBE30792E75';
wwv_flow_imp.g_varchar2_table(25) := 'B604E0E0ED90B9DD090CEB6FABCFECED55629F6A54C21D37F83F05CC84365F18C7679BCF6560EDDCEA2C09503FF0F3A74FB79E3B39B50F9A39A54121E94FDD41EF337F6522D7A7409604F0B7BF4F07EA4152EFFBA7C05CD3A0FDD29F0D7F4E9DAA448FEE';
wwv_flow_imp.g_varchar2_table(26) := 'DEA9DA3935B22340FDA6231DE873E0734A83BAA43FDE577CF74FB53A367EEE52DB3322C03410FB2F8CED72FB63DD1CD3209FFE74F5079F7CA9A7867E6CA9EDEC0830F4969B5B1AE46FFF3E41EAFDE9B33EF535D911C01F98FF6DA997EFD7F64F01D2A05D';
wwv_flow_imp.g_varchar2_table(27) := 'BE19F6B73F3693D250AB8423901D01F8C4C3E02198ADDDA5F6B7E65CDE0CF74D7F3C061E9B2E78A43C373B02C4382C1F34BB7A0A70FBFBF447B77FBF931501FAE156F81B77F053A0870DFE2FBE795B7AA8CA7A8908D0F3F8FD8D3BF55380DB9F3DCD746F';
wwv_flow_imp.g_varchar2_table(28) := '8BC9548721200284E1B475D68517CF56F2299F023EF5D1ED5F1D41AF8608D00BB6C78B782F60BF48E246E6667E3C32DEABDF83BD75FB0FC35A0418865FE13F11E2661EF3635174B38799DCE5AF3DD81AD5EB088800EB7874EEF9A7008BC74C85BC6E529F';
wwv_flow_imp.g_varchar2_table(29) := '25DCFE60B6CB22024440DFDFC463A542A43EE88E60AE543804440007469FE69F3FB85BBC77EBD6DA52D214D29535E1800EBAD0E955B0277B7B99DADD111001BA6356ADB876F3E646F0DBA04F574CD6B7F6BAFC77FE8B047D11FD7C9D08F03916C1AD7B9F';
wwv_flow_imp.g_varchar2_table(30) := '7C5210FC1F7E74BF5AF3C5A3478B83CF3D57588092AEF0CD6FD5849E8D7AEAF3D433270BF6327590005BACAFBA1B02224037BC0A82FFEA1F6F14F5E0FFD28A00A8B29A3624208069F729ACF5A9CF53279F29D5B0872701B6BCF6F65BA56DE504BD0423B0';
wwv_flow_imp.g_varchar2_table(31) := '430204DB389B89E4DC04BF37884024204DC6D7A923B33E014C205B3FB4660D6B6D3E3AD16D7DF644667D6A6CC346DA2A610888006138150416E9869FCE8D4C207A196D643E380964029AB1B6C21B5EE6B2C6E6A20B9DD6B71A1936589F1A1BB195B64A3B';
wwv_flow_imp.g_varchar2_table(32) := '0222403B461BC14F9E4FE0F91BB9AE86E0649EC909E817AE5C2EACD0DF3676F18DD70B3F860E74D9DC7A8D0DFEBD07E3220128841511A00527DE601250368D80E48D288167B2A69A79DCDE4DE36D72DBAB6D1EE3F5BDB0594F0290D9BF88000DF8F06697';
wwv_flow_imp.g_varchar2_table(33) := 'E0E70DA64D21980934EB87D4DCDEACA384CC27E8293C61FAEE65FB40027CB0BEEA4D0444804D4CCA4F537843590F7E8279CBF45611EB28A42A65597D5CEA0941DBE4043D25E409B36D63F6419F8DE1833E213234366B11A086096903C1EFC5041481E565';
wwv_flow_imp.g_varchar2_table(34) := '736E632B367B1BF109DFBC4C6DFDFF00650C90EE504817481B4AE19317521102EA4937990A9BB1DD1B8C6F9080E2E539B7B37E02901A50B81D29A40B160C9687F74D454CCF2E6B6C27B5C217B3031250F0DB8A8DE558674D80A603277D18928737E9F5F2';
wwv_flow_imp.g_varchar2_table(35) := '2F1C3CE4BBA3B6F1059F46DD2451E5D911605B2070435218236D207D98E23CD99332C57EECC1D3001F29DBFC6B926F9BDB5736B775D911C0028160B0C20D49618CB4618A43621FF6A44CB19FED818F14F3DDD7C86D5E2E757604C8E560E5671802224018';
wwv_flow_imp.g_varchar2_table(36) := '4E9AB550044480851EACDC0A43400408C349B3168AC08404582882722B69044480A48F4FC60F454004188AA0D6278D800890F4F1C9F8A10888004311D4FAA4111001A6383EED315B044480D91E8D0C9B020111600A94B5C76C111001667B34326C0A0444';
wwv_flow_imp.g_varchar2_table(37) := '802950D61EB345400498EDD12CC3B0B97B2102CCFD8464DFA8088800A3C22BE57347400498FB09C9BE51111001468557CAE78E800830F713927DA32230220146B55BCA85401404448028304A49AA088800A99E9CEC8E828008100546294915011120D593';
wwv_flow_imp.g_varchar2_table(38) := '93DD51101001A2C05853A26E32088800C91C950C1D030111600C54A53319044480648E4A868E8180083006AAD2990C02224032479586A1A9592902A47662B2372A0222405438A52C35044480D44E4CF646454004880AA794A586800890DA89C9DEA80844';
wwv_flow_imp.g_varchar2_table(39) := '244054BBA44C084C8280083009CCDA64AE088800733D19D935090222C024306B93B9222002CCF56464D7240888003160968E64111001923D3A191E03011120068AD2912C022240B24727C363202002C440513A9245400448F6E8E66178EA567C060000FF';
wwv_flow_imp.g_varchar2_table(40) := 'FF6E817BB000000006494441540300F468B8DBC4BF5FEA0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10004567958685282349)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC9D5DAF25C75586EB38A0C8966C628FE441F25843B0B0104C86C4265704E21133377085B8E4D27284F8131E5FF017108AE54B2E113F60064D';
wwv_flow_imp.g_varchar2_table(2) := '02E1CAD884C380905108962712B634364AA458168977FAE93DB5CF3AB5BBF7E9EEDD5D1F5DEFD159BBAAEB73AD77F57AABBA76CF99C79C7E848010A816011140B5AE97E142C0391180EE022150310222808A9D2FD3EB4600EB4500A020110295222002A8';
wwv_flow_imp.g_varchar2_table(3) := 'D4F1325B0880800800142442A052044400953A5E66D78D80B75E04E091502A042A44400450A1D365B210F00888003C124A8540850888002A74BA4CAE1B016BBD08C0A2A1BC10A80C011140650E97B942C0222002B068282F042A4340045099C3656EDD08';
wwv_flow_imp.g_varchar2_table(4) := '84D68B004244742D042A4240045091B365AA10081110018488E85A0854848008A02267CBD4BA11E8B25E04D0858ACA8440250888002A71B4CC14025D088800BA50519910A804011140258E96997523D067BD08A00F19950B810A101001F438F9ABF7EEBC';
wwv_flow_imp.g_varchar2_table(5) := 'D225D7EFDDB92DC917832E9F51D6E3E6EA8BAB25006E0A8460FE9D7B77EF79B97EEFEE06F9DC9DDCEB12E74E5E97E48B4197CF28C3A75ECE7CBD2532EE0357E94F35048093CF1C7F77C34D81B826A037CEBDE2C5E967F5089CF97A4B64DC079003F7070B';
wwv_flow_imp.g_varchar2_table(6) := '02B226100ED9B25A0220E071E4D6A9DB803F73FC214854572B02DC1FAE5910104B08DC4B6EA53FAB23009C45D0C3EAAE71E6D6A94E3F42603402DB7BE7E475EE2508810565F4209977580501F8A0C749386BEBB8CC91977A052270F23AF71844801468C0';
wwv_flow_imp.g_varchar2_table(7) := '9ECA4513800F7C05FD9E5F55B02802DBB30348005974AA2307BFA87B9104A0C0BFC8ADAA8F83C01911C4996FFE598A230018572BFEFC3782463C0681B34783634649D1B71802F0ABBE6B0EF69C7E844096084004776E67A95A8F5245108056FD1EEFA938';
wwv_flow_imp.g_varchar2_table(8) := '430420015E264B4F0443C0C99E00087EA755DFE9A734042082FC49206B0250F09776D34BDFF308E44F02D9128082FFFCADA4AB5211C89B04B22400057FA937BBF4EE46203E0974EBB15F9A1D0128F8F79DA49235209027096445000AFE35DCE8B2A11F81';
wwv_flow_imp.g_varchar2_table(9) := 'FC48202B02703AED77FA593B0227AFF34E4B2E56664300DBD53F1758A48710580E81CDC20BDD18CDB320806DF0F35EF518D5D556089489C0C6B957B6F77C7AFDB320009711233AFD08812808E4F128909C007261C2283ED72442C020B0C960E14B4A00DB';
wwv_flow_imp.g_varchar2_table(10) := 'E0D7D6DFDC13CA5684C0A6791498FB40702C7C490960ACB26A2F04D686C026F12E20190168F55FDBAD2C7BA620B049BC0B48460053C0521F21B0460436097701090940CFFE6BBC9965D3780436CD2E607CAFFD1E534A9210C076FB3F455DF51102EB4420';
wwv_flow_imp.g_varchar2_table(11) := 'D5616012027009B73C4E3F42204304368962223A01A462BA0C7D2E9584C00E814DF318902236A213C0E78DA13BAB951102426087C031B1B11B6464263A019CB8936F8ED451CD85401508A4888DE804C056A70A6FCA482130128114B111950074FA3FF28E';
wwv_flow_imp.g_varchar2_table(12) := '50F3EA10887D0E109500AAF3A60C16022311D84CF83660E414E79A47258014CF38E7ACD585101002E710884A001B7D03700E7C5D08811081D831128D00623FDB84C0EA5A08948240CC5889460029BEE32CC5E1D253084C45E0D87ED108E05845D55F08D4';
wwv_flow_imp.g_varchar2_table(13) := '8240CCC5321A01E800B096DB57761E8B40CC58894600C782A2FE424008CC8F403402887DBA393F541A5108E485C01CDA4423803994D51842A00604622E9622801AEE28D928047A1088420031BFD7ECB153C542A0280462C54C1402280A79292B040A4060';
wwv_flow_imp.g_varchar2_table(14) := '2E1545007321A9718440810888000A749A54160273212002980B498D23040A44400450A0D3A472DD08CC697D140288F96EF39CE0682C21900A8158311385005281A879FB11F8FF870FDDA7EFBDD70AF9FE96AA5933022280357BB7C73602FE670D01F86A';
wwv_flow_imp.g_varchar2_table(15) := 'F294F96BA5F5202002A8C7D7ADA5043A01DF5E980FCAA83345CA6688C0DC2A8900E64634E3F1087002BD4F45EA68D357AFF2F5212002589F4F3B2D22B009705B79EB6B2F39C496D186B6B64CF9F522200258AF6F779611D004F6AEA0C910F8CF3EF9A443';
wwv_flow_imp.g_varchar2_table(16) := 'C83745BB5FDAD26757A0CC6A111001ACD6B55BC30864027A7BE5DCE5672EB5AB3E81EFCBC88B043C1AF9A64B6826025802D54CC60C831FB56E5EBBD6AEFAE4AD40027FF607DF6C09C297431C9FFFF4537FA9748508880056E8544C22700960F25EC255DE';
wwv_flow_imp.g_varchar2_table(17) := '97DBF4FAD5ABF6D27DF6E003C758E70A75B11A044400AB71E5794358FD6D09C1CF2A6FCBBAF2B4A1ADAD0BC7B275CA978D8008A06CFF756AFFD9070FDCE79FFE745777FD85173AB7FDBB06410612A08F2F662CC6F4D74AE323B0D48C2280A5904D342EAB';
wwv_flow_imp.g_varchar2_table(18) := '3501EBA72790BFF2DC157F3938A50F7D7D07C6646C7FAD741D088800D6E1C7D60A02D43EF713C004725B39E183BE7C6BE0BB32B6CE033C1AEB484500EBF0636B0501DA661E7D10C08FB29313BE35B024C0A1E0E4C1D4313B044400D9B9649A42ACFEB667';
wwv_flow_imp.g_varchar2_table(19) := '789067EBC6E6F7BE1968CE18C68EA1F6D31158B2A708604974238D4DF0DBD59FAD3F0779734DCF588CE9C7D3798047A2FC540450BE0F5D18FC736CFD435818D33E0A30A7CE034294CABB160194E7B3731AB3FADB0202D55ECF990F1F05C2B9E79C4B63C5';
wwv_flow_imp.g_varchar2_table(20) := '4140041007E7456621005989FDE0769BEECBE64CBB1E05B40B9813E1FDB1962E11012C8DF082E3DBE0677BBEE4EAEFCD600EE6F2D79090CF2B2D0F011140793E6B350E03EFF2D35F6ACB637CD847011D08C6407CB9394400CB61BBE8C876F567EBCFCABC';
wwv_flow_imp.g_varchar2_table(21) := 'E88466701E05EC2EC0EA629A295B00022280029C14AA18AEFE1F7EF27FEEEEFDFB51E5229DC27A5D8F4720460F11400C94679E235C713FFCF8A14B21D62C74D281A045A48CBC08A00C3FEDB40C57FF5D4506999C75CB009E2C55100164E9967EA558697D';
wwv_flow_imp.g_varchar2_table(22) := 'EDD7AF7ED9FDC5EF7D23B9787D3810F479A56520200228C34FAD96E10AFBE6CD5BEE5BBFF95B49E5E5672FB7BAF90F3D0678248E4B63F51601C4427A86796C70B1F2CF30E4D143BCFCCC25C74EC40F1492942F579A270222803CFDB2A715C19FEB16FBCF';
wwv_flow_imp.g_varchar2_table(23) := '5F7A69A72F3AA2EBAE4099AC11100164ED9E33E57E6EFEC417A56CFD497310ED0272F0C2341D4400D3708BDECB1EFEE5B2FDB72084BB005BA7FC380462B61601C4447BE25CE173F55CABFF3B1F3F9CA8D17E377601B6548F01168D7CF322807C7DD3A9D9';
wwv_flow_imp.g_varchar2_table(24) := 'B1AB3F41FFDADD3BEEAB6F7DDBBDFA777FDBA6E429FBF67FFE47E79C430B75183814A97CDA8900F2F145AF2676FBDFDB684005014ED0BFFDFE0FF75A53F657FFF43D479BBDCA81057A0C18085446CD44001939A34B95702B3D75FBCF2A4F8077CD61CB68';
wwv_flow_imp.g_varchar2_table(25) := 'C36EC0964DCD87BA4F1DA7A67EB16D1501C4467CE47CF6F4DF6EB1C70C13AEEABFFEECAFBAD7BEF1FBEE2FFFE88F5BB9F9DBD71C657E4C7603611F5F7728E51CC0EA68753FD44F75E9101001A4C37ED0CC7615FDFA95E706F5B18D78E66755F76504FBAB';
wwv_flow_imp.g_varchar2_table(26) := 'BFFBB2FBB5A79EF245EEC6D5AB8E32EA7C217DE8EBAFA7A456F729FDD56779044400CB637CD40CBC58E307085FBBF5E587D2773EFAF05C35C17EAEC05C506777027FFDEEBBA6765856E700C370CAA5950820174F74E811AEA06CB13B9A1D2C7AFBC18F76';
wwv_flow_imp.g_varchar2_table(27) := 'F57685DF1506993F7CF13782927197A18EA10DE346ABAB750A6B450029501F38A77D86B6CFD603BBB7CD789E6F33CDC7979F7EBAF91CFE6BFB0EEFE5CEFDDB8031FDD4363E022280F8984F9A71CAF33F138D258E1F7EF209DD6693F025A6D906D640B320';
wwv_flow_imp.g_varchar2_table(28) := '20029805C66506997BFBFCF7EFFDD72845A7BE743495AC4629A7C6B32020029805C66506B107805367B08772FFFDD1FFBAFFF9F18F7B87A2EEEEBFDFEFAD1F5A610F2BE7B061E8BC25B74BA5BB082015F223E7B54135A62B8772F631E0CDEFFDA3BBF7FE';
wwv_flow_imp.g_varchar2_table(29) := 'FB7B4310FCE10E61EA4B47E1E073EF64C2F1753D1D0111C074EC16ED19060D813C7542BB0B600C567948C0CB5BFFFC8E8318D821508F4CDDFED3F7185DE92F89878008201ED6C9662220C3808604BCD8C04749DACEB5FA339E245F044400F9FA6656CD08';
wwv_flow_imp.g_varchar2_table(30) := '6802FBD0A03C2ABCF5277FDAFE8DC143ED86D431D690766AE35C4A0C440029D13F30F71CEF0084C34302DF7FF55BBBBF224C9022100381FFE6CD5B8EDD42D8EFD86B6BCBB163A9FFBC088800E6C5B388D12002848047C82F11F8458051B9922280CA6F00';
wwv_flow_imp.g_varchar2_table(31) := '995F3702228002FCAF176B0A70D2441553771301A4F6C080F9DF36FFA06740F32C9A88B4B270C3854A88002E84480DA6205022694DB1B3F43E2280D23D28FD85C0110888008E006FC9AE5F78FC892587D7D8192090830A22801CBCB0721D4466F93A5804';
wwv_flow_imp.g_varchar2_table(32) := '90AF6F769A4DFDC31CBB0112644AD439014CC9A71401247781141002E9101001A4C3FEE0CCE15FD239F62FF41E9C6CE6CA50D7D09699A72B72B85C941601E4E209A3C7671F3C7025FF218DF02F11630B36191395CD04011140268EF06A1028048CBFF669';
wwv_flow_imp.g_varchar2_table(33) := '1854BEFC9894951A39668CA17DB109DB86B657BB38088800E2E03C6816028440E96A3CF78B35FCCF3FFC3F818848A00BF13ACA440099F8390CFECBCF5C72B7BEF65214EDE6DE5DF0BF0A79C5AFBFF082C3167F0DC161ABBFAE31CDC966114006DE202008';
wwv_flow_imp.g_varchar2_table(34) := '0CAF0A0173F3DA357FD9A6A57EAD76F9A95F71D8824DAD21CD07B6627393D56F62044400891D402010105E0D028580E1FAD9279F24D949ACADFA6EC209191E2D6C376F0336619BAFC3666CF7D74AD320200248837B3B2B014020B417CD070142A034D9DD';
wwv_flow_imp.g_varchar2_table(35) := '2F65FE62CAFFD5E7FBA648ADEECC8F6DB60CDBC1803A491A0444006970777C374E00F8E9090C02C45FFBF4F2D35FF2D922527B58D9A53B3662AB37060C6A22016F772EA90820812708FE9F3D7CB89B99802030760526C333B4BF2CE11CC0EA6875F73690';
wwv_flow_imp.g_varchar2_table(36) := '622B369347200130212F898B8008202EDEEDCA3F34F851CD3F439347723E07E87BFE47EF5042120013914088D2F2D72280E5313E370337BA2F60152410FC755F4A3B5F57CA39005FFF799DFB526CB7B6596CFAFAA87C5E044400F3E27970B47085BB7EF5';
wwv_flow_imp.g_varchar2_table(37) := 'EAC1F6BED2B6B35B6C5F9F4B6ABFFF1FAA93B58D3E6B3E0FC0BEDC440410D123768563850CB7F77DAA84ED727C0C08B7FF5F79EE4A9F39E7CAB10D2C7C21E701E17F8BE6EB94CE8F8008607E4C3B470C57FFA101E207B35BE5DC1F036C407BFD0FA563B1';
wwv_flow_imp.g_varchar2_table(38) := '383496EAC62120021887D7E4D676551B1B204C6AB7CA3C06E4B60BB0DBFFBED37FECE8134B702159F6F551F9F10888008EC770D0086C6D0735EC69C456D906494EBB8070FB8FAE3D66F4165B823B16ABDE491256E43AB508208267ECEACF7453B7BC3648';
wwv_flow_imp.g_varchar2_table(39) := 'D80530560E6257FF29BB1B6C084923C48C3692F9111001CC8FE962231224761710AEBC8B4D7C60E05087A9E476600A552D888008604170FDD0F67FC7B501ECEBC7A4F6F55AFBDAED9831E66C3BC7EAEFF539161B3F8ED2E1088800866395454BBBC2F218';
wwv_flow_imp.g_varchar2_table(40) := '10AEC031950CE7B6BA1DAB8725CD63C74ADD3FE7F94500397BA74737BB52DA15B8A7F962C576EEA9CFFE8B29A781072120021804535E8D7885D66A14AEC4B66EA97C38E79CABFF523A6BDC7D044400FB98145162575C56E2D8EF0530A707CAEAE2CB9496';
wwv_flow_imp.g_varchar2_table(41) := '818008A00C3FED69C98A6B1F0562BE1760577F7440973D0555D02290FB870820770F1DD02F7C2F20C62E80E0B7ABBFFD56E280AAAACA14011140A68E19A256F85E007FE27B48BF63DAD8E067EBAFD5FF1834D3F71501A4F7C1511A842BF06B77EF1C35DE';
wwv_flow_imp.g_varchar2_table(42) := 'A1CEACFE87EA55571E022280F27CB6D3F8DF7EF4C09DFEE007BB6B32BC1BB0C4A300C16F57CAABE107000007E4494441547FE6626E74202FD947A084121140095EEAD091C023003BAA1C8F0273934018FC7E5E7440177FADB42C04440065F9ABD5F6EEFD';
wwv_flow_imp.g_varchar2_table(43) := 'FB7B2BFF2F5DBAD4D6F98F39BF15081F2BBE78E5793F4D9B8A045A188AFC100114E63682FFC38FCFFEA2F0638F3FE108C85F6E0880D49BC3A34018B8BE6E4CCAD69FB17C1F88E6B1271E6FE7646E5F0E09A09BBF565A0602228032FCE43EFAC94FDCDFFC';
wwv_flow_imp.g_varchar2_table(44) := 'C377DD5EF03F7FC5119098414A809247085C0298FC14A1AFDDFA333644C358CCF545E66E08886B04DDD0115DB9AE594AB15D045080A708A83BFFF2EE394D094602F05C61734180DA95990026909BAA51BFF4A1AFEFC47C8CEDAF7D8A0ED4F96B5274D5B9';
wwv_flow_imp.g_varchar2_table(45) := '0048E42F2280CC7D44201150564D02AE2B187D1B82B28B04086A2FF69F1293F7E5A43C3AD8E067DC43F351874EB4F3C22301BAFB6BA579222002C8D32FAD56041081D45E3CFA20D008B84797BD49D88680B6C2E381EF4CBEAF8E36F66C81EB2E613E74B3';
wwv_flow_imp.g_varchar2_table(46) := '75E88E0DB64CF9BC101001E4E58F9D361CA81140BB8226432012684DF6C25F9ED11F7FF14567770217760A1AD09739192BA8EABC4437DADB4A6CA88D04ACFDB9E74500197A88E0E740CDAB3636107D3F521E07589911C6F1429D175FE653DA12C8F41D1A';
wwv_flow_imp.g_varchar2_table(47) := 'FCBBB1F40D8187A288540490919B38ECE3147D2FF8396D6F026BAAAAACCC0801ED8520F7E311E4BE9C94B694F9FAB1297D190742F17DB109DBB0D197294D8F800820BD0F5A0D088CAEC33E02A96D50E007BA5BA2C1046CD4230148E4212280847E20E811';
wwv_flow_imp.g_varchar2_table(48) := 'B6FC04865585C06125B66525E6B1015BACEEFE5C0022C07E5B577ABE34FD4500913DE6B7C26C87097A8432AB060143E0D8B292F3D8824DD6064800C17EB040421C6C7BE597414004B00CAEE746FD82795BEE5C4570C13333876F044C5055FC2536F1AD44';
wwv_flow_imp.g_varchar2_table(49) := '4804C51B56B8012280080EE450AC6F1A821E21F079663ED4B66F8C29E5434969CAD887FA40049000D2D70E3C68D757AFF2F9101001CC87E5C19158FDDA20BFF27CFB0F69C8B765CD097FCCC0F74A4234CC8FC40E36E643981B018B73D260E2F52C292D51';
wwv_flow_imp.g_varchar2_table(50) := 'D72804D04CF29D12C1995B6782CECADCE3973A9EC5847CA976CCA977AC9869E699536D8D25048440490888004AF296741502332320029819500D572702A55A2D0228D573D25B08CC8080086006103584102815812804F0FD1BB7F42D40A97788F44E8240';
wwv_flow_imp.g_varchar2_table(51) := 'AC988942004910D4A442201202254F138D004E9CD32EC0E94708E485403402C8CB6C692304F24520E6622902C8F73E906642607104A211C0C66DBEBBB8359A400844466089E962C64A34026826D219C012778BC614024720D0C4E511BDD555080881D911';
wwv_flow_imp.g_varchar2_table(52) := '688232DA62D9CC35BBFE9D03C6FA5EB37372150A81821088192BD10800FC639E6E329F44082C89C01263C78E91A804B004601A5308AC0981980780E01695004EDCE60D2695080121900702510920E6B34D1EF04A0B21300E81D31BB76E8FEB715CEBA804';
wwv_flow_imp.g_varchar2_table(53) := '80AAB19F7198532204E6466089F152C4467402D8E885A025EE1D8DB9020452C446740268268CF61DE70AEE09995011022962A399332EC29C03A4D8EAC4B552B30981F108101BE37B1DD7233A01A0AEBE0D000549A9082CA3779A6FC89210400AA65BC669';
wwv_flow_imp.g_varchar2_table(54) := '1A5508CC8340ECD37FAF75120260723D068082440880409AD59F991312403AA3315C2204848073C90880C78013FD9930DD83852130BFBA9B37526DFFB125190130B90E0341412204D221909400B40B48E778CD9C030269577F10484A0028A05D0028486A';
wwv_flow_imp.g_varchar2_table(55) := '4420E5D6DFE39D9C00D80538FD2B41EF0FA5192330AF6A791C8227270040850975200812923A1048BFF5F73867410028A347015090D480000B5E2E766643007A14C8E596901ECB2290C7D6DFDB980D01A0D09619F30208BD2442601E04F2D9FA7B7BB222';
wwv_flow_imp.g_varchar2_table(56) := '009412098082647D08E417FC609C1D01A09448001424EB4120CFE007DF2C0900C54402A020291F817C831F6CB325009413098082243502D3E7CF3BF8B12B6B02404191002848CA4320FFE007D3EC0900252181D31B374FF4C62068487246A0B949BFF398';
wwv_flow_imp.g_varchar2_table(57) := 'DBDC388DFCE7BDA76252040178E3B6A0EA6B428F87D2DC10D8BCF1AF376EDED8BED3929B6EDDFA1445009800099C6A3700149208080C99A2B455DFDA541C0178E54FDB2D16BB01C4972A1502F110F0815FDAAA6F112A960030021240B66703220230912C';
wwv_flow_imp.g_varchar2_table(58) := '8FC01A02DFA354340178232081ADE8A0D063A2745E047CD09F368F9F25AFF8212AAB20006BD469F36870DA38899358760638CED62B2F048622B0BD77366F702FAD29E8ADFDAB23006F1C27B1A70D19E0B8D38610200364EB54DF4AA9103843807B0321E0';
wwv_flow_imp.g_varchar2_table(59) := 'B967B6F7CEADDBDC4B67ADD6955B2D01846E3A6DC800D93AF5E6094E8610109C8E847D74BD3E04F0B3177CCF7D809C368B04F706B2E6800F3D5A0D018486E3E453430A38FEB4B909BC70537409378D8403D73CA5CB679479BFE2672FA78DFFB90F90F0FE';
wwv_flow_imp.g_varchar2_table(60) := 'A8E5BA5A02B8C8C1DC145DC24D23B9753B570CBA7C46D945FE0EEB6BB91601D4E269D929043A1010017480A22221500B0222805A3C2D3B8540070222800E505454370235592F02A8C9DBB255080408880002407429046A4240045093B765AB1008101001';
wwv_flow_imp.g_varchar2_table(61) := '0480E8B26E046AB35E04509BC765AF10300888000C18CA0A81DA101001D4E671D92B040C0222000386B2752350A3F522801ABD2E9B85C0230444008F805022046A44400450A3D765B31078848008E011104AEA46A056EB4500B57A5E760B810601114003';
wwv_flow_imp.g_varchar2_table(62) := '827E8540AD0888006AF5BCEC16020D0222800604FDD68D40CDD68B006AF6BE6CAF1E011140F5B78000A819011140CDDE97EDD5232002A8FE16A81B80DAADFF05000000FFFF9D54E5480000000649444154030036E870978587321A0000000049454E44AE';
wwv_flow_imp.g_varchar2_table(63) := '426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10004568293105282349)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000001BE494441547801EC94CD4AC34010C7A7A9426DA9D6265541F1E352A5A0087D01C58B1E3DFA02BE8AAF208A176F9EBC78147D0069113FAAA2152AEDA142B4A868';
wwv_flow_imp.g_varchar2_table(2) := 'EB476BFF2B9BC682C9EEE65090046677767632F3DB4976B499C3FD462745A30E3F3E805F01BF029E2AF0619A04F1729395019038158BD1FCE898270825009E7C7A788406A2510248FDF54DA9104A00895088253B2D15098205A030CB8A3400122D8F4FD0';
wwv_flow_imp.g_varchar2_table(3) := 'F6DCC22FD95C5C22952A4803E084AB53294CB4769C6582453AAED36C2402554AA401D2468225C83C986456AB4C984171500030582A9C38D9BC052BC949B6C690367EF6A08B8A34C051B164C5C6A70088655050A400F0033AE5009C9B4FFBFBC200088CFB';
wwv_flow_imp.g_varchar2_table(4) := '5EEB6ABD82FF00C283620F3E32B7A1158D47F9631E8AF5131ACF606F1FD99372F78DCB1CDB874FBC51E766D75918204E0D160C9D6FF736CF74FB500B04AC256F5496C1411106B0C7B87B79269C98DBA0EFE5727C29354B03A0F55ED5DE9B0017B49ECD52';
wwv_flow_imp.g_varchar2_table(5) := 'E6BECCF44A386CB56519026180F263850EF237741D0C9216EEA16E5DA793AF4FDA2A14980E1BF676CECF08BEA2109AA8E393A153A5ADD52229C41E0360F0B5DB9C746100A7205EF67C00BF02FFBF026E37E41B0000FFFF4A5B3114000000064944415403';
wwv_flow_imp.g_varchar2_table(6) := '00D9DCE5414B7F27860000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10004567350951282348)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECDD4FAF74C95D1FF0D62411B2251B8C250F11634D8815142583053664035944319B6415E51DC4328A780B59E72D1064E41DB0888258251B3B';
wwv_flow_imp.g_varchar2_table(2) := '421058391E1021081139C49AB1145B1A138C34230B3CE17EEFF3F433FDF4EDEEAAEE3E7FAA4E7D46CFB9DD7D4E9DAAFA7DEAA8EB77FEDC3BAF7CFAB7BEF2FF2D0C1C038E01C78063C03130D631F0CACE7F040810204080C06002BB9D0460B82117300102';
wwv_flow_imp.g_varchar2_table(3) := '040810900038060810204080C0700209D8158028580810204080C060021280C1065CB80408102030BAC0B3F82500CF1CFC24408000010243094800861A6EC112204080C0E802FBF825007B09AF040810204060200109C040832D5402040810185DE083F8';
wwv_flow_imp.g_varchar2_table(4) := '25001F5878478000010204861190000C33D4022540800081D1050EE397001C6A784F8000010204061190000C32D0C22440800081D1055E8E5F02F0B2874F040810204060080109C010C32C4802040810185DE0387E09C0B188CF040810204060000109C0';
wwv_flow_imp.g_varchar2_table(5) := '00832C4402040810185DE069FC1280A726D6102040800081CD0B4800363FC4022440800081D1054EC52F0138A5621D0102040810D8B8800460E3032C3C02040810185DE074FC1280D32ED61220408000814D0B4800363DBC822340800081D105CEC52F01';
wwv_flow_imp.g_varchar2_table(6) := '3827633D0102040810D8B0800460C3832B3402040810185DE07CFC1280F336B6102040800081CD0A4800363BB4022340800081D1052EC52F01B8A4631B0102040810D8A8800460A3032B2C02040810185DE072FC1280CB3EB61220408000814D0A480036';
wwv_flow_imp.g_varchar2_table(7) := '39AC822240800081D1054AF14B004A42B61320408000810D0A48003638A8422240800081D105CAF14B00CA464A102040800081CD0948003637A4022240800081D1056AE29700D4282943800001020436262001D8D8800A87000102044617A88B5F0250E7';
wwv_flow_imp.g_varchar2_table(8) := 'A4140102040810D89480046053C3291802040810185DA0367E0940AD9472040810204060430212800D0DA65008102040607481FAF82500F5564A122040800081CD084800363394022140800081D105AE895F02708D96B2040810204060230212808D0CA4';
wwv_flow_imp.g_varchar2_table(9) := '3008102040607481EBE297005CE7A5340102040810D88480046013C3280802040810185DE0DAF82500D78A294F800001020436202001D8C0200A81000102044617B83E7E09C0F566F6204080000102DD0B4800BA1F420110204080C0E802B7C42F01B845';
wwv_flow_imp.g_varchar2_table(10) := 'CD3E0408102040A073010940E703A8FB0408102030BAC06DF14B006E73B3170102040810E85A4002D0F5F0E93C010204088C2E706BFC12805BE5EC4780000102043A169000743C78BA4E80000102A30BDC1EBF04E0763B7B1220408000816E052400DD0E';
wwv_flow_imp.g_varchar2_table(11) := '9D8E13204080C0E802F7C42F01B847CFBE0408102040A053010940A703A7DB0408102030BAC07DF14B00EEF3B3370102040810E8524002D0E5B0E934010204088C2E706FFC12807B05ED4F80000102043A149000743868BA4C80000102A30BDC1FBF04E0';
wwv_flow_imp.g_varchar2_table(12) := '7E4335102040800081EE042400DD0D990E13204080C0E80253C42F019842511D0408102040A0330109406703A6BB0408102030BAC034F14B00A671540B0102040810E84A4002D0D570E92C010204088C2E3055FC1280A924D54380000102043A12900074';
wwv_flow_imp.g_varchar2_table(13) := '3458BA4A80000102A30B4C17BF04603A4B351120408000816E042400DD0C958E12204080C0E80253C62F019852535D0408102040A0130109402703A59B0408102030BAC0B4F14B00A6F5541B0102040810E8424002D0C530E924010204088C2E3075FC12';
wwv_flow_imp.g_varchar2_table(14) := '80A945D54780000102043A109000743048BA4880000102A30B4C1FBF04607A5335122040800081E6052400CD0F910E12204080C0E80273C42F019843559D0408102040A071010940E303A47B0408102030BAC03CF14B00E671552B0102040810685A4002';
wwv_flow_imp.g_varchar2_table(15) := 'D0F4F0E81C010204088C2E3057FC1280B964D54B80000102041A169000343C38BA4680000102A30BCC17BF04603E5B3513204080008166052400CD0E8D8E11204080C0E80273C62F01985357DD0408102040A051010940A303A35B0408102030BAC0BCF1';
wwv_flow_imp.g_varchar2_table(16) := '4B00E6F5553B010204081068524002D0E4B0E814010204088C2E3077FC1280B985D54F80000102041A149000343828BA4480000102A30BCC1FBF04607E632D102040800081E6042400CD0D890E11204080C0E8024BC42F015842591B0408102040A03101';
wwv_flow_imp.g_varchar2_table(17) := '09406303A23B0408102030BAC032F14B009671D60A0102040810684A4002D0D470E80C010204088C2EB054FC1280A5A4B54380000102041A129000343418BA4280000102A30B2C17BF0460396B2D11204080008166042400CD0C858E10204080C0E8024B';
wwv_flow_imp.g_varchar2_table(18) := 'C62F0158525B5B0408102040A0110109402303A11B0408102030BAC0B2F14B0096F5D61A010204081068424002D0C430E804010204088C2EB074FC1280A5C5B54780000102041A109000343008BA4080000102A30B2C1FBF046079732D122040800081D5';
wwv_flow_imp.g_varchar2_table(19) := '052400AB0F810E10204080C0E8026BC42F0158435D9B040810204060650109C0CA03A07902040810185D609DF82500EBB86B950001020408AC2A200158955FE30408102030BAC05AF14B00D692D72E010204081058514002B022BEA609102040607481F5';
wwv_flow_imp.g_varchar2_table(20) := 'E29700AC67AF650204081020B09A800460357A0D13204080C0E8026BC62F0158535FDB040810204060250109C04AF09A2540800081D105D68D5F02B0AEBFD60910204080C02A02128055D8354A80000102A30BAC1DBF0460ED11D03E818505DE7FF7BDDD';
wwv_flow_imp.g_varchar2_table(21) := 'F7DE7A7BF7DE9FFEE9E3F257EFBCB3700F344780400B0212801646411F082C24F038F9BFFDD6EEFDF7DE7DD1E25F3F24004906B2EDC54A6F0810985960FDEA2500EB8F811E1058442067FADF7B98FCCF35966D29736EBBF504086C4B4002B0ADF1140D81';
wwv_flow_imp.g_varchar2_table(22) := '930299D873A67F72E3C1CA9449D98355DE12203083400B554A005A18057D2030A34026F44CECB54DA46CF6A92DAF1C01027D0A4800FA1C37BD26502590893C137A55E18342D927FB1EACF2960081C904DAA84802D0C638E80581C90532816722BFB5E2EC';
wwv_flow_imp.g_varchar2_table(23) := '9B3A6EDDDF7E0408B42D2001687B7CF48EC04D0299B83381DFB4F3C14EA923751DACF29600813B055AD95D02D0CA48E807818904326167E29EA8BA5DEA4A9D53D5A71E0204DA109000B4310E7A416012814CD499B06B2A7BF5873FBECB52533675A6EE9A';
wwv_flow_imp.g_varchar2_table(24) := 'B2CA10207049A09D6D128076C6424F08DC2590093A13754D2599F83FF7C61BBB2C795FB34FEA4E1B3565952140A07D010940FB63A487048A0299983341170B3E14C8849F89FFE1EDE3BFBCCFBAC70F851F69236D158AD94C80C0198196564B005A1A0D7D';
wwv_flow_imp.g_varchar2_table(25) := '2170834026E44CCC35BB66A2CF847F5C36EBB2ED78FDA9CF692B6D9EDA661D0102FD084800FA192B3D25F04420137126E4271B4EACC8049F89FEC4A6C755D996328F1F0A3FD266DA2E14B39900819704DAFA2001686B3CF48640B54026E04CC4353B6462';
wwv_flow_imp.g_varchar2_table(26) := 'CF045F2A9B32295B2A97ED693B7DC87B0B0102FD094800FA1B333D26B0CBC49B09B88622137A26F69AB22993B2D927EF4B4BFA90BE94CAD94E80C06ED79A8104A0B511D11F0205814CB899780BC51E376722CF84FEF8E18A1FD927FBD6EC92BEA44F3565';
wwv_flow_imp.g_varchar2_table(27) := '952140A01D0109403B63A127048A02EFBFFBDEE31FE629167C2890093C13F9C3DB9BFE65DF4F7FEA5355FB260948DFAA0A2B44604881F6829600B437267A44E0A44026D8EFBDFDD6C96DC72B337167023F5E7FEDE79FF8D1D776A9AB66BFF42D7DAC29AB';
wwv_flow_imp.g_varchar2_table(28) := '0C0102EB0B4800D61F033D2050259009B6A66026EC4CDC35656BCAA4AED45953367D9404D44829339A408BF14A005A1C157D227024F0BDB7DE3E5A73FA632EFB67C23EBDF5F6B5A93375D7D4E079801A256508AC2F2001587F0CF480C045814CFEEFBFF7';
wwv_flow_imp.g_varchar2_table(29) := 'EEC532D998097A8ACBFEA9EBD492BAD3C6A96D87EBD2D7F4F9709DF704C61668337A09409BE3A257041E0572369D09F5F143E1C7A75F7FBD50E2FECDB56DA4CFE9FBFD2DAA810081B904240073C9AA97C09D029940F3747D4D353FFF539FD97DE2231FA9';
wwv_flow_imp.g_varchar2_table(30) := '297A5799B491B66A2A49DF13434D5965086C59A0D5D82400AD8E8C7E0D2D90893313680D421ED0CBC45C53768A32692B6DD6D495183C145823A50C81E5052400CB9B6B914051201367B1D043814CC47940EFE1EDA2FFD266DAAE69D46F06D42829B35D81';
wwv_flow_imp.g_varchar2_table(31) := '76239300B43B367A36A840ED037499803311AFC594B6D3879AF67345A3A69C3204082C27200158CE5A4B048A029928F3005DA96026DE4CC0A572736F4F1F6A7F3320B1CDDD1FF513684DA0E5FE48005A1E1D7D1B4A201364CDA5FF4CB899785BC1A9FDF5';
wwv_flow_imp.g_varchar2_table(32) := 'C0C496185BE9B77E10185D400230FA1120FE260432316682ACE94C26DC9A724B96A9FDF5C0C4E8A1C02547465BEB0AB4DDBA04A0EDF1D1BB41043231D6845AFB2B7835754D5926BF1950DBB73C143865DBEA2240E0360109C06D6EF622309940CEFE6B2A';
wwv_flow_imp.g_varchar2_table(33) := 'CB7DFF4CB43565D72893BEA58F356DD73EE858539732045A1568BD5F1280D64748FF362D90C9BFE6EC3F136B4BF7FDCF0D4AFA98BE9EDBBE5F9F071D13FBFEB3570204961790002C6FAE45028F02B9175E33F9B7F6D0DF63E72FFC4812903E5F28F2B829';
wwv_flow_imp.g_varchar2_table(34) := 'B1C7E0F1831F043627D07E401280F6C7480F372A507B2FBCF601BB96986AFBEC2A404BA3A62FA3094800461B71F13621503BF1E5727AEEAD37D1E92B3A913EA7EFA55DDC0A2809D9DEAB400FFD9600F4304AFAB829814CFEB9FC5D0A2A13682EA797CAB5';
wwv_flow_imp.g_varchar2_table(35) := 'BA3D7D772BA0D5D1D12F02BB9D04C051406061819AC93F5DCA049AD79E97DABF59507B3BA4670B7D1F49A08F5825007D8C935E6E442067FF35A1E4ECBFA65C0F65AAFF3EC05B6FF7108E3E12D88C80046033432990D60532F9D79CFD67F2DFC2D9FF7E3C';
wwv_flow_imp.g_varchar2_table(36) := 'AE791EC06F05ECD5BCF62CD04BDF2500BD8C947E762F5033F9E79EF99626FFFDA025A6C4B6FF7CEED5AD807332D613985E400230BDA91A093C11C8D9FF93952756D4DE333FB16BF3AB6A7F35D05F096C7E2875F0A2403F1B2500FD8C959E762A90C9BFE6';
wwv_flow_imp.g_varchar2_table(37) := 'EC3F97FE3B0DB1AADBB91550F33C407E35D0AD802A528508DC252001B88BCFCE04CA02B5937F2E93976BEBBB449200B702FA1E43BDBF2CD0D35609404FA3A5AFDD09E4ECBFA6D3234CFE7B87DADB1CB576FB7ABD1220709D8004E03A2FA509540BE43276';
wwv_flow_imp.g_varchar2_table(38) := 'EDD97F75A51B295873BB237631DC48C8C21842A0AF2025007D8D97DE7624F0FDF7DE2DF63613E14867FF7B90C45C732BC05580BD985702D30B4800A6375523815D26AE9CC196285EFDE80F968A6C767BCD6F05782070B3C3BFC9C07A0B4A02D0DB88E96F';
wwv_flow_imp.g_varchar2_table(39) := '170235937FCEFEF3505C1701CDD0C9C41E8352D549A64A656C2740E07A0109C0F566F6207051A076C2CA65F08B150DB0B1C62057016A4D07201362B302FD754C02D0DF98E971E302B567FF8D87B158F76AFE36404C3D10B8D8906868100109C020032DCC';
wwv_flow_imp.g_varchar2_table(40) := '65046ACE5473D9BBE6CC77991EAFDF4A6E05782070FD71D083FB047ADC5B02D0E3A8E973930299FC73A65AEA9CC9FFA99007029F9A5843606E0109C0DCC2EA27702090B3FF838FDE3E17C855801A9B2459CF77F142A021813EBB2201E873DCF4BA31814C';
wwv_flow_imp.g_varchar2_table(41) := '4CCEFEEF1B945C1929DD0AC803819E05B8CFD9DE04F6021280BD845702330BD49CE1CEDC85E6ABAFB9159064ABF940747028815E839500F43A72FADD8C4026A49AB3FF3FFCFAD777BFF63BBF6DB960F0E5DF7FB338AEAE021489142050252001A8625288';
wwv_flow_imp.g_varchar2_table(42) := 'C079819AC9FFFCDEB6DC2290A4EB96FDEC43607A817E6B9400F43B767ADE808089689D41706FA69CD5000010004944415415601D77AD6E4B4002B0ADF114CDC202CEFE17063F684EF27580E1ED6A023D372C01E879F4F47D550113D0AAFC3B5701D6F5D7';
wwv_flow_imp.g_varchar2_table(43) := '7AFF021280FEC750042B09F875B495E00F9A95841D6078BB8240DF4D4A00FA1E3FBD5F4920134FCE40576A5EB3CF05320612B1E7185E085C292001B8124C710204DA124832D6568FF4661481DEE39400F43E82FABF8A40E9E1BF5FFCD99FDBFDC1E77FC1';
wwv_flow_imp.g_varchar2_table(44) := '3281C1CFBCFE6317C7D855808B3C3612382B2001384B630381D30235679C9FFDC4ABA777B6F66A817FFB99CF14F7A9199362250A10B84AA0FFC21280FEC750040B0BD49CFD7FF6873FBE70AFB6DB5C2C6BAE026C57406404E6119000CCE3AAD68D0A38D3';
wwv_flow_imp.g_varchar2_table(45) := '5C67605D0558C75DABE705B6B04502B0855114C36202A5B3FF74E417FEE13FCA8B6542819AAB0035633361975445A07B010940F7432880A5046ACEFEF3F0DF52FD19AD9D9AAB007E2570B4A362AD78B7D1AE04601BE3288A46049CFDCF37103557016A92';
wwv_flow_imp.g_varchar2_table(46) := 'B4F97AA866027D094800FA1A2FBD5D51A07489D9D9FFFC83F333AFFDE8C546FC4AE0451E1B2712D84A351280AD8CA4386615A839B374F63FEB103C565EF3EB95DF7FEFDDC7B27E10207059400270D9C756028F02CEFE1F1956FF51731BC07300AB0FD3C6';
wwv_flow_imp.g_varchar2_table(47) := '3BB09DF02400DB194B91CC245073F63F53D3AA3D21507A18D06D80136856113821200138816215816B055CFEBF56ECF6F2B90A50DA5BD25612B2FD56812DED2701D8D2688A65160197FF6761BDAB527F19F02E3E3B13781490003C32F841E0B440CD99A4';
wwv_flow_imp.g_varchar2_table(48) := 'B3FFD37673AE2DDD0648DB9E058882655A816DD52601D8D6788A666101BFFAB730F8F3E6721BA07415A026797B5E9D1702430A4800861C7641D70A942EFFD7D6A3DCF402A5AB00791870FA56D538B2C0D66297006C6D44C5339940CD19642F97FFBFF69D';
wwv_flow_imp.g_varchar2_table(49) := '777659BEF0952FEFF6CB4F7EE98BBB2CFBCF5FFC933FDE65990C70E68A7215A0D484DB002521DB471690008C3CFA62BF4BA07409FAAECA27DA39137A26F8CFFFE66FECB27CF51B7FB6DB2FFB26F69F7FE9F77E77972549C1677EFD57BB48064A635093C4';
wwv_flow_imp.g_varchar2_table(50) := 'ED1DBC12B82CB0BDAD1280ED8DA9882612285DFEFF99C29FA59DA81B375593893F137926F44CF0D75692CBE7D93775A4AE6BF75FAABCDB004B496B678B0212802D8EAA98EE16A839736CF1F27F2EF367D2CEE47D37C2F30A5257EA6C391178DED5932F6E';
wwv_flow_imp.g_varchar2_table(51) := '039C64B1F24A812D1697006C7154C534BB40E9D2F3EC1D38D14026E85CE63FB16992554904D2C624954D54499E03288D454D323751775443A02B01094057C3A5B34B09F476F93F137326E8B97DD246DA9ABB9D6BEA771BE01A2D656F13D8E65E12806D8E';
wwv_flow_imp.g_varchar2_table(52) := 'ABA8EE10A8B964DCD2E5FF4CC89998EF08F9AA5DD356DABC6AA7950BD78CE9CA5DD43C81C50524008B936BB07581D2FF4EB674C979C9F8321167425EB2CDB49536D376DEAFBDD4DC0658BB8FDAEF5B60ABBD97006C7564C5359B402B4FFF6702CE445C1B';
wwv_flow_imp.g_varchar2_table(53) := 'E8DFFFC48FECB27CE1E7FEE92ECBBFFF17FF729725EF3FF78FDFD865A9AD2BE5D2761E3ACCFBD617CF01B43E42FAB7868004600D756D362D50BAFFDF4AE73301D7F4653FE97FFEA73FBBCBF2F73EFAD15D96FDBE79FFCF5E7F7D972509C13589C09C0F1D';
wwv_flow_imp.g_varchar2_table(54) := 'EEFB57F3EA39801A25656E13D8EE5EAF6C37349111B85EA0E65E710BF7FF73F65F135D26FFFDA45F533E65AE4D046AFB92BAE75A721BA05477CDD896EAB09DC0960424005B1A4DB1DC2DD0CBFDFF9AB3FF9CC967F2BF15258940EA28ED5FD397521D536C';
wwv_flow_imp.g_varchar2_table(55) := '2F3D9B511ADB29FAA08EED096C392209C09647576C570B94CE125BB8FF5F73C69D893B13F8D500473BA48E5C45385AFDE4634D9F9EEC34F18AD2D894C676E2EEA88E40F3021280E68748079714C89FC0BDD4DE673FF1EAA5CD8B6CAB39E3CEC43D556772';
wwv_flow_imp.g_varchar2_table(56) := '15A194047CF5ED6F4ED5DCCDF594C6A634B637376CC70D0B6C3B3409C0B6C757745708D49C21D6DC6BBEA2C9598AE6EC7FEA8AFFF98FFF838B55E6FF37B0F66F04D48C4DCD185F0CD446021B1290006C683085729F40E91E71E91EF37DADD7ED5D73A97D';
wwv_flow_imp.g_varchar2_table(57) := 'CAB3FF7DAFF29B02A5AB00FBB26BBEB630466BC6AFED6905B65E9B0460EB232CBEC9044AF798276BE88E8AE638FBAFEDCE2FBFF9666DD1D5CAF97B00ABD16BB8410109408383A24BEB08F4707978CD7BEDA5DB00EB8CDACBAD96FE1EC0CBA57D22704960';
wwv_flow_imp.g_varchar2_table(58) := 'FBDB2400DB1F6311560A941E126BE1F7FF4BA1FCD8C73E562A32F4F6D2180F8D23F8E1042400C30DB9804F09F470F69F7EE761BBBC9E5B72AFFEDCB67BD797EA2EF5EDDEF66BF6F720608D92323502239491008C30CA622C0AF4F000603108051E053C08';
wwv_flow_imp.g_varchar2_table(59) := 'F8C8E00781A28004A048A40081DDAE9507004B93DBFFF9EE77671BAE52DDA5BECDD6B1A38A4B63E541C023301F4F088CB14A0230C6388BB220D0CB2D804218B36EFEB33FFFF359EB9FAAF2D21F049AAA1DF510E85D4002D0FB08EAFF2402A587C37A9954';
wwv_flow_imp.g_varchar2_table(60) := 'FEEB9FFEAF493C6EA9A474E67D4B9D73EC531AEB39DA54675F02A3F4560230CA488BF32E819A87CBEE6AA072E7357FCDED2BFFF38F2A7BB96EB19AB172C567DD31D27A1B02128036C6412F5614284D06ADDCDBAE21FADFDFFEBFBBD2BDFA9A7A8ECBFCD6';
wwv_flow_imp.g_varchar2_table(61) := '37BE71BCEAC9E7967E4DB2A7317B0269C5CA02E3342F011867AC457A46A0F41B0067765B6575CE6E4B93DB1CB7014A67FF3FFD237F77150F8D122070BB8004E0763B7B0E22D0DABDED527F7215E04BFFFD6B938D4ECDD9FF3FF9D4A7266B6F8A8A4A463D';
wwv_flow_imp.g_varchar2_table(62) := '257D5378A8A35E60A492128091465BAC27054AB7004EEEB4E2CA9A4BED49026A26EE5218A9A374F69F3A6AFA94724B2DA587367B1BF3A5DCB43396800460ACF116ED0D02A5C9E4862AEFDEE5177FF6E78A7564E2CE045E2C78A640AE22A48E339B5FACAE';
wwv_flow_imp.g_varchar2_table(63) := 'E9CB8BC2DE10685A60ACCE4900C61A6FD19E1028FD5A58EEBB9FD86DD555B567DC99C0FFDD7FF9CFBB6B12813C4498C93F57116A82ACED4B4D5D4B95298DF952FDD00E81350524006BEA6B9BC01D025FFA57FFBA7AEFC34420C94026F9FDCE799F25937E';
wwv_flow_imp.g_varchar2_table(64) := '965FF9DDFFB6AB9DFC5B3DFB6F3169DB7B7B6D5760B49E4900461B71F1BE24D0F3BDE04C72D74EC04904B26492CF95812C799F25937E9697802E7C48DB3D9EFDEF43EA79ECF7317825708F8004E01E3DFB6E5EA0F42B776B036402CE44BC743FD266DA5E';
wwv_flow_imp.g_varchar2_table(65) := 'BADD6BDA6B7DECAE8945D92504C66B430230DE988B786302998833212F1556DA4A9B4BB5A71D0204E6119000CCE3AAD64E044ABF0F5EFA7DF256C2CC849C8979EEFEA48DB435773B4BD45F1AFB25FAA08D760446EC890460C45117F32605323167829E2B';
wwv_flow_imp.g_varchar2_table(66) := 'B83C749836E6AA7FEA7A7B49DEA68E5B7D046A052400B552CA11E8402013F41F7CFE1776532602A92B75E6A1C30E08AABBE821C06AAA010A8E19A20460CC7117F57381AD4E02F7260279806E3FF1A7AEE75C5DBDB4F8079CBA02D4D9CD0B4800363FC402';
wwv_flow_imp.g_varchar2_table(67) := 'BC47A0F749249377CEDEB36442CF92C93DCBDE25EFF74B2EF367F995CFFDFC2EFBEECB7825B06581516393008C3AF2E21E4E20137A964CEE59921464C9FBFD92CBFC5986C311308101052400030EBA9009102040602F30EEAB0460DCB11739010204080C';
wwv_flow_imp.g_varchar2_table(68) := '2C20011878F0854E800081D105468E5F0230F2E88B7D57FABFC2B91FDEEF41521ABBD2D8F71BB99E13A8139000D4392945800001029B13183B2009C0D8E32F7A020408101854400230E8C00B9B000102A30B8C1EBF0460F42340FC0408102030A4800460';
wwv_flow_imp.g_varchar2_table(69) := 'C8611734010204461710BF04C03140E082C0D7BEF3CE85AD36B52C60EC5A1E1D7D6B414002D0C228E8C36A02AF7CE8C3ABB5AD610204D613D0F26E27017014102030A480E46FC86117F4818004E000C35B020408101841408C11900044C14280C0E604BE';
wwv_flow_imp.g_varchar2_table(70) := 'F6ED6F6D2E2601119852400230A5A6BA36276012D9DC900A88C00EC1330109C033073F0910204080C050021280A1865BB00408EC055EF9F087F66FBD0E2520D8BD8004602FE175480193C090C32E6802041E0424000F08FE113827F0D5B7BF796E93F58D';
wwv_flow_imp.g_varchar2_table(71) := '0B18BBC60768A5EE69F6030109C00716DE0D28F0B7FC21A001475DC8040844400210050B0102C30948FE861BF2DD6E27E6430109C0A186F7048E04BEFA8D3F3B5AE3632F02C6AE9791D2CFB50424006BC96BB709010F0136310CAB74C2D8AFC2BE6AA31A';
wwv_flow_imp.g_varchar2_table(72) := '7F594002F0B2874F049E08F8BFCA3D21697E85316B7E8874B0010109400383A00BEB09BCFFEE7BEB35AEE5D9046AFE82A3B19F8DBFD18A75EB584002702CE2F330029900BEF7F65BC5786B269362250A342790B1CF31D05CC77488C04202128085A035D3';
wwv_flow_imp.g_varchar2_table(73) := '9640BEF83301D4F4CAEF93D728F55926C7408E853E7BAFD7D70828FB544002F0D4C49A8D0BE40B3F5FFC1B0F73E8F0AE49DA722CE498181A4CF0430A4800861CF67183CE177DBEF0AF11F0EB64D768B551F6DA31CB319163A38DDEEBC5F4026A3C252001';
wwv_flow_imp.g_varchar2_table(74) := '38A562DD2605F2059F2FFA4D0627A8BB05726CE418B9BB221510E8444002D0C940E9E67D02F962CF17FCADB5F8B5B25BE596DFEF9EB1CA31926365F95E6B714E01759F1690009C76B1764302F942CF17FB8642BA2B9437FFE2FFEDBEF0952FEF3EF3EBBF';
wwv_flow_imp.g_varchar2_table(75) := 'BAFBC92F7D71F7C53FF9E3BBEA6B6DE77B7F6B23C74A8E99D6E2D21F02530B4800A616555F5302F922CF17FABD9DBA7752B9B7FD29F7FF37FFE93FEE728FFCFDF7DE7DACF6977EEF771F138124068F2BFCD8E598C9B183620B0262382720013827637DF7';
wwv_flow_imp.g_varchar2_table(76) := '02F902CF17F914815CF354F914EDCD55C7A5B3FDFFF0D5AFCED56C97F5E6D8C931D465E7759A40858004A0024991FE04F2C59D2FF0DA9E7FFA539FAA2DDA75B99CED9F0B205705CE6DEB697D29597BF5873F5E1D4E8EA11C4BD53B28D89C800E9D179000';
wwv_flow_imp.g_varchar2_table(77) := '9CB7B1A553817C61E78BBBB6FB3FFF539FD9BDFAD11FBC587C2B93E3C52037B2B134569F7EFDF55DC6BC36DC1C4B39A66ACB2B47A0170109402F23A59F5502F9A2CE177655E1874299083EF1918FECB23C7CBCF8EF9EA7CB2F566CE36402976E71EC1BC9';
wwv_flow_imp.g_varchar2_table(78) := '5867C9D8EFD7955E734CE5D82A95B3BD3501FDB9242001B8A4635B5702F982CE17756DA733016422D8972F5D1ADED28380FB98477B3DBCD593B1CF31506B90632BC7586D79E508B42E2001687D84F4AF4A205FCCF982AE2AFC50285FFC99001EDEBEF8F7';
wwv_flow_imp.g_varchar2_table(79) := 'EAC77EE8C5FB536F4AF7964FED63DDB202D78E518E811C0BB5BDCC319663ADB6BC72EB0A68FDB28004E0B28FAD1D08E40B395FCCB55DCD177EBEF88FCB7B0EE058A4BFCFA5FBFFA7C638C7428E89DA6873ACE598AB2DAF1C8156052400AD8E8C7E5509E4';
wwv_flow_imp.g_varchar2_table(80) := '8B385FC855851F0AE58B3E5FF80F6F9FFC3BB7FEB0A0E7000E35DA7A5F3336E7C638EB736CD44694632EC75E6D79E5D610D0664940025012B2BD59817C01E78BB8B683F982CF17FDA5F29E03B8A4D3F6B6D2331AA5B1CDB19163A436CA1C7B39066BCB2B';
wwv_flow_imp.g_varchar2_table(81) := '47A0350109406B23A23F5502F9E2CD177055E18742F962CF17FCC3DB8BFF3C077091A7E98DA5FBFFA5B14D70394672ACE47DCD926330C7624D59659615D05A594002503652A231817CE1E68BB7B65BF942CF177B4DF953F7880FF72BDD633E2CEBFDB202';
wwv_flow_imp.g_varchar2_table(82) := 'A5B1298DEDBEB7395672CCEC3F975E732CE6982C95B39D406B021280D646447F2E0AE48B365FB8170B1D6CCC1779BED00F565D7C5B53B6E65EF3C5466C9C5CA0664C6AC676DFB194CDB1B3FF5C7ACD319963B354CEF6A504B453232001A85152A609817C';
wwv_flow_imp.g_varchar2_table(83) := 'C1E68BB6B633F902CF17796DF97DB9D2BDE27D39AFED08DC7BFFFF54243976720C9DDA766A5D8ECD1CA3A7B65995E190BA000010004944415447A0450109408BA3A24F2705F2057B72C38995F9E2CE17F8894D77AFFAE537DFBCBB0E152C2B5073FFFF54';
wwv_flow_imp.g_varchar2_table(84) := '8F720CE5583AB5EDD4BA6B8ED153FB5B378D805AEA042400754E4AAD2CF0BDB7DEAEEE41BEB0F3C55DBDC351C1FCADF8A3552F7D2CDD6B7EA9B00F8B085CFA9F1CDDDB811C4B39A66AEBB9E658ADAD53390273084800E65055E7A4027FF5CE3BBBF7DF7B';
wwv_flow_imp.g_varchar2_table(85) := 'B7AACE7C51E70BBBAAF0994235FBD7DC733E53BDD5130BD48CC54FFCE86B77B59A6322C7564D25395673CCD69455660E0175D60A48006AA5945B45205FA47FFD9000D4349E2FE87C51D7942D95293D07E036404970B9ED73DCFF3FD5FB1C5B39C64E6D3B';
wwv_flow_imp.g_varchar2_table(86) := '5E976336C7EEF17A9F09B4242001686934F4E525817C81E68BF4A595673EE48B395FD067365BBD6181D2E5FF5BEFFF9F22CB319663EDD4B6E37539763D1478AC32FF672DD40B4800EAAD945C58205FA0354DE60B395FCC35656BCBD43C075073E9B9B63D';
wwv_flow_imp.g_varchar2_table(87) := 'E56E13A819837B2FFF1FF72CC75A8EB9E3F5A73EE7A14049C02919EB5A109000B4300AFAF0442067FF4F569E5891FFBD6BBE904F6CBA6B55EA741BE02EC245765EEAF2FF7130393E72EC1DAF3FF5B9F6583EB5AF75D70A287F8D8004E01A2D651711C817';
wwv_flow_imp.g_varchar2_table(88) := '66CDD97FBE80A73EBB3B0CB07415E0B0ACF7EB082C79F9FF38C21C7B39068FD71F7FCE4381AE021CABF8DC828004A08551D087AB05F2C59B2FE0AB779C7087FC3A60CD25E8099B54D581408DFDDCC748EA2F5D294A9793D4E6D532AF80DAAF1390005CE7';
wwv_flow_imp.g_varchar2_table(89) := 'A5F4CC02F9A22C9DFDE70B375FBC33776597CBBC69EB523B7E1BE092CEBCDBD6BAFC7F1CD5E7DE7863573A4E5C053856F3B9050109400BA3A00F2F044A937F0A2E7969BED456AE02A44F96E505D6BCFC7F1C6DE93849F924B779B5CC25A0DE6B052400D7';
wwv_flow_imp.g_varchar2_table(90) := '8A293F9B40CD17642EFDE7CC7CB64EDC5071CDA5E81BAAB5CB05812FFEC91F5FD8FA6CD31257899EB5B4ABBA5AE42AC05ECB6B2B0212805646423F763567FF4B7EA96748926C942EEFBA0D10A9B696248A4BF7C85580A5C55F6ECFA7EB052400D79BD963';
wwv_flow_imp.g_varchar2_table(91) := '06819AA7A4D7F8524FA8A52F76B701A2B4EC52BAFCBF6C6F9EB556932CBA0AF0CCCACF360424006D8CC3F0BDF87EC5DFFA5FFAEC7F3F28F962DFBF3FF7EA36C03999E9D7B776F9FF30C23C1078F8F9D4FB9A5B5DA7F6B3EE92806DB70848006E51B3CFE4';
wwv_flow_imp.g_varchar2_table(92) := '02A5CBFF6B9DFDEF03751B602FD1FEEBDAC7CADAEDB73F427AD88A8004A09591D08F8B02AF7EF4072F6E9F7B63CD6D005701E61E8567F5B778F9FF59CF9EFD2C1DAB6E033C739AF2A7BA6E139000DCE666AF09056A2E89D65C869FB04B4FAAAA69BFF47B';
wwv_flow_imp.g_varchar2_table(93) := 'E94F2AB5E26A81962FFFEF83C9B152BA62B42FEB95C09A02128035F5B5FD28507A00B0954BAAA52FF5D6CF4C1FB13BFF51326EE5582931D724BDA53A6CDF0B78BD55400270AB9CFD2613C825D1C92A9BB1A2D26D8034ED364014E6596ACEFEE769F9FA5A';
wwv_flow_imp.g_varchar2_table(94) := '4BC74A2FC7FCF591DBA3270109404FA3B5C1BE96CEFE13F25A4FFFA7EDC3A5E6D2AEBF09702836EDFB9AB3FF968E9552F435C77EA90EDB773B06B70B48006EB7B3E70402A55FFF6BED926EE9CC2E7F13C05580090E8CA32A7A3AFBDF77BD74CB685FCE2B';
wwv_flow_imp.g_varchar2_table(95) := '81B50424006BC96BB74B015701DA1DB656CEFEF742AF7EEC87F66F4FBE9692DF933B597924E0E33D0212807BF4EC3BA480AB00CB0F7BCDE5FFE57BA545027D0B4800FA1EBFEE7B5FBA0F5AFA9DEA35007215A0D4AE67014A42F5DB6B2EFFB776F69FE84A';
wwv_flow_imp.g_varchar2_table(96) := 'C76EE9D84F1D96CB02B6DE272001B8CFCFDE830A949E4DC8B30083D24C1EB6B3FFC9495548E0514002F0C8E0C75A02A55F87AA39DB5EA3EF35679C3567AE6BF4BDA7366B0C6BC6A2A798F5B55640B97B052400F70ADA7F5881D253DEA533D761E1AE08BC';
wwv_flow_imp.g_varchar2_table(97) := '6458BA1273455393172D25AFA5E477F20EA990C0918004E008C44702B502A58701534FCD196CCA599E0AD4D839FB7FEA36CA1A71DE2F2001B8DF500D830AE40CCF5580F906BFE7B3FFF954D44C603A0109C074966A1A50C055807906DDD9FF3CAEDBA955';
wwv_flow_imp.g_varchar2_table(98) := '2453084800A65054C7B002B55701FC75C0EB0E1167FFD779294DE0160109C02D6AF6217020507315C0DF0538002BBCAD39FB2F5461F3C60584378D8004601A47B50C2C507315207F17C05580F24192C9BFE6ECDFC37F654B2508940424002521DB095408';
wwv_flow_imp.g_varchar2_table(99) := 'B80A5081345191D25FD89BA819D5342BA06353094800A69254CFD002AE02DC3FFCB567FFB1BEBF353510202001700C109848E0736FBC51ACC9B300E7894A97FEB3A74BFF51187B11FD74021280E92CD5446057FACB749E05387D90E4ECFFF4960FD6966C';
wwv_flow_imp.g_varchar2_table(100) := '3F28E91D0102350212801A256508540AE40CB5F4C7813EFF9BBF5159DB38C54A67FF318DED3822223D2D60ED940212802935D545E041A0E681C09A33DE87AA86F85763F1EAC77E68080B411258524002B0A4B6B68610C8436A3963BD146CCE78FD5AE033';
wwv_flow_imp.g_varchar2_table(101) := 'A1583C7B77FA672EFD3BFB3F6D33DA5AF14E2B200198D6536D041E056AAE02782070B7AB39FB37F93F1E527E10985C40023039A90A09EC76B90A9033D74B167920B06602BC5447CFDB127BCDD97FCF31EAFB9402EA9A5A400230B5A8FA083C17C899AB5B';
wwv_flow_imp.g_varchar2_table(102) := '01CF318E5E72FBA334F9679718E6D54280C0F4021280E94DD548E085805B012F285E7A5373FBA37405E5A50A7DD8BC8000A71790004C6FAA46022F04722BA0741560B45B01B9F49F985F209D7893C9DFD9FF0918AB084C28200198105355044E09D45C05';
wwv_flow_imp.g_varchar2_table(103) := 'C8E5F05C163FB5FF96D625C6C45A8AC9E45F121A6DBB78E7109000CCA1AA4E020702DFFAEE5F1C7C3AFFB6E6B2F8F9BDFBD8521BE3FFF8E6DB7D04A497043A169000743C78BADEBE4026B23FFCFAD7AB3A9ACBE2B93C5E55B8C342892D31D6743D66B1AB';
wwv_flow_imp.g_varchar2_table(104) := '29ABCCF60544388F8004601E57B512D86502CB44760D452E8FE732F935FBF450363125B66BFA1ABB185EB38FB20408D40B4800EAAD9424502DF0953FFAA35D26B0EA1D0E0AD65E263FD8A5F9B7B7C614C358361FA00ECE28A0EAB904240073C9AA774881';
wwv_flow_imp.g_varchar2_table(105) := '6FFFE55FEE32617DEB3BEFDC1C7F2E93E772F9CD1534B66362494CB7762B96BFF63BBFBD8BEDAD75D88F0081A7021280A726D610B8492013D4977FFFCD5D26AC9B2A38D82997CB33711EACEAF26D62482C53743EB66E094C21D9571D7A3B9F8004603E5B';
wwv_flow_imp.g_varchar2_table(106) := '350F2490892913546DC8AF7CE8C3C5A2993873EFBC58B0D102E97B6298B27BB92510EB29EB54178151052400A38EBCB82713C8849489A9B6C24CFE3FF0C9D776792DED73EBBDF352BD4B6CFFFC6FFE46B199187CE8C77F7CF7B73FFEF162D97D8158C77C';
wwv_flow_imp.g_varchar2_table(107) := 'FFD9EB9605C436A78004604E5D756F5E20135126A4DA4033D165F24FF9BF5331E9E5DEF917BEF2E514EF6AA9EDF3A1456C6A838C79EC6BCB2B4780C0530109C053136B085409E461BF4C4455851F0A65823B9CF45FF9F087AACE7C9304E45EFA43155DFC';
wwv_flow_imp.g_varchar2_table(108) := '4B5FD3E75267E371582636C7EB0EB71FBF8F7DC6E078BDCFDB1110C9BC021280797DD5BE41813CEC9789E79A87FD7EE0B54FEE32C11D73645DCDA4977BE999588FF76FED73FA98BE96FA959813FB71B9ACCBB6E3F5E73E670CFC86C0391DEB095C169000';
wwv_flow_imp.g_varchar2_table(109) := '5CF6B195C04B0299FCF3B05F269E97365CF890C93F67FBE78A64D2CBBDF073DBF7EB33B1E6C1BAFDE7D65EEF9DFCF7F1C42366FBCF35AF1913B7046AA47A2AA3AF730B4800E61656FF660432C164A2A90D28937A1E70BB34F9EFEBCAA4B77F7FE9350FD6';
wwv_flow_imp.g_varchar2_table(110) := 'B59A042441B9D4F7FDB69A5863F66857F1DB12FB7A734B2063B4FFEC950081CB021280CB3EB6127814C8C49209E6F143C58F4CFEFB07DC2A8AEF32E1D55EFA6EF13703AA1FFA7BB81552E3B12F13C35A97EC9331CA58E5BDA56F01BD9F5F400230BFB116';
wwv_flow_imp.g_varchar2_table(111) := '3A17C8849289A5368C4C5899B86ACBEFCBE5CC38FBEE3F9F7BCD0376B9DC7E6EFBD2EBD397F4A9D46E624BA2532A77BCBDD665BF5FC62A63B6FFEC950081D3021280D32ED6127814C8C37E99501E3F54FCC8249709ABA2E8C922D937570F4E6E3C5899CB';
wwv_flow_imp.g_varchar2_table(112) := 'ED99780F56ADF2367D485F4A8D4FE1923A4AEDECB767CC3276FBCF5E7B13D0DF250424004B286BA33B813CEC9709E4DA87FD3281DF1B6CEDD5834CBCB9F4BEC6330169336DA70FA57893D04CE1923AAE490232767E43A0343AB68F2C20011879F4C57E52';
wwv_flow_imp.g_varchar2_table(113) := '20937F1EF6CB0472B2C08995796AFD96CBDB27AA7A5C95FA1EDF147EE4D27B1E0CCC9978964CCC855D6EDE9CBAB364E24F9B69BBA6B2DA84A6A6AE2401B536FBFA32966E09EC35FA78D5CB65042400CB386BA513814C1499306ABB9BB3DBC7A7D53FFCA1';
wwv_flow_imp.g_varchar2_table(114) := 'DA5DAACA2599B8E66C3767E2593231FFE497BEB83BB7941A3FB75FD6A7EE2CB5137FDABA268694AF5962F368EE37046AB89421705640027096C686D10432F9E7DE716DDC99FCA73CBB3D6E3767BB734CA0C7EDCCF5397D4F0C73D51FFBB4515B7FC63663';
wwv_flow_imp.g_varchar2_table(115) := '5C5B5EB9B504B4BB948004602969ED342D90892113446D2733F16402AA2D7F6BB94CA069EBD6FDD7DA2F7D4EDFE76E3F6DA4ADDA7632C619EBDAF2CA11D8B2800460CBA32BB62A813CEC9789A1AAF043A14C3899781EDE2EF22F6DA5CD451A9BA091F435';
wwv_flow_imp.g_varchar2_table(116) := '7D9EA0AAAA2AD256DAAC2AFC5028639D317F78EB5F8302BAB49C800460396B2D35269087FD32115CFBB05F269CA543499BD74C724BF76FDF5EFA98BEEE3F2FF59A36D3766D7B1973BF2150ABA5DC560524005B1D59715D14C8E49F87FD32115C2CF87CE3';
wwv_flow_imp.g_varchar2_table(117) := 'E3FDFED73EF9F817FB9EAF5AFCE5DA496EC90EEE7DD2C725DB3D6C2B6DFB0D8143911EDFEBF39202128025B5B5D58440EE0167F2AFEDCCE3E4F6C9D7569DFCF77DCD249727E073B69B7EEDD7AFF59A3E64D2CDF310793A7FAD7EECDB4D1FE2937EEDD795';
wwv_flow_imp.g_varchar2_table(118) := '5E734B20C744A99CED04B6262001D8DA888AE7A240BEE8F3857FB1D0C1C64CB499DC0E5635F1368940FA95C92E7DCC849765EECEA58D2C8F93FEC31591F42193EEDCED5E5B7FFA1597DAFD724CE4D8A82DAFDC3C026A5D564002B0ACB7D65614C8177CBE';
wwv_flow_imp.g_varchar2_table(119) := 'E86BBB900924136D6DF9B5CAA58F99F0B22421B8B494FA7869DF6C4B1B5932E96729D5B7E6F6B8640C6BFB906323C7486D79E508F42E2001E87D04F5BF4A200FFBE50BBEAAF043A14C1C99401EDEFAD7B140C63063591B428E911C2BB5E5959B52405D4B';
wwv_flow_imp.g_varchar2_table(120) := '0B48009616D7DEA20279D82F5FE8B50FFBA573B9BC9D8923EF2DFD0B642CAF490272ACF80D81FEC75D0465010940D948894E0532F9E761BF7CA1D784B0BFB7DDFAA5ED9A5894795920494012BB97D75EFE9463C72D81CB46536E55D7F2021280E5CDB5B8';
wwv_flow_imp.g_varchar2_table(121) := '8040BEB8F3055EDBD4E3E4DFC893FEB57D56EE3A812476798E21635DBB676E09E458AA2DAF1C819E0424003D8D96BE160572D69F4BFEF9E22E167E5E209787F360DBF38F5E362E90B1CE98D7869963491250AB756B39FBAD21200158435D9B930BEC27FE';
wwv_flow_imp.g_varchar2_table(122) := '9CF5D75EF24F273211E4F270DE5BC611C89867EC6B234E1290E7022402B562CAF5202001E86194F4F1894026FC2C39DBCF72EDC49F0A33016422C87BCB780219FB1C03D744BE4F0472CC2519C892E3F09A3A947D2A60CD3A02128075DCB55A2990B3AE53';
wwv_flow_imp.g_varchar2_table(123) := '4B26FC2C39DBCF5259DD8B6279202C13C08B15DE0C299063E0DA24205039E6920C64C97178EA18CDBA94B51068554002D0EAC8E8D72C0279002C937F1E089BA501957627902420C744771DDF4C8705B2968004602D79ED2E2EF038F97BD27F71F71E1A4C';
wwv_flow_imp.g_varchar2_table(124) := '4298DF10B8E56A400FF1E9238153021280532AD66D4E205FEC79FA7B7381096852815C0DC8B13269A52ABB2860E37A021280F5ECB56AA8E8310000081649444154BC80C0E359FF6B9FDCE58B7D81E634B101811C2BB9252011D8C0600AE1A28004E0228F';
wwv_flow_imp.g_varchar2_table(125) := '8D730B64829EA38DD49B2FF19CF5E7F2EE1C6DF458675CCEF5DB84F7814C8E99240231C9F2C196E9DECD55EF743D5CA2266DAC29200158535FDB939E996772CB62E23F7F6065523BB7F5D2B673FB6C7D7D4CB264B2CE3265BCA977CAFAD445E05A0109C0';
wwv_flow_imp.g_varchar2_table(126) := 'B562CA4F2A9033AD5B1EBECA44BF5F1E27FC87CBFC39DBCF923A27EDE4862A8BCDB1771C63B8A130270F25937596D8C52AC94096D865B9A6C1944F1DD7ECB3D5B2E25A574002B0AEBFD69F0BECBF5CF3055BB364A2DF2F99D4B23CAFCA4B85C0A1771CF9';
wwv_flow_imp.g_varchar2_table(127) := '55A03D2F12ABF865895D969A63765F26E553C7F3EABC10584D4002B01ABD8609102030B280D8D7169000AC3D02DA2740800001022B0848005640D724010204461710FFFA021280F5C7400F0810204080C0E2021280C5C93548800081D105C4DF828004A0';
wwv_flow_imp.g_varchar2_table(128) := '8551D0070204081020B0B08004606170CD112040607401F1B721200168631CF48200010204082C2A200158945B63040810185D40FCAD0848005A1909FD2040800001020B0A480016C4D6140102044617107F3B02128076C6424F0810204080C062021280';
wwv_flow_imp.g_varchar2_table(129) := 'C5A83544800081D105C4DF928004A0A5D1D0170204081020B0908004602168CD102040607401F1B7252001686B3CF48600010204082C22200158845923040810185D40FCAD0948005A1B11FD2140800001020B0848001640D6040102044617107F7B0212';
wwv_flow_imp.g_varchar2_table(130) := '80F6C6448F0810204080C0EC021280D9893540800081D105C4DFA28004A0C551D127020408102030B38004606660D5132040607401F1B729200168735CF48A0001020408CC2A2001989557E5040810185D40FCAD0A48005A1D19FD224080000102330A48';
wwv_flow_imp.g_varchar2_table(131) := '0066C455350102044617107FBB02128076C746CF0810204080C06C021280D968554C800081D105C4DFB28004A0E5D1D137020408102030938004602658D5122040607401F1B72D2001687B7CF48E0001020408CC222001988555A5040810185D40FCAD0B';
wwv_flow_imp.g_varchar2_table(132) := '48005A1F21FD23408000010233084800664055250102044617107FFB021280F6C7480F0910204080C0E4021280C9495548800081D105C4DF838004A08751D247020408102030B18004606250D5112040607401F1F7212001E8639CF49200010204084C2A';
wwv_flow_imp.g_varchar2_table(133) := '200198945365040810185D40FCBD0848007A1929FD244080000102130A480026C454150102044617107F3F0212807EC64A4F0910204080C064021280C9285544800081D105C4DF938004A0A7D1D257020408102030918004602248D5102040607401F1F7';
wwv_flow_imp.g_varchar2_table(134) := '252001E86BBCF49600010204084C22200198845125040810185D40FCBD0948007A1B31FD25408000010213084800264054050102044617107F7F021280FEC64C8F0910204080C0DD021280BB095540800081D105C4DFA38004A0C751D367020408102070';
wwv_flow_imp.g_varchar2_table(135) := 'A78004E04E40BB132040607401F1F7292001E873DCF49A0001020408DC252001B88BCFCE040810185D40FCBD0A48007A1D39FD26408000010277084800EEC0B32B0102044617107FBF0212807EC74ECF0910204080C0CD0212809BE9EC48800081D105C4';
wwv_flow_imp.g_varchar2_table(136) := 'DFB38004A0E7D1D377020408102070A38004E04638BB112040607401F1F72D2001E87BFCF49E0001020408DC242001B889CD4E040810185D40FCBD0B48007A1F41FD274080000102370848006E40B30B0102044617107FFF021280FEC750040408102040';
wwv_flow_imp.g_varchar2_table(137) := 'E06A0109C0D56476204080C0E802E2DF828004600BA32806020408102070A58004E04A30C509102030BA80F8B7212001D8C6388A8200010204085C252001B88A4B610204088C2E20FEAD084800B63292E220408000010257084800AEC05294000102A30B';
wwv_flow_imp.g_varchar2_table(138) := '887F3B021280ED8CA548081020408040B58004A09A4A410204088C2E20FE2D094800B6349A62214080000102950212804A28C508102030BA80F8B7252001D8D6788A86000102040854094800AA9814224080C0E802E2DF9A8004606B232A1E0204081020';
wwv_flow_imp.g_varchar2_table(139) := '50212001A8405284000102A30B887F7B021280ED8DA98808102040804051400250245280000102A30B887F8B0212802D8EAA980810204080404140025000B299000102A30B887F9B0212806D8EABA80810204080C0450109C0451E1B09102030BA80F8B7';
wwv_flow_imp.g_varchar2_table(140) := '2A2001D8EAC88A8B00010204085C1090005CC0B189000102A30B887FBB021280ED8EADC80810204080C0590109C0591A1B08102030BA80F8B72C2001D8F2E88A8D00010204089C1190009C81B19A000102A30B887FDB0212806D8FAFE80810204080C049';
wwv_flow_imp.g_varchar2_table(141) := '0109C049162B09102030BA80F8B72E2001D8FA088B8F00010204089C1090009C40B18A000102A30B887FFB021280ED8FB1080910204080C0130109C013122B08102030BA80F8471090008C30CA622440800001024702128023101F09102030BA80F8C710';
wwv_flow_imp.g_varchar2_table(142) := '90008C31CEA22440800001022F0948005EE2F081000102A30B887F140109C028232D4E02040810207020200138C0F096000102A30B887F1C0109C038632D520204081020F0424002F082C21B0204088C2E20FE91042400238DB6580910204080C0730109';
wwv_flow_imp.g_varchar2_table(143) := 'C073082F040810185D40FC63094800C61A6FD1122040800081470109C023831F040810185D40FCA3094800461B71F1122040800081070109C003827F040810185D40FCE3094800C61B73111320408000819D04C04140800081E105008C2820011871D4C5';
wwv_flow_imp.g_varchar2_table(144) := '4C80000102C30B4800863F0400102030BA80F8C71490008C39EEA22640800081C1052400831F00C22740607401F18F2A20011875E4C54D80000102430B4800861E7EC1132030BA80F8C71590008C3BF622274080008181052400030FBED00910185D40FC';
wwv_flow_imp.g_varchar2_table(145) := '230B4800461E7DB113204080C0B002128061875EE004088C2E20FEB105FE060000FFFF36D2A9E60000000649444154030094D7E20060CEAF460000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(10004568578411282349)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(10004569881663282353)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_conductor
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(10006916171503454379)
,p_name=>'ES_CONDUCTOR'
,p_static_id=>'es-conductor'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', 'SELECT 1 FROM conductores WHERE documento_id = :G_DOCUMENTO')).to_clob
,p_error_message=>unistr('Esta secci\00F3n es solo para conductores')
,p_version_scn=>'SH256:hp-gzt6p6zmMuSihWOXiG-6IX5CHr727jkz0c8617P4'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261101223019Z')
,p_updated_on=>wwv_flow_imp.dz('20261101223019Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authorizations/es_pasajero
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(10307058717113030307)
,p_name=>'ES_PASAJERO'
,p_static_id=>'es-pasajero'
,p_scheme_type=>'NATIVE_EXISTS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'sql_query', wwv_flow_string.join(wwv_flow_t_varchar2(
    'SELECT p.documento_id',
    'FROM pasajeros p',
    'INNER JOIN estudiantes e ON e.documento_id = p.documento_id',
    'WHERE LOWER(e.correo_institucional) = LOWER(:APP_USER)')))).to_clob
,p_error_message=>'Esta pagina es solo para pasajeros'
,p_version_scn=>'SH256:9AlpxL6urtEglQueLEVBhhXbhTbyt97M_TH0HjMm_is'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261102154225Z')
,p_updated_on=>wwv_flow_imp.dz('20261102154225Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_processes/cargar_g_documento
begin
wwv_flow_imp_shared.create_flow_process(
 p_id=>wwv_flow_imp.id(10006274009306411073)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_name=>'CARGAR_G_DOCUMENTO'
,p_static_id=>'cargar-g-documento'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'SELECT documento_id INTO :G_DOCUMENTO',
'FROM estudiantes',
'WHERE LOWER(correo_institucional) = LOWER(:APP_USER);',
'EXCEPTION',
'WHEN NO_DATA_FOUND THEN NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'G_DOCUMENTO'
,p_process_when_type=>'ITEM_IS_NULL'
,p_version_scn=>'SH256:fQ-q833HaG7E-IQBbO-bBo958OkjeE-c411zrW3s6Fw'
,p_created_on=>wwv_flow_imp.dz('20261101222306Z')
,p_updated_on=>wwv_flow_imp.dz('20261101222306Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/logic/application_items/g_documento
begin
wwv_flow_imp_shared.create_flow_item(
 p_id=>wwv_flow_imp.id(10005507917651354444)
,p_name=>'G_DOCUMENTO'
,p_protection_level=>'I'
,p_version_scn=>'SH256:kFHyZ_8fsUEXqP_6gTFruPXdNH16g00BZTsjhA-sOOg'
,p_created_on=>wwv_flow_imp.dz('20261101221339Z')
,p_updated_on=>wwv_flow_imp.dz('20261101221339Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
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
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(10004578425274282397)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(10004578425274282397)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(10004579117408282399)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(10004578702043282398)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/zonas
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(10007023424877468632)
,p_lov_name=>'ZONAS'
,p_static_id=>'zonas'
,p_lov_query=>'SELECT DISTINCT zona AS d, zona AS r FROM paradas ORDER BY 1'
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'R'
,p_display_column_name=>'D'
,p_version_scn=>'SH256:JoKetsi_cGGrQ6HYcJQsc5IPMVg2toIMeU9DSHkywjI'
,p_created_on=>wwv_flow_imp.dz('20261101223241Z')
,p_updated_on=>wwv_flow_imp.dz('20261101223241Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(10004570129732282354)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(10004564948591282339)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170132Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18561099937625960573)
,p_short_name=>'255'
,p_static_id=>'255'
,p_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>11
,p_created_on=>wwv_flow_imp.dz('20261129202948Z')
,p_updated_on=>wwv_flow_imp.dz('20261129202948Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10034657580884727518)
,p_short_name=>'Actualizar estado de viaje.'
,p_static_id=>'actualizar-estado-de-viaje'
,p_link=>'f?p=&APP_ID.:50:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>50
,p_created_on=>wwv_flow_imp.dz('20261102020230Z')
,p_updated_on=>wwv_flow_imp.dz('20261102020230Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18548770748681999114)
,p_short_name=>'Calificar pasajero'
,p_static_id=>'calificar-pasajero'
,p_link=>'f?p=&APP_ID.:240:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>240
,p_created_on=>wwv_flow_imp.dz('20261129194517Z')
,p_updated_on=>wwv_flow_imp.dz('20261129194517Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18447659520407330687)
,p_short_name=>unistr('Crear rese\00F1a')
,p_static_id=>unistr('crear-rese\00F1a')
,p_link=>'f?p=&APP_ID.:210:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>210
,p_created_on=>wwv_flow_imp.dz('20261129150713Z')
,p_updated_on=>wwv_flow_imp.dz('20261129150713Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18463536045559670929)
,p_short_name=>unistr('Editar rese\00F1a')
,p_static_id=>unistr('editar-rese\00F1a')
,p_link=>'f?p=&APP_ID.:220:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>220
,p_created_on=>wwv_flow_imp.dz('20261129160356Z')
,p_updated_on=>wwv_flow_imp.dz('20261129160356Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18561566627176966299)
,p_short_name=>unistr('Gestionar Rese\00F1a')
,p_static_id=>unistr('gestionar-rese\00F1a')
,p_link=>'f?p=&APP_ID.:255:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>255
,p_created_on=>wwv_flow_imp.dz('20261129203045Z')
,p_updated_on=>wwv_flow_imp.dz('20261129203045Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10031566200912635135)
,p_short_name=>'Gestionar solicitudes'
,p_static_id=>'gestionar-solicitudes'
,p_link=>'f?p=&APP_ID.:40:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>40
,p_created_on=>wwv_flow_imp.dz('20261102014706Z')
,p_updated_on=>wwv_flow_imp.dz('20261102014706Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10036853015427179596)
,p_short_name=>'Historial de viajes'
,p_static_id=>'historial-de-viajes'
,p_link=>'f?p=&APP_ID.:60:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>60
,p_created_on=>wwv_flow_imp.dz('20261102021358Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021358Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10004565145515282339)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18463056298610649739)
,p_short_name=>unistr('Mis rese\00F1as')
,p_static_id=>unistr('mis-rese\00F1as')
,p_link=>'f?p=&APP_ID.:200:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>200
,p_created_on=>wwv_flow_imp.dz('20261129160024Z')
,p_updated_on=>wwv_flow_imp.dz('20261129160024Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18858833006238342058)
,p_short_name=>'Perfil comparativo de conductores por universidad'
,p_static_id=>'perfil-comparativo-de-conductores-por-universidad'
,p_link=>'f?p=&APP_ID.:302:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>302
,p_created_on=>wwv_flow_imp.dz('20261130170003Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170003Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10023911752767416447)
,p_short_name=>'Publicar Viaje'
,p_static_id=>'publicar-viaje'
,p_link=>'f?p=&APP_ID.:30:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>30
,p_created_on=>wwv_flow_imp.dz('20261102011039Z')
,p_updated_on=>wwv_flow_imp.dz('20261102011039Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10019528064280712373)
,p_short_name=>'Registrar vehiculo'
,p_static_id=>'registrar-vehiculo'
,p_link=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>20
,p_created_on=>wwv_flow_imp.dz('20261102005605Z')
,p_updated_on=>wwv_flow_imp.dz('20261102005605Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18465800055933728962)
,p_short_name=>unistr('Rese\00F1as de un conductor')
,p_static_id=>unistr('rese\00F1as-de-un-conductor')
,p_link=>'f?p=&APP_ID.:230:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>230
,p_created_on=>wwv_flow_imp.dz('20261129161336Z')
,p_updated_on=>wwv_flow_imp.dz('20261129161336Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18552139354775049135)
,p_short_name=>unistr('Rese\00F1as recibidas')
,p_static_id=>unistr('rese\00F1as-recibidas')
,p_link=>'f?p=&APP_ID.:250:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>250
,p_created_on=>wwv_flow_imp.dz('20261129195338Z')
,p_updated_on=>wwv_flow_imp.dz('20261129195338Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10432072310475251879)
,p_short_name=>'RFA1 - Tablero de Conductores'
,p_static_id=>'rfa1-tablero-de-conductores'
,p_link=>'f?p=&APP_ID.:123:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>123
,p_created_on=>wwv_flow_imp.dz('20261103003921Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003921Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18859025055785347036)
,p_short_name=>'RFA1 - Tablero de Reputacion de conductor'
,p_static_id=>'rfa1-tablero-de-reputacion-de-conductor'
,p_link=>'f?p=&APP_ID.:303:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>303
,p_created_on=>wwv_flow_imp.dz('20261130170053Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170053Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10434605652665883332)
,p_short_name=>'RFA2 - Tablero de Pasajeros'
,p_static_id=>'rfa2-tablero-de-pasajeros'
,p_link=>'f?p=&APP_ID.:124:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>124
,p_created_on=>wwv_flow_imp.dz('20261103004148Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18859091491184350948)
,p_short_name=>'RFA2 - Tablero de reputacion del pasajero'
,p_static_id=>'rfa2-tablero-de-reputacion-del-pasajero'
,p_link=>'f?p=&APP_ID.:304:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>304
,p_created_on=>wwv_flow_imp.dz('20261130170132Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170132Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10404176937866541535)
,p_short_name=>'RFC1 - Demanda por localidad'
,p_static_id=>'rfc1-demanda-por-localidad'
,p_link=>'f?p=&APP_ID.:120:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>120
,p_created_on=>wwv_flow_imp.dz('20261102205810Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205810Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18858718128933334836)
,p_short_name=>'RFC1 - Top 10 conductores'
,p_static_id=>'rfc1-top-10-conductores'
,p_link=>'f?p=&APP_ID.:300:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>300
,p_created_on=>wwv_flow_imp.dz('20261130165851Z')
,p_updated_on=>wwv_flow_imp.dz('20261130165851Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(18859730169827644428)
,p_short_name=>'RFC2 - Evolucion de la reputacion de un conductor'
,p_static_id=>'rfc2-evolucion-de-la-reputacion-de-un-conductor'
,p_link=>'f?p=&APP_ID.:301:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>301
,p_created_on=>wwv_flow_imp.dz('20261130165931Z')
,p_updated_on=>wwv_flow_imp.dz('20261130165931Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10409345748096813760)
,p_short_name=>'RFC2 - Ingresos por localidad'
,p_static_id=>'rfc2-ingresos-por-localidad'
,p_link=>'f?p=&APP_ID.:121:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>121
,p_created_on=>wwv_flow_imp.dz('20261102214333Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214333Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(10423160355894621024)
,p_short_name=>'RFC3 - Viajes por Conductor'
,p_static_id=>'rfc3-viajes-por-conductor'
,p_link=>'f?p=&APP_ID.:122:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>122
,p_created_on=>wwv_flow_imp.dz('20261102225412Z')
,p_updated_on=>wwv_flow_imp.dz('20261102225412Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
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
 p_id=>wwv_flow_imp.id(10004565800367282340)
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
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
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
 p_id=>wwv_flow_imp.id(10004564268183282337)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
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
prompt --application/shared_components/security/authentications/login_wheels_alpes
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(10005108465195708326)
,p_name=>'Login Wheels Alpes'
,p_static_id=>'login-wheels-alpes'
,p_scheme_type=>'NATIVE_CUSTOM'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'authentication_function', 'fn_autenticar',
  'enable_legacy_attributes', 'N')).to_clob
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:NEuXjYldYGply4xjgn4bAFB5jA4Yf6HBEqSPi-HDg50'
,p_created_on=>wwv_flow_imp.dz('20261101220845Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220902Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(10004564596657282338)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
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
,p_created_on=>wwv_flow_imp.dz('20261101220138Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261101220138Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'Wheels Alpes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261101222633Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10004577744654282396)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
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
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Registro Conductor'
,p_alias=>'REGISTRO-CONDUCTOR'
,p_step_title=>'Registro Conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261101223523Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1879756175530930610)
,p_plug_name=>'Registro de conductor'
,p_static_id=>'registro-de-conductor'
,p_title=>'Registro de conductor'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101224016Z')
,p_updated_on=>wwv_flow_imp.dz('20261101224016Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1879757068886930619)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_button_name=>'BUTTON_REGISTRAR'
,p_static_id=>'button-registrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Registrarme'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(1879757288823930621)
,p_branch_name=>'Ir al login'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:10::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(1879757068886930619)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756415086930613)
,p_name=>'P10_APELLIDOS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Apellidos'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756876128930617)
,p_name=>'P10_CELULAR'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Celular'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756994314930618)
,p_name=>'P10_CLAVE'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Clave'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756775612930616)
,p_name=>'P10_CORREO'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Correo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756275575930611)
,p_name=>'P10_DOCUMENTO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Documento'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756334193930612)
,p_name=>'P10_NOMBRE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Nombre'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756609370930615)
,p_name=>'P10_PROGRAMA'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Programa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879756588045930614)
,p_name=>'P10_UNIVERSIDAD'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(1879756175530930610)
,p_prompt=>'Universidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1879757199798930620)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Registrar Conductor'
,p_static_id=>'registrar-conductor'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_existe NUMBER;',
'BEGIN',
'  SELECT COUNT(*) INTO v_existe FROM estudiantes WHERE documento_id = :P10_DOCUMENTO;',
'  IF v_existe = 0 THEN',
'    INSERT INTO estudiantes (documento_id, nombre, apellidos, universidad, programa,',
'                             correo_institucional, celular, contrasena_hash)',
'    VALUES (:P10_DOCUMENTO, :P10_NOMBRE, :P10_APELLIDOS, :P10_UNIVERSIDAD, :P10_PROGRAMA,',
'            :P10_CORREO, :P10_CELULAR, RAWTOHEX(STANDARD_HASH(:P10_CLAVE, ''SHA256'')));',
'  END IF;',
'  INSERT INTO conductores (documento_id) VALUES (:P10_DOCUMENTO);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1879757068886930619)
,p_process_success_message=>'Registro exitoso.'
,p_internal_uid=>1879757199798930620
,p_created_on=>wwv_flow_imp.dz('20261101231413Z')
,p_updated_on=>wwv_flow_imp.dz('20261101231413Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'255'
,p_step_title=>'255'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'11'
,p_created_on=>wwv_flow_imp.dz('20261129202948Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129202948Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18561099391240960564)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129202948Z')
,p_updated_on=>wwv_flow_imp.dz('20261129202948Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Registrar vehiculo'
,p_alias=>'REGISTRAR-VEHICULO'
,p_step_title=>'Registrar vehiculo'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102005605Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102210528Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10019526920865712336)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102005605Z')
,p_updated_on=>wwv_flow_imp.dz('20261102005605Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1879757325285930622)
,p_plug_name=>'Registrar Vehiculo'
,p_static_id=>'registrar-vehiculo'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1879758085744930629)
,p_button_sequence=>70
,p_button_plug_id=>wwv_flow_imp.id(1879757325285930622)
,p_button_name=>'BUTTON_REG_VEH'
,p_static_id=>'button-reg-veh'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Registrar Vehiculo'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879757753678930626)
,p_name=>'P20_ANIO'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(1879757325285930622)
,p_prompt=>'Anio'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879757805028930627)
,p_name=>'P20_COLOR'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(1879757325285930622)
,p_prompt=>'Color'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879757941155930628)
,p_name=>'P20_CUPOS'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(1879757325285930622)
,p_prompt=>'Cupos'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879757512060930624)
,p_name=>'P20_MARCA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(1879757325285930622)
,p_prompt=>'Marca'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879757687082930625)
,p_name=>'P20_MODELO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(1879757325285930622)
,p_prompt=>'Modelo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879757492759930623)
,p_name=>'P20_PLACA'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1879757325285930622)
,p_prompt=>'Placa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102010107Z')
,p_updated_on=>wwv_flow_imp.dz('20261102010107Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1879758133518930630)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Registrar Vehiculo'
,p_static_id=>'registrar-vehiculo'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'INSERT INTO vehiculos (placa, marca, modelo, anio, color, cupos_disponibles, conductor_id)',
'VALUES (UPPER(:P20_PLACA), :P20_MARCA, :P20_MODELO, :P20_ANIO, :P20_COLOR, :P20_CUPOS, :G_DOCUMENTO);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1879758085744930629)
,p_process_success_message=>'Vehiculo Registrado'
,p_internal_uid=>1879758133518930630
,p_created_on=>wwv_flow_imp.dz('20261102010256Z')
,p_updated_on=>wwv_flow_imp.dz('20261102210528Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00030
begin
wwv_flow_imp_page.create_page(
 p_id=>30
,p_name=>'Publicar Viaje'
,p_alias=>'PUBLICAR-VIAJE'
,p_step_title=>'Publicar Viaje'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102011039Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103003753Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10023908768111416401)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102011039Z')
,p_updated_on=>wwv_flow_imp.dz('20261102011039Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1879758298593930631)
,p_plug_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_title=>'Publicar viaje'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1879759686195930645)
,p_button_sequence=>140
,p_button_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_button_name=>'BUTTON_PUBLICAR'
,p_static_id=>'button-publicar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Publicar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879758951829930638)
,p_name=>'P30_CUPOS'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Cupos'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879758792776930636)
,p_name=>'P30_DISTANCIA'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Distancia'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879758443596930633)
,p_name=>'P30_FECHA_SALIDA'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Fecha Salida'
,p_format_mask=>'DD/MM/YYYY HH24:MI'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879758505147930634)
,p_name=>'P30_ORIGEN'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Origen'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879759066824930639)
,p_name=>'P30_PARADA1'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Parada1'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879759271293930641)
,p_name=>'P30_PARADA2'
,p_item_sequence=>100
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Parada2'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215341Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879759499756930643)
,p_name=>'P30_PARADA3'
,p_item_sequence=>120
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Parada3'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215341Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879758389926930632)
,p_name=>'P30_PLACA'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Placa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'SELECT placa AS d, placa AS r FROM vehiculos WHERE conductor_id = :G_DOCUMENTO ORDER BY 1'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214912Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879758651522930635)
,p_name=>'P30_RUTA'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Ruta'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879758892466930637)
,p_name=>'P30_TARIFA'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Tarifa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879759106842930640)
,p_name=>'P30_ZONA1'
,p_is_required=>true
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Zona1'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'ZONAS'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102013054Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879759311339930642)
,p_name=>'P30_ZONA2'
,p_item_sequence=>110
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Zona2'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'ZONAS'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Sin parada -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215341Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1879759533864930644)
,p_name=>'P30_ZONA3'
,p_item_sequence=>130
,p_item_plug_id=>wwv_flow_imp.id(1879758298593930631)
,p_prompt=>'Zona3'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'ZONAS'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Sin parada -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215341Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1879759728442930646)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Publicar viaje'
,p_static_id=>'publicar-viaje'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_cupos_veh NUMBER;',
'  v_id        NUMBER;',
'  v_salida    DATE;',
'  v_doc       VARCHAR2(20);',
'BEGIN',
'  v_salida := TO_DATE(:P30_FECHA_SALIDA, ''DD/MM/YYYY HH24:MI'');',
'',
'  IF v_salida <= SYSDATE THEN',
'    RAISE_APPLICATION_ERROR(-20010, ''La fecha de salida debe ser futura.'');',
'  END IF;',
'',
'  BEGIN',
'    SELECT documento_id INTO v_doc',
'    FROM estudiantes',
'    WHERE documento_id = :APP_USER OR UPPER(CORREO_INSTITUCIONAL) = UPPER(:APP_USER);',
'  EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
unistr('      RAISE_APPLICATION_ERROR(-20015, ''No se encontr\00F3 un estudiante asociado al usuario de sesi\00F3n: '' || :APP_USER);'),
'  END;',
'',
'  BEGIN',
'    SELECT cupos_disponibles INTO v_cupos_veh',
'    FROM vehiculos',
'    WHERE placa = :P30_PLACA AND conductor_id = v_doc;',
'  EXCEPTION',
'    WHEN NO_DATA_FOUND THEN',
unistr('      RAISE_APPLICATION_ERROR(-20012, ''El veh\00EDculo '' || :P30_PLACA || '' no est\00E1 registrado a tu nombre.'');'),
'  END;',
'',
'  IF :P30_CUPOS < 1 OR :P30_CUPOS > v_cupos_veh THEN',
'    RAISE_APPLICATION_ERROR(-20011, ''Los cupos deben estar entre 1 y '' || v_cupos_veh);',
'  END IF;',
'',
'  INSERT INTO viajes (placa_vehiculo, fecha_hora_salida, punto_origen, ruta_general,',
'                      distancia_km, tarifa, estado, cupos_disponibles)',
'  VALUES (:P30_PLACA, v_salida, :P30_ORIGEN, :P30_RUTA,',
'          :P30_DISTANCIA, :P30_TARIFA, ''programado'', :P30_CUPOS);',
'',
'  SELECT MAX(id_viaje) INTO v_id',
'  FROM viajes',
'  WHERE placa_vehiculo = :P30_PLACA;',
'',
'  INSERT INTO paradas (orden_parada, descripcion, zona, id_viaje)',
'  VALUES (1, :P30_PARADA1, :P30_ZONA1, v_id);',
'',
'  IF :P30_PARADA2 IS NOT NULL THEN',
'    INSERT INTO paradas (orden_parada, descripcion, zona, id_viaje)',
'    VALUES (2, :P30_PARADA2, :P30_ZONA2, v_id);',
'  END IF;',
'',
'  IF :P30_PARADA3 IS NOT NULL THEN',
'    INSERT INTO paradas (orden_parada, descripcion, zona, id_viaje)',
'    VALUES (3, :P30_PARADA3, :P30_ZONA3, v_id);',
'  END IF;',
'END;',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1879759686195930645)
,p_process_success_message=>'Viaje publicado'
,p_internal_uid=>1879759728442930646
,p_created_on=>wwv_flow_imp.dz('20261102013054Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003753Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00040
begin
wwv_flow_imp_page.create_page(
 p_id=>40
,p_name=>'Gestionar solicitudes'
,p_alias=>'GESTIONAR-SOLICITUDES'
,p_step_title=>'Gestionar solicitudes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261102014706Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103003848Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10031564282822635073)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102014706Z')
,p_updated_on=>wwv_flow_imp.dz('20261102014706Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10031856854731646507)
,p_plug_name=>'Responder solicitudes'
,p_static_id=>'responder-solicitudes'
,p_title=>'Responder solicitudes'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015849Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1879759824874930647)
,p_plug_name=>'Solicitudes pendientes'
,p_static_id=>'solicitudes-pendientes'
,p_title=>'Solicitudes pendientes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.id_solicitud,',
'       s.estado_solicitud,',
'       s.fecha_solicitud,',
'       p.descripcion AS parada,',
'       v.id_viaje,',
'       v.placa_vehiculo,',
'       s.id_parada',
'FROM solicitudes s',
'INNER JOIN paradas p ON p.id_parada = s.id_parada',
'INNER JOIN viajes v ON v.id_viaje = p.id_viaje',
'INNER JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'INNER JOIN estudiantes e ON ve.conductor_id = e.documento_id',
'WHERE (ve.conductor_id = :APP_USER OR UPPER(e.correo_institucional) = UPPER(:APP_USER))',
'  AND s.estado_solicitud = ''pendiente'';'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Solicitudes pendientes'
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
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102225440Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(1879759936840930648)
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>1879759936840930648
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102225440Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031859149224646530)
,p_db_column_name=>'ESTADO_SOLICITUD'
,p_display_order=>90
,p_column_identifier=>'I'
,p_column_label=>'Estado Solicitud'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102224736Z')
,p_updated_on=>wwv_flow_imp.dz('20261102224736Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031856796450646506)
,p_db_column_name=>'FECHA_SOLICITUD'
,p_display_order=>80
,p_column_identifier=>'F'
,p_column_label=>'Fecha Solicitud'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102015850Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015850Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031859495680646533)
,p_db_column_name=>'ID_PARADA'
,p_display_order=>120
,p_column_identifier=>'L'
,p_column_label=>'Id Parada'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102224736Z')
,p_updated_on=>wwv_flow_imp.dz('20261102224736Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(1879760099842930649)
,p_db_column_name=>'ID_SOLICITUD'
,p_display_order=>10
,p_column_identifier=>'G'
,p_column_label=>'Id Solicitud'
,p_column_link=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.::P40_ID_SOLICITUD:#ID_SOLICITUD#'
,p_column_linktext=>'#ID_SOLICITUD#'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102015850Z')
,p_updated_on=>wwv_flow_imp.dz('20261102225440Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031856287601646501)
,p_db_column_name=>'ID_VIAJE'
,p_display_order=>30
,p_column_identifier=>'A'
,p_column_label=>'Id Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015849Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031859237206646531)
,p_db_column_name=>'PARADA'
,p_display_order=>100
,p_column_identifier=>'J'
,p_column_label=>'Parada'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102224736Z')
,p_updated_on=>wwv_flow_imp.dz('20261102224736Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031859353266646532)
,p_db_column_name=>'PLACA_VEHICULO'
,p_display_order=>110
,p_column_identifier=>'K'
,p_column_label=>'Placa Vehiculo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102224736Z')
,p_updated_on=>wwv_flow_imp.dz('20261102224736Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10419110402991533233)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_SOLICITUD:ID_VIAJE:FECHA_SOLICITUD'
,p_created_on=>wwv_flow_imp.dz('20261102223934Z')
,p_updated_on=>wwv_flow_imp.dz('20261102224736Z')
,p_created_by=>'NUEVO1@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10031857101701646510)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10031856854731646507)
,p_button_name=>'BUTTON_RESPONDER'
,p_static_id=>'button-responder'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Responder'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015849Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10031857379916646512)
,p_branch_name=>'Volver a gestionar'
,p_branch_action=>'f?p=&APP_ID.:40:&SESSION.::&DEBUG.:40::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(10031857101701646510)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015849Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10031857003716646509)
,p_name=>'P40_ACCION'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10031856854731646507)
,p_prompt=>'Accion'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC:Aceptar;ACEPTAR,Rechazar;RECHAZAR'
,p_lov_display_null=>'YES'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '1',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015849Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10031856948420646508)
,p_name=>'P40_ID_SOLICITUD'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10031856854731646507)
,p_prompt=>'Id Solicitud'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Solicitud ''||s.id_solicitud||'' - ''||e.nombre||'' ''||e.apellidos||'' (viaje ''||v.id_viaje||'')'' d,',
'            s.id_solicitud r',
'     FROM solicitudes s',
'     JOIN paradas p     ON p.id_parada = s.id_parada',
'     JOIN viajes v      ON v.id_viaje = p.id_viaje',
'     JOIN vehiculos ve  ON ve.placa = v.placa_vehiculo',
'     JOIN estudiantes e ON e.documento_id = s.documento_id',
'     WHERE ve.conductor_id = :APP_USER',
'       AND s.estado_solicitud = ''pendiente'' AND v.estado = ''programado''',
'     ORDER BY s.fecha_solicitud'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261102015849Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10031857201681646511)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Responder solicitud'
,p_static_id=>'responder-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_viaje   NUMBER;',
'  v_cupos   NUMBER;',
'  v_est_v   VARCHAR2(20);',
'  v_est_s   VARCHAR2(20);',
'BEGIN',
'',
'  SELECT v.id_viaje, v.cupos_disponibles, v.estado, s.estado_solicitud  ',
'  INTO v_viaje, v_cupos, v_est_v, v_est_s  ',
'  FROM solicitudes s  ',
'  INNER JOIN paradas p ON p.id_parada = s.id_parada  ',
'  INNER JOIN viajes v ON v.id_viaje = p.id_viaje  ',
'  INNER JOIN vehiculos ve ON ve.placa = v.placa_vehiculo  ',
'  INNER JOIN estudiantes e ON ve.conductor_id = e.documento_id',
'  WHERE s.id_solicitud = :P40_ID_SOLICITUD    ',
'    AND (ve.conductor_id = :APP_USER OR UPPER(e.correo_institucional) = UPPER(:APP_USER));',
'',
'  IF v_est_s <> ''pendiente'' THEN',
'    RAISE_APPLICATION_ERROR(-20020, ''La solicitud ya fue respondida.'');',
'  END IF;',
'',
'  IF v_est_v <> ''programado'' THEN',
'    RAISE_APPLICATION_ERROR(-20021, ''El viaje ya no admite cambios.'');',
'  END IF;',
'',
'  IF :P40_ACCION = ''ACEPTAR'' THEN',
'    IF v_cupos < 1 THEN',
'      RAISE_APPLICATION_ERROR(-20022, ''No hay cupos disponibles.'');',
'    END IF;',
'    ',
'    UPDATE solicitudes    ',
'    SET estado_solicitud = ''aceptada'', fecha_respuesta = SYSDATE    ',
'    WHERE id_solicitud = :P40_ID_SOLICITUD;',
'',
'    UPDATE viajes    ',
'    SET cupos_disponibles = cupos_disponibles - 1    ',
'    WHERE id_viaje = v_viaje;',
'    ',
'  ELSE',
'    UPDATE solicitudes    ',
'    SET estado_solicitud = ''rechazada'', fecha_respuesta = SYSDATE    ',
'    WHERE id_solicitud = :P40_ID_SOLICITUD;',
'  END IF;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10031857101701646510)
,p_process_success_message=>'Solicitud procesada.'
,p_internal_uid=>10031857201681646511
,p_created_on=>wwv_flow_imp.dz('20261102015849Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003848Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00050
begin
wwv_flow_imp_page.create_page(
 p_id=>50
,p_name=>'Actualizar estado de viaje.'
,p_alias=>'ACTUALIZAR-ESTADO-DE-VIAJE'
,p_step_title=>'Actualizar estado de viaje.'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102020230Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103004126Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10031857439400646513)
,p_plug_name=>'Actualizar estado'
,p_static_id=>'actualizar-estado'
,p_title=>'Actualizar estado'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102020625Z')
,p_updated_on=>wwv_flow_imp.dz('20261102020625Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10034656986935727486)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102020230Z')
,p_updated_on=>wwv_flow_imp.dz('20261102020230Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10031857929503646518)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10031857439400646513)
,p_button_name=>'BUTTON_ACTUALIZAR'
,p_static_id=>'button-actualizar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Actualizar Estado'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102021156Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021156Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10031857526168646514)
,p_name=>'P50_ID_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10031857439400646513)
,p_prompt=>'Id Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT v.id_viaje || '' - '' || v.punto_origen || '' ('' || v.placa_vehiculo || '')'' as d, ',
'       v.id_viaje as r',
'FROM viajes v',
'INNER JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'INNER JOIN estudiantes e ON ve.conductor_id = e.documento_id',
'WHERE (ve.conductor_id = :APP_USER OR UPPER(e.CORREO_INSTITUCIONAL) = UPPER(:APP_USER))',
'  AND v.estado NOT IN (''completado'', ''cancelado'');'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-Seleccione un viaje-'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102020625Z')
,p_updated_on=>wwv_flow_imp.dz('20261102232412Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10031857616412646515)
,p_name=>'P50_NUEVO_EATDO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10031857439400646513)
,p_prompt=>'Nuevo Eatdo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:En curso;en curso,Completado;completado,Cancelado;cancelado'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102020957Z')
,p_updated_on=>wwv_flow_imp.dz('20261102020957Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10031858078529646519)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Actualizar estado'
,p_static_id=>'actualizar-estado'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'',
'',
'',
'',
'',
'',
'DECLARE',
'  v_estado VARCHAR2(20);',
'  v_sal    DATE;',
'BEGIN',
'',
'  SELECT v.estado, v.fecha_hora_salida',
'  INTO v_estado, v_sal',
'  FROM viajes v',
'  INNER JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'  INNER JOIN estudiantes e ON ve.conductor_id = e.documento_id',
'  WHERE v.id_viaje = :P50_ID_VIAJE',
'    AND (ve.conductor_id = :APP_USER OR UPPER(e.CORREO_INSTITUCIONAL) = UPPER(:APP_USER));',
'',
'  IF v_estado IN (''completado'', ''cancelado'') THEN',
'    RAISE_APPLICATION_ERROR(-20030, ''No se puede modificar un viaje '' || v_estado || ''.'');',
'  END IF;',
'',
'',
'  IF :P50_NUEVO_EATDO = ''en curso'' THEN',
'    IF v_estado <> ''programado'' THEN',
'      RAISE_APPLICATION_ERROR(-20031, ''Secuencia invalida: solo un viaje programado pasa a en curso.'');',
'    END IF;',
'',
'    UPDATE viajes',
'    SET estado = ''en curso''',
'    WHERE id_viaje = :P50_ID_VIAJE;',
'  END IF;',
'',
'',
'  IF :P50_NUEVO_EATDO = ''completado'' THEN',
'    IF v_estado <> ''en curso'' THEN',
'      RAISE_APPLICATION_ERROR(-20032, ''Secuencia invalida: solo un viaje en curso pasa a completado.'');',
'    END IF;',
'',
'    UPDATE viajes',
'    SET estado = ''completado'',',
'        fecha_hora_llegada = GREATEST(SYSDATE, v_sal + 1/1440)',
'    WHERE id_viaje = :P50_ID_VIAJE;',
'  END IF;',
'',
'  IF :P50_NUEVO_EATDO = ''cancelado'' THEN',
'    IF v_estado = ''en curso'' THEN',
unistr('      RAISE_APPLICATION_ERROR(-20034, ''No se puede cancelar un viaje que ya est\00E1 en curso.'');'),
'    END IF;',
'',
'    IF SYSDATE > v_sal - 2/24 THEN',
'      RAISE_APPLICATION_ERROR(-20033, ''Solo se puede cancelar con al menos 2 horas de anticipacion.'');',
'    END IF;',
'',
'    UPDATE viajes',
'    SET estado = ''cancelado''',
'    WHERE id_viaje = :P50_ID_VIAJE;',
'',
'    UPDATE solicitudes',
'    SET estado_solicitud = ''cancelada''',
'    WHERE estado_solicitud IN (''pendiente'', ''aceptada'')',
'      AND id_parada IN (SELECT id_parada FROM paradas WHERE id_viaje = :P50_ID_VIAJE);',
'  END IF;',
'END;',
'',
'',
''))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10031857929503646518)
,p_process_success_message=>'Estado actualizado'
,p_internal_uid=>10031858078529646519
,p_created_on=>wwv_flow_imp.dz('20261102021156Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004126Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00060
begin
wwv_flow_imp_page.create_page(
 p_id=>60
,p_name=>'Historial de viajes'
,p_alias=>'HISTORIAL-DE-VIAJES'
,p_step_title=>'Historial de viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261102021357Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102234855Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10036852585670179556)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102021358Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021358Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10031858193146646520)
,p_plug_name=>'Viajes'
,p_static_id=>'viajes'
,p_title=>'Mis viajes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT v.id_viaje, ',
'       v.fecha_hora_salida, ',
'       v.punto_origen, ',
'       v.ruta_general,          ',
'       v.tarifa, ',
'       v.estado, ',
'       v.cupos_disponibles,          ',
'       (SELECT LISTAGG(e.nombre||'' ''||e.apellidos, '', '') WITHIN GROUP (ORDER BY e.nombre)           ',
'        FROM solicitudes s           ',
'        JOIN paradas p ON p.id_parada = s.id_parada           ',
'        JOIN estudiantes e ON e.documento_id = s.documento_id           ',
'        WHERE p.id_viaje = v.id_viaje AND s.estado_solicitud = ''aceptada'') AS pasajeros_confirmados   ',
'FROM viajes v ',
'JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'JOIN estudiantes e ON ve.conductor_id = e.documento_id',
'WHERE (ve.conductor_id = :APP_USER OR UPPER(e.CORREO_INSTITUCIONAL) = UPPER(:APP_USER))',
'ORDER BY v.fecha_hora_salida DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Mis viajes'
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
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102234855Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10031858226345646521)
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>10031858226345646521
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102230137Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'EST5@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031858983683646528)
,p_db_column_name=>'CUPOS_DISPONIBLES'
,p_display_order=>70
,p_column_identifier=>'G'
,p_column_label=>'Cupos Disponibles'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031858858794646527)
,p_db_column_name=>'ESTADO'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Estado'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031858483210646523)
,p_db_column_name=>'FECHA_HORA_SALIDA'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Fecha Hora Salida'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_format_mask=>'DD/MM/YYYY HH24:MI'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031858386963646522)
,p_db_column_name=>'ID_VIAJE'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Id Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031859070566646529)
,p_db_column_name=>'PASAJEROS_CONFIRMADOS'
,p_display_order=>80
,p_column_identifier=>'H'
,p_column_label=>'Pasajeros Confirmados'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031858571219646524)
,p_db_column_name=>'PUNTO_ORIGEN'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Punto Origen'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031858681913646525)
,p_db_column_name=>'RUTA_GENERAL'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Ruta General'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10031858790208646526)
,p_db_column_name=>'TARIFA'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Tarifa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102021527Z')
,p_updated_on=>wwv_flow_imp.dz('20261102021527Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10423470594939665540)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_VIAJE:FECHA_HORA_SALIDA:PUNTO_ORIGEN:RUTA_GENERAL:TARIFA:ESTADO:CUPOS_DISPONIBLES:PASAJEROS_CONFIRMADOS'
,p_created_on=>wwv_flow_imp.dz('20261102230137Z')
,p_updated_on=>wwv_flow_imp.dz('20261102230137Z')
,p_created_by=>'EST5@UNIANDES.EDU.CO'
,p_updated_by=>'EST5@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00070
begin
wwv_flow_imp_page.create_page(
 p_id=>70
,p_name=>'Crear Cuenta Pasajero'
,p_alias=>'CREAR-CUENTA-PASAJERO'
,p_step_title=>'Crear Cuenta Pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102140800Z')
,p_created_by=>'S.MONROYF'
,p_last_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(12160258381885983595)
,p_plug_name=>'Crear cuenta pasajero'
,p_static_id=>'registro-de-conductor'
,p_title=>'Crear cuenta pasajero'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140737Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10280503564105053020)
,p_button_sequence=>90
,p_button_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_button_name=>'BUTTON_REGISTRAR'
,p_static_id=>'button-registrar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Registrarme'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10280507033184053025)
,p_branch_name=>'Ir al login'
,p_branch_action=>'f?p=&APP_ID.:9999:&SESSION.::&DEBUG.:70::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(10280503564105053020)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260358673983634)
,p_name=>'P70_APELLIDOS'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Apellidos'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260819715983638)
,p_name=>'P70_CELULAR'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Celular'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260937901983639)
,p_name=>'P70_CLAVE'
,p_is_required=>true
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Clave'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260719199983637)
,p_name=>'P70_CORREO'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Correo'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260219162983632)
,p_name=>'P70_DOCUMENTO'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Documento'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260277780983633)
,p_name=>'P70_NOMBRE'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Nombre'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260552957983636)
,p_name=>'P70_PROGRAMA'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Programa'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(12160260531632983635)
,p_name=>'P70_UNIVERSIDAD'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(12160258381885983595)
,p_prompt=>'Universidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140325Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10280506511953053024)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Crear cuenta pasajero'
,p_static_id=>'registrar-conductor'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_existe NUMBER;',
'BEGIN',
'  SELECT COUNT(*) INTO v_existe FROM estudiantes WHERE documento_id = :P70_DOCUMENTO;',
'  IF v_existe = 0 THEN',
'    INSERT INTO estudiantes (documento_id, nombre, apellidos, universidad, programa,',
'                             correo_institucional, celular, contrasena_hash)',
'    VALUES (:P70_DOCUMENTO, :P70_NOMBRE, :P70_APELLIDOS, :P70_UNIVERSIDAD, :P70_PROGRAMA,',
'            :P70_CORREO, :P70_CELULAR, RAWTOHEX(STANDARD_HASH(:P70_CLAVE, ''SHA256'')));',
'  END IF;',
'  INSERT INTO pasajeros (documento_id) VALUES (:P70_DOCUMENTO);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10280503564105053020)
,p_process_success_message=>'Registro exitoso.'
,p_internal_uid=>10280506511953053024
,p_created_on=>wwv_flow_imp.dz('20261102140325Z')
,p_updated_on=>wwv_flow_imp.dz('20261102140800Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
end;
/
prompt --application/pages/page_00080
begin
wwv_flow_imp_page.create_page(
 p_id=>80
,p_name=>'Mi Cuenta'
,p_alias=>'MI-CUENTA'
,p_step_title=>'Mi Cuenta'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10307058717113030307)
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261102141911Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102154450Z')
,p_created_by=>'S.MONROYF'
,p_last_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10286367809839147775)
,p_plug_name=>'Mi Cuenta'
,p_static_id=>'mi-cuenta'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ESTUDIANTES'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10286373779646147809)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_button_redirect_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10286374680941147810)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'CHANGE'
,p_button_condition=>'P80_DOCUMENTO_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(10286375437437147810)
,p_branch_action=>'f?p=&APP_ID.:80:&APP_SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>1
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10286368977290147805)
,p_name=>'P80_APELLIDOS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_item_source_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_prompt=>'Apellidos'
,p_source=>'APELLIDOS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10286370539334147806)
,p_name=>'P80_CELULAR'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_item_source_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_prompt=>'Celular'
,p_source=>'CELULAR'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>15
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10286370127714147806)
,p_name=>'P80_CORREO_INSTITUCIONAL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_item_source_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_prompt=>'Correo Institucional'
,p_source=>'CORREO_INSTITUCIONAL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>150
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10286368164672147804)
,p_name=>'P80_DOCUMENTO_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_item_source_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_source=>'DOCUMENTO_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10286368545011147804)
,p_name=>'P80_NOMBRE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_item_source_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_prompt=>'Nombre'
,p_source=>'NOMBRE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10286369787727147806)
,p_name=>'P80_PROGRAMA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_item_source_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_prompt=>'Programa'
,p_source=>'PROGRAMA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10286369315811147805)
,p_name=>'P80_UNIVERSIDAD'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_item_source_plug_id=>wwv_flow_imp.id(10286367809839147775)
,p_prompt=>'Universidad'
,p_source=>'UNIVERSIDAD'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1835539956178751538)
,p_process_sequence=>1
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cargar usuario'
,p_static_id=>'cargar-usuario'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'   SELECT documento_id INTO :P80_DOCUMENTO_ID',
'   FROM estudiantes',
'   WHERE LOWER(correo_institucional) = LOWER(:APP_USER);'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>1835539956178751538
,p_created_on=>wwv_flow_imp.dz('20261102142233Z')
,p_updated_on=>wwv_flow_imp.dz('20261102142233Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10286375851017147811)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(10286367809839147775)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Mi Cuenta'
,p_static_id=>'initialize-form-mi-cuenta'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>10286375851017147811
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10286376218483147812)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(10286367809839147775)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Mi Cuenta'
,p_static_id=>'process-form-mi-cuenta'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10286376218483147812
,p_created_on=>wwv_flow_imp.dz('20261102141913Z')
,p_updated_on=>wwv_flow_imp.dz('20261102141913Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
end;
/
prompt --application/pages/page_00090
begin
wwv_flow_imp_page.create_page(
 p_id=>90
,p_name=>'Buscar Viajes'
,p_alias=>'BUSCAR-VIAJES'
,p_step_title=>'Buscar Viajes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261102143703Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102145354Z')
,p_created_by=>'S.MONROYF'
,p_last_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10290919812380638486)
,p_plug_name=>'Buscar Viajes'
,p_static_id=>'buscar-viajes'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT v.id_viaje,',
'       v.fecha_hora_salida,',
'       v.ruta_general,',
'       v.punto_origen,',
'       p.orden_parada,',
'       p.zona AS punto_recogida,',
'       v.tarifa,',
'       v.cupos_disponibles,',
'       e.nombre AS conductor_nombre,',
'       e.apellidos AS conductor_apellidos,',
'       e.celular AS conductor_celular,',
'       ve.placa, ve.marca, ve.modelo, ve.color',
'FROM viajes v',
'JOIN paradas p ON p.id_viaje = v.id_viaje',
'JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'JOIN estudiantes e ON e.documento_id = ve.conductor_id',
'WHERE v.estado = ''programado''',
'  AND v.cupos_disponibles > 0',
'  AND (:P90_ZONA IS NULL OR p.zona = :P90_ZONA)',
'  AND (:P90_FECHA IS NULL OR TO_CHAR(v.fecha_hora_salida, ''DD/MM/YYYY'') = :P90_FECHA)',
'ORDER BY v.fecha_hora_salida, v.id_viaje, p.orden_parada'))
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
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102144547Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10290919915045638486)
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
,p_internal_uid=>10290919915045638486
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102144444Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290926936192638510)
,p_db_column_name=>'COLOR'
,p_display_order=>15
,p_column_identifier=>'O'
,p_column_label=>'Color'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290924943944638503)
,p_db_column_name=>'CONDUCTOR_APELLIDOS'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Conductor Apellidos'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290925382246638505)
,p_db_column_name=>'CONDUCTOR_CELULAR'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Conductor Celular'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290924515630638502)
,p_db_column_name=>'CONDUCTOR_NOMBRE'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Conductor Nombre'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290924168586638501)
,p_db_column_name=>'CUPOS_DISPONIBLES'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Cupos Disponibles'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290921695734638493)
,p_db_column_name=>'FECHA_HORA_SALIDA'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Fecha Hora Salida'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290921268113638490)
,p_db_column_name=>'ID_VIAJE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Id Viaje'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290926134569638507)
,p_db_column_name=>'MARCA'
,p_display_order=>13
,p_column_identifier=>'M'
,p_column_label=>'Marca'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290926579483638509)
,p_db_column_name=>'MODELO'
,p_display_order=>14
,p_column_identifier=>'N'
,p_column_label=>'Modelo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290922955613638497)
,p_db_column_name=>'ORDEN_PARADA'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Orden Parada'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290925704885638506)
,p_db_column_name=>'PLACA'
,p_display_order=>12
,p_column_identifier=>'L'
,p_column_label=>'Placa'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290922400614638495)
,p_db_column_name=>'PUNTO_ORIGEN'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Punto Origen'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290923372700638498)
,p_db_column_name=>'PUNTO_RECOGIDA'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Punto Recogida'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290922060968638494)
,p_db_column_name=>'RUTA_GENERAL'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Ruta General'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10290923725852638499)
,p_db_column_name=>'TARIFA'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Tarifa'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102143707Z')
,p_updated_on=>wwv_flow_imp.dz('20261102143707Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10292456108627300870)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ID_VIAJE:FECHA_HORA_SALIDA:RUTA_GENERAL:PUNTO_ORIGEN:ORDEN_PARADA:PUNTO_RECOGIDA:TARIFA:CUPOS_DISPONIBLES:CONDUCTOR_NOMBRE:CONDUCTOR_APELLIDOS:CONDUCTOR_CELULAR:PLACA:MARCA:MODELO:COLOR'
,p_created_on=>wwv_flow_imp.dz('20261102144444Z')
,p_updated_on=>wwv_flow_imp.dz('20261102144444Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1835540082985751539)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102144441Z')
,p_updated_on=>wwv_flow_imp.dz('20261102144547Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1835540334609751542)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(1835540082985751539)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102144728Z')
,p_updated_on=>wwv_flow_imp.dz('20261102144728Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1835540240358751541)
,p_name=>'P90_FECHA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(1835540082985751539)
,p_prompt=>'Fecha'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT TO_CHAR(fecha_hora_salida, ''DD/MM/YYYY'') AS d, TO_CHAR(fecha_hora_salida, ''DD/MM/YYYY'') AS r',
'FROM viajes',
'WHERE estado = ''programado'''))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102144441Z')
,p_updated_on=>wwv_flow_imp.dz('20261102144441Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1835540161680751540)
,p_name=>'P90_ZONA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1835540082985751539)
,p_prompt=>'Zona de recogida'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT zona AS d, zona AS r',
'FROM paradas',
'ORDER BY zona'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102144441Z')
,p_updated_on=>wwv_flow_imp.dz('20261102144441Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
end;
/
prompt --application/pages/page_00100
begin
wwv_flow_imp_page.create_page(
 p_id=>100
,p_name=>'Solicitar Cupo'
,p_alias=>'SOLICITAR-CUPO'
,p_step_title=>'Solicitar Cupo'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10307058717113030307)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261102145524Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102154538Z')
,p_created_by=>'S.MONROYF'
,p_last_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(1835540448094751543)
,p_plug_name=>'Solicitar Cupo'
,p_static_id=>'solicitar-cupo'
,p_title=>'Solicitar Cupo'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102150226Z')
,p_updated_on=>wwv_flow_imp.dz('20261102150226Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(1835540642208751545)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(1835540448094751543)
,p_button_name=>'SOLICITAR'
,p_static_id=>'solicitar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Solicitar cupo'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102150226Z')
,p_updated_on=>wwv_flow_imp.dz('20261102150226Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(1835540560776751544)
,p_name=>'P100_PARADA'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(1835540448094751543)
,p_prompt=>'Viaje y punto de recogida'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Viaje '' || v.id_viaje || '' - '' || TO_CHAR(v.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') || '' - recoger en '' || p.zona, p.id_parada',
'FROM paradas p',
'JOIN viajes v ON v.id_viaje = p.id_viaje',
'WHERE v.estado = ''programado''AND v.cupos_disponibles > 0',
'ORDER BY v.fecha_hora_salida, v.id_viaje, p.orden_parada'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102150226Z')
,p_updated_on=>wwv_flow_imp.dz('20261102150226Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(1835540770653751546)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Guardar Solicitud'
,p_static_id=>'guardar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE v_documento VARCHAR2(20);',
'BEGIN',
'    SELECT documento_id INTO v_documento',
'    FROM estudiantes',
'    WHERE LOWER(correo_institucional) = LOWER(:APP_USER);',
'',
'    INSERT INTO solicitudes (id_parada, documento_id, fecha_solicitud, estado_solicitud)',
'    VALUES (:P100_PARADA, v_documento, CURRENT_DATE, ''pendiente'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(1835540642208751545)
,p_process_success_message=>'Solicitud Enviada!'
,p_internal_uid=>1835540770653751546
,p_created_on=>wwv_flow_imp.dz('20261102150226Z')
,p_updated_on=>wwv_flow_imp.dz('20261102150409Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
end;
/
prompt --application/pages/page_00110
begin
wwv_flow_imp_page.create_page(
 p_id=>110
,p_name=>'Mis Solicitudes'
,p_alias=>'MIS-SOLICITUDES'
,p_step_title=>'Mis Solicitudes'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10307058717113030307)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261102151131Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102154624Z')
,p_created_by=>'S.MONROYF'
,p_last_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10301348642764862011)
,p_plug_name=>'Cancelar Solicitud'
,p_static_id=>'cancelar-solicitud'
,p_title=>'Cancelar Solicitud'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102153606Z')
,p_updated_on=>wwv_flow_imp.dz('20261102153607Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(1835540850724751547)
,p_name=>'Mis Solicitudes'
,p_static_id=>'mis-solicitudes'
,p_title=>'Mis Solicitudes'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.id_solicitud, v.id_viaje, v.fecha_hora_salida, v.ruta_general, p.zona AS punto_recogida, v.tarifa, s.estado_solicitud, s.fecha_solicitud',
'FROM solicitudes s INNER JOIN paradas p ON p.id_parada = s.id_parada ',
'INNER JOIN viajes v ON v.id_viaje = p.id_viaje',
'INNER JOIN estudiantes e ON e.documento_id = s.documento_id',
'WHERE LOWER(e.correo_institucional) = LOWER(:APP_USER)',
'ORDER BY v.fecha_hora_salida'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10301347982146862004)
,p_query_column_id=>7
,p_column_alias=>'ESTADO_SOLICITUD'
,p_column_display_sequence=>70
,p_column_heading=>'Estado Solicitud'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(1835541164715751550)
,p_query_column_id=>3
,p_column_alias=>'FECHA_HORA_SALIDA'
,p_column_display_sequence=>30
,p_column_heading=>'Fecha Hora Salida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10301348022114862005)
,p_query_column_id=>8
,p_column_alias=>'FECHA_SOLICITUD'
,p_column_display_sequence=>80
,p_column_heading=>'Fecha Solicitud'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(1835540965259751548)
,p_query_column_id=>1
,p_column_alias=>'ID_SOLICITUD'
,p_column_display_sequence=>10
,p_column_heading=>'Id Solicitud'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(1835541003071751549)
,p_query_column_id=>2
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>20
,p_column_heading=>'Id Viaje'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10301347748016862002)
,p_query_column_id=>5
,p_column_alias=>'PUNTO_RECOGIDA'
,p_column_display_sequence=>50
,p_column_heading=>'Punto Recogida'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10301347683394862001)
,p_query_column_id=>4
,p_column_alias=>'RUTA_GENERAL'
,p_column_display_sequence=>40
,p_column_heading=>'Ruta General'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(10301347865474862003)
,p_query_column_id=>6
,p_column_alias=>'TARIFA'
,p_column_display_sequence=>60
,p_column_heading=>'Tarifa'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10301348116435862006)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(10301348642764862011)
,p_button_name=>'CANCELAR_SOLICITUD'
,p_static_id=>'cancelar-solicitud'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancelar Solicitud'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_on=>wwv_flow_imp.dz('20261102153606Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10301348744929862012)
,p_name=>'P110_SOLICITUD'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10301348642764862011)
,p_prompt=>'Solicitud a cancelar'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Solicitud '' || s.id_solicitud || '' - Viaje '' || v.id_viaje || '' - '' || TO_CHAR(v.fecha_hora_salida, ''DD/MM/YYYY HH24:MI'') || '' - '' || p.zona, s.id_solicitud',
'FROM solicitudes s INNER JOIN paradas p ON p.id_parada = s.id_parada ',
'INNER JOIN viajes v ON v.id_viaje = p.id_viaje',
'INNER JOIN estudiantes e ON e.documento_id = s.documento_id',
'WHERE LOWER (e.correo_institucional) = LOWER(:APP_USER) AND s.estado_solicitud IN (''pendiente'', ''aceptada'')',
'ORDER BY v.fecha_hora_salida'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102153606Z')
,p_updated_on=>wwv_flow_imp.dz('20261102153606Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(10301348325513862008)
,p_validation_name=>'Regla 2 horas'
,p_static_id=>'regla-2-horas'
,p_validation_sequence=>10
,p_validation=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.id_solicitud',
'FROM solicitudes s INNER JOIN paradas p ON p.id_parada = s.id_parada',
'INNER JOIN viajes v  ON v.id_viaje = p.id_viaje',
'WHERE s.id_solicitud = :P110_SOLICITUD AND v.fecha_hora_salida < SYSDATE + 2/24'))
,p_validation_type=>'NOT_EXISTS'
,p_error_message=>unistr('Solo puedes cancelar con al menos 2 horas de anticipaci\00F3n')
,p_when_button_pressed=>wwv_flow_imp.id(10301348116435862006)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10301348479853862009)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Cancelar Solicitud'
,p_static_id=>'cancelar-solicitud'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE solicitudes',
'SET estado_solicitud=''cancelada''',
'WHERE id_solicitud = :P110_SOLICITUD;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10301348116435862006)
,p_process_success_message=>'Solicitud cancelada!'
,p_internal_uid=>10301348479853862009
,p_created_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10301348552115862010)
,p_process_sequence=>5
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Devolver cupo'
,p_static_id=>'devolver-cupo'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'UPDATE viajes',
'SET cupos_disponibles = cupos_disponibles + 1',
'WHERE id_VIAJE IN (SELECT p.id_viaje ',
'FROM paradas p INNER JOIN solicitudes s ON s.id_parada = p.id_parada',
'WHERE s.id_solicitud = :P110_SOLICITUD AND s.estado_solicitud = ''aceptada'');'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(10301348116435862006)
,p_internal_uid=>10301348552115862010
,p_created_on=>wwv_flow_imp.dz('20261102152838Z')
,p_updated_on=>wwv_flow_imp.dz('20261102152838Z')
,p_created_by=>'S.MONROYF'
,p_updated_by=>'S.MONROYF'
);
end;
/
prompt --application/pages/page_00120
begin
wwv_flow_imp_page.create_page(
 p_id=>120
,p_name=>'RFC1 - Demanda por localidad'
,p_alias=>'RFC1-DEMANDA-POR-LOCALIDAD'
,p_step_title=>'RFC1 - Demanda por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261102205810Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102212456Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10404175181516541493)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102205810Z')
,p_updated_on=>wwv_flow_imp.dz('20261102205810Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10404179869725541852)
,p_plug_name=>'RFC1 - Demanda por localidad'
,p_static_id=>'rfc1-demanda-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.zona AS localidad,',
'       COUNT(s.id_solicitud) AS total_solicitudes',
'FROM paradas p',
'LEFT JOIN solicitudes s',
'  ON s.id_parada = p.id_parada',
'  AND s.fecha_solicitud BETWEEN TO_DATE(NVL(:P120_FECHA_INI, ''01/01/1900''), ''DD/MM/YYYY'')',
'                            AND TO_DATE(NVL(:P120_FECHA_FIN, ''31/12/2999''), ''DD/MM/YYYY'') + 1 - 1/86400',
'GROUP BY p.zona',
'ORDER BY total_solicitudes DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P120_FECHA_INI,P120_FECHA_FIN'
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
,p_created_on=>wwv_flow_imp.dz('20261102205813Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212456Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10404179979397541852)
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
,p_internal_uid=>10404179979397541852
,p_created_on=>wwv_flow_imp.dz('20261102205813Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212456Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(162896509493243980139)
,p_db_column_name=>'LOCALIDAD'
,p_display_order=>10
,p_column_identifier=>'T'
,p_column_label=>'Localidad'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102212022Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212022Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(162896509585210980140)
,p_db_column_name=>'TOTAL_SOLICITUDES'
,p_display_order=>20
,p_column_identifier=>'U'
,p_column_label=>'Total Solicitudes'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102212022Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212022Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10407268252074085470)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'LOCALIDAD:TOTAL_SOLICITUDES'
,p_created_on=>wwv_flow_imp.dz('20261102212456Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212456Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(162896509845227980143)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10404179869725541852)
,p_button_name=>'Aplicar'
,p_static_id=>'aplicar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Aplicar filtros'
,p_grid_new_row=>'N'
,p_grid_new_column=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102212022Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212022Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896509768057980142)
,p_name=>'P120_FECHA_FIN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10404179869725541852)
,p_prompt=>'Fecha Fin'
,p_format_mask=>'dd/mm/yyyy'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102212022Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212022Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896509673386980141)
,p_name=>'P120_FECHA_INI'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10404179869725541852)
,p_prompt=>'Fecha Inicial'
,p_format_mask=>'DD/MM/YYYY'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102212022Z')
,p_updated_on=>wwv_flow_imp.dz('20261102212022Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_00121
begin
wwv_flow_imp_page.create_page(
 p_id=>121
,p_name=>'RFC2 - Ingresos por localidad'
,p_alias=>'RFC2-INGRESOS-POR-LOCALIDAD'
,p_step_title=>'RFC2 - Ingresos por localidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261102214332Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261102215044Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10409345252558813730)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102214333Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214333Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10409346238280814038)
,p_plug_name=>'RFC2 - Ingresos por localidad'
,p_static_id=>'rfc2-ingresos-por-localidad'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.zona AS localidad,',
'       COUNT(*) AS cupos_vendidos,',
'       SUM(v.tarifa) AS ingresos_estimados',
'FROM solicitudes s',
'JOIN paradas p ON p.id_parada = s.id_parada',
'JOIN viajes v ON v.id_viaje = p.id_viaje',
'WHERE s.estado_solicitud = ''aceptada''',
'  AND v.estado <> ''cancelado''',
'  AND v.fecha_hora_salida BETWEEN TO_DATE(NVL(:P121_FECHA_INI, ''01/01/1900''), ''DD/MM/YYYY'')',
'                              AND TO_DATE(NVL(:P121_FECHA_FIN, ''31/12/2999''), ''DD/MM/YYYY'') + 1 - 1/86400',
'GROUP BY p.zona',
'ORDER BY ingresos_estimados DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P121_FECHA_INI,P121_FECHA_FIN'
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
,p_created_on=>wwv_flow_imp.dz('20261102214335Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215044Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10409346386444814038)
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
,p_internal_uid=>10409346386444814038
,p_created_on=>wwv_flow_imp.dz('20261102214335Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215044Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10409347947978814044)
,p_db_column_name=>'CUPOS_VENDIDOS'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Cupos Vendidos'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102214335Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214335Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10409348381074814045)
,p_db_column_name=>'INGRESOS_ESTIMADOS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Ingresos Estimados'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102214335Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214335Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10409347502063814042)
,p_db_column_name=>'LOCALIDAD'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Localidad'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102214335Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214335Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10412246587497856880)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'LOCALIDAD:CUPOS_VENDIDOS:INGRESOS_ESTIMADOS'
,p_created_on=>wwv_flow_imp.dz('20261102215044Z')
,p_updated_on=>wwv_flow_imp.dz('20261102215044Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(162896510124672980146)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(10409346238280814038)
,p_button_name=>'Aplicar'
,p_static_id=>'aplicar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Aplicar filtros'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261102214921Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214921Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896510056929980145)
,p_name=>'P121_FECHA_FIN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10409346238280814038)
,p_prompt=>'Fecha Fin'
,p_format_mask=>'dd/mm/yyyy'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102214921Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214921Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896509940523980144)
,p_name=>'P121_FECHA_INI'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10409346238280814038)
,p_prompt=>' P121 Fecha Inicial'
,p_format_mask=>'dd/mm/yyyy'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102214921Z')
,p_updated_on=>wwv_flow_imp.dz('20261102214921Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_00122
begin
wwv_flow_imp_page.create_page(
 p_id=>122
,p_name=>'RFC3 - Viajes por Conductor'
,p_alias=>'RFC3-VIAJES-POR-CONDUCTOR'
,p_step_title=>'RFC3 - Viajes por Conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261102225412Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103000358Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10423159703789620991)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261102225412Z')
,p_updated_on=>wwv_flow_imp.dz('20261102225412Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10423165824655621328)
,p_plug_name=>'RFC3 - Viajes por Conductor'
,p_static_id=>'rfc3-viajes-por-conductor'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT c.documento_id,',
'       e.nombre || '' '' || e.apellidos AS conductor,',
'       TO_CHAR(v.fecha_hora_salida, ''YYYY-MM'') AS periodo,',
'       COUNT(*) AS viajes_realizados,',
'       SUM(v.distancia_km) AS km_totales',
'FROM viajes v',
'JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'JOIN conductores c ON c.documento_id = ve.conductor_id',
'JOIN estudiantes e ON e.documento_id = c.documento_id',
'WHERE v.estado = ''completado''',
'  AND (:P122_CONDUCTOR IS NULL OR c.documento_id = :P122_CONDUCTOR)',
'  AND (:P122_FECHA_INI IS NULL OR v.fecha_hora_salida >= TO_DATE(:P122_FECHA_INI, ''DD/MM/YYYY''))',
'  AND (:P122_FECHA_FIN IS NULL OR v.fecha_hora_salida < TO_DATE(:P122_FECHA_FIN, ''DD/MM/YYYY'') + 1)',
'  AND (:P122_LOCALIDAD IS NULL OR EXISTS (',
'        SELECT 1',
'        FROM paradas pa',
'        WHERE pa.id_viaje = v.id_viaje',
'          AND pa.zona = :P122_LOCALIDAD',
'      ))',
'GROUP BY c.documento_id,',
'         e.nombre,',
'         e.apellidos,',
'         TO_CHAR(v.fecha_hora_salida, ''YYYY-MM'')',
'ORDER BY c.documento_id, periodo'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P122_CONDUCTOR,P122_FECHA_INI,P122_FECHA_FIN,P122_LOCALIDAD'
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
,p_created_on=>wwv_flow_imp.dz('20261102225415Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235338Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10423165921268621328)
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
,p_internal_uid=>10423165921268621328
,p_created_on=>wwv_flow_imp.dz('20261102225415Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235338Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10427607277322937623)
,p_db_column_name=>'CONDUCTOR'
,p_display_order=>20
,p_column_identifier=>'U'
,p_column_label=>'Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102235244Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235244Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10427607126759937622)
,p_db_column_name=>'DOCUMENTO_ID'
,p_display_order=>10
,p_column_identifier=>'T'
,p_column_label=>'Documento Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102235244Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235244Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10427607589792937626)
,p_db_column_name=>'KM_TOTALES'
,p_display_order=>50
,p_column_identifier=>'X'
,p_column_label=>'Km Totales'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102235244Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235244Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10427607341254937624)
,p_db_column_name=>'PERIODO'
,p_display_order=>30
,p_column_identifier=>'V'
,p_column_label=>'Periodo'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102235244Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235244Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10427607459459937625)
,p_db_column_name=>'VIAJES_REALIZADOS'
,p_display_order=>40
,p_column_identifier=>'W'
,p_column_label=>'Viajes Realizados'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261102235244Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235244Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10429841981434594330)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'DOCUMENTO_ID:CONDUCTOR:PERIODO:VIAJES_REALIZADOS:KM_TOTALES'
,p_created_on=>wwv_flow_imp.dz('20261102235338Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235338Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10427607639546937627)
,p_button_sequence=>50
,p_button_plug_id=>wwv_flow_imp.id(10423165824655621328)
,p_button_name=>'Aplicar'
,p_static_id=>'aplicar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2352535364915922073
,p_button_image_alt=>'Aplicar Filtros'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261103000358Z')
,p_updated_on=>wwv_flow_imp.dz('20261103000358Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896510286665980147)
,p_name=>'P122_CONDUCTOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10423165824655621328)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos || '' ('' || c.documento_id || '')'' AS display_value,',
'       c.documento_id AS return_value',
'FROM conductores c',
'JOIN estudiantes e ON e.documento_id = c.documento_id',
'ORDER BY display_value'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102235037Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235037Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896510478359980149)
,p_name=>'P122_FECHA_FIN'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10423165824655621328)
,p_prompt=>'Fecha Fin'
,p_format_mask=>'dd/mm/yyyy'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_begin_on_new_line=>'N'
,p_begin_on_new_field=>'N'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102235037Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235037Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896510390426980148)
,p_name=>'P122_FECHA_INI'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10423165824655621328)
,p_prompt=>'Fecha Inicial'
,p_format_mask=>'dd/mm/yyyy'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102235037Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235037Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(162896510563232980150)
,p_name=>'P122_LOCALIDAD'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(10423165824655621328)
,p_prompt=>'Localidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT zona AS display_value,',
'       zona AS return_value',
'FROM paradas',
'ORDER BY zona'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261102235037Z')
,p_updated_on=>wwv_flow_imp.dz('20261102235037Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_00123
begin
wwv_flow_imp_page.create_page(
 p_id=>123
,p_name=>'RFA1 - Tablero de Conductores'
,p_alias=>'RFA1-TABLERO-DE-CONDUCTORES'
,p_step_title=>'RFA1 - Tablero de Conductores'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261103003920Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103022635Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10432071806680251845)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261103003921Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003921Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10432073449856252276)
,p_plug_name=>'RFA1 - Tablero de Conductores'
,p_static_id=>'rfa1-tablero-de-conductores'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH viaje_pax AS (',
'  SELECT v.id_viaje,',
'         v.placa_vehiculo,',
'         v.tarifa,',
'         v.distancia_km,',
'         (v.fecha_hora_llegada - v.fecha_hora_salida) * 24 AS horas,',
'         (SELECT COUNT(*)',
'          FROM solicitudes s',
'          JOIN paradas p ON p.id_parada = s.id_parada',
'          WHERE p.id_viaje = v.id_viaje',
'            AND s.estado_solicitud = ''aceptada'') AS pasajeros',
'  FROM viajes v',
'  WHERE v.estado = ''completado''',
')',
'SELECT c.documento_id,',
'       e.nombre || '' '' || e.apellidos AS conductor,',
'       COUNT(*) AS viajes_completados,',
'       SUM(vp.pasajeros) AS pasajeros_transportados,',
'       SUM(vp.pasajeros * vp.tarifa) AS ingresos,',
'       ROUND(SUM(vp.horas), 2) AS horas_totales,',
'       SUM(vp.distancia_km) AS km_totales',
'FROM conductores c',
'JOIN estudiantes e ON e.documento_id = c.documento_id',
'JOIN vehiculos ve ON ve.conductor_id = c.documento_id',
'JOIN viaje_pax vp ON vp.placa_vehiculo = ve.placa',
'GROUP BY c.documento_id, e.nombre, e.apellidos',
'ORDER BY ingresos DESC'))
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
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103022635Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'S.MONROYF'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10432073578200252276)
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
,p_internal_uid=>10432073578200252276
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003935Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10432075175306252284)
,p_db_column_name=>'CONDUCTOR'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003925Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10432074799938252282)
,p_db_column_name=>'DOCUMENTO_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Documento Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003925Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10432076705602252290)
,p_db_column_name=>'HORAS_TOTALES'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Horas Totales'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003925Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10432076350756252289)
,p_db_column_name=>'INGRESOS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Ingresos'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003925Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10432077196194252291)
,p_db_column_name=>'KM_TOTALES'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Km Totales'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003925Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10432075997954252287)
,p_db_column_name=>'PASAJEROS_TRANSPORTADOS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Pasajeros Transportados'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003925Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10432075581690252286)
,p_db_column_name=>'VIAJES_COMPLETADOS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Viajes Completados'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103003925Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003925Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10434276460243869994)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'DOCUMENTO_ID:CONDUCTOR:VIAJES_COMPLETADOS:PASAJEROS_TRANSPORTADOS:INGRESOS:HORAS_TOTALES:KM_TOTALES'
,p_created_on=>wwv_flow_imp.dz('20261103003935Z')
,p_updated_on=>wwv_flow_imp.dz('20261103003935Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00124
begin
wwv_flow_imp_page.create_page(
 p_id=>124
,p_name=>'RFA2 - Tablero de Pasajeros'
,p_alias=>'RFA2-TABLERO-DE-PASAJEROS'
,p_step_title=>'RFA2 - Tablero de Pasajeros'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261103004148Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261103012515Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10434605051193883300)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261103004148Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10434640348116883628)
,p_plug_name=>'RFA2 - Tablero de Pasajeros'
,p_static_id=>'rfa2-tablero-de-pasajeros'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'WITH viajes_tomados AS (',
'  SELECT s.documento_id,',
'         v.id_viaje,',
'         v.tarifa,',
'         v.distancia_km,',
'         (v.fecha_hora_llegada - v.fecha_hora_salida) * 24 AS horas',
'  FROM solicitudes s',
'  JOIN paradas p ON p.id_parada = s.id_parada',
'  JOIN viajes v ON v.id_viaje = p.id_viaje',
'  WHERE s.estado_solicitud = ''aceptada''',
'    AND v.estado = ''completado''',
'),',
'zona_top AS (',
'  SELECT s.documento_id,',
'         p.zona,',
'         ROW_NUMBER() OVER (PARTITION BY s.documento_id',
'                            ORDER BY COUNT(*) DESC, p.zona) AS rn',
'  FROM solicitudes s',
'  JOIN paradas p ON p.id_parada = s.id_parada',
'  GROUP BY s.documento_id, p.zona',
')',
'SELECT pa.documento_id,',
'       e.nombre || '' '' || e.apellidos AS pasajero,',
'       COUNT(*) AS viajes_tomados,',
'       z.zona AS zona_mas_solicitada,',
'       SUM(vt.tarifa) AS total_gastado,',
'       ROUND(AVG(vt.distancia_km), 2) AS promedio_km,',
'       ROUND(AVG(vt.horas), 2) AS promedio_horas',
'FROM pasajeros pa',
'JOIN estudiantes e ON e.documento_id = pa.documento_id',
'JOIN viajes_tomados vt ON vt.documento_id = pa.documento_id',
'JOIN zona_top z ON z.documento_id = pa.documento_id',
'               AND z.rn = 1',
'GROUP BY pa.documento_id, e.nombre, e.apellidos, z.zona',
'ORDER BY total_gastado DESC'))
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
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103012515Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(10434640427682883628)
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
,p_internal_uid=>10434640427682883628
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103012515Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10434641689941883633)
,p_db_column_name=>'DOCUMENTO_ID'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Documento Id'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004151Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10434642097930883635)
,p_db_column_name=>'PASAJERO'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Pasajero'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004151Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10434644011762883642)
,p_db_column_name=>'PROMEDIO_HORAS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Promedio Horas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004151Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10434643620981883640)
,p_db_column_name=>'PROMEDIO_KM'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Promedio Km'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004151Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10434643274275883639)
,p_db_column_name=>'TOTAL_GASTADO'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Total Gastado'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004151Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10434642408224883637)
,p_db_column_name=>'VIAJES_TOMADOS'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Viajes Tomados'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004151Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(10434642846070883638)
,p_db_column_name=>'ZONA_MAS_SOLICITADA'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Zona Mas Solicitada'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261103004151Z')
,p_updated_on=>wwv_flow_imp.dz('20261103004151Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(10445984656451527318)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'DOCUMENTO_ID:PASAJERO:VIAJES_TOMADOS:ZONA_MAS_SOLICITADA:TOTAL_GASTADO:PROMEDIO_KM:PROMEDIO_HORAS'
,p_created_on=>wwv_flow_imp.dz('20261103012515Z')
,p_updated_on=>wwv_flow_imp.dz('20261103012515Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00200
begin
wwv_flow_imp_page.create_page(
 p_id=>200
,p_name=>unistr('Mis rese\00F1as')
,p_alias=>unistr('MIS-RESE\00D1AS')
,p_step_title=>unistr('Mis rese\00F1as')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10307058717113030307)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261129160023Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201022519Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18463054776571649696)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129160024Z')
,p_updated_on=>wwv_flow_imp.dz('20261129160024Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(15932030282097139318)
,p_name=>unistr('Mis rese\00F1as')
,p_static_id=>'new'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.id_viaje,',
'       e.nombre || '' '' || e.apellidos AS conductor,',
'       jt.estado,',
'       jt.calificacion,',
'       jt.comentario,',
unistr('       DECODE(jt.tiene_respuesta, ''true'', ''S\00ED'', ''No'') AS con_respuesta,'),
'       jt.fecha_creacion',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/pasajeros/'' || wa_api.documento || ''/resenas''),',
'       ''$[*]'' COLUMNS (',
'         ord FOR ORDINALITY,',
'         id_viaje            NUMBER         PATH ''$.id_viaje'',',
'         documento_conductor VARCHAR2(20)   PATH ''$.documento_conductor'',',
'         estado              VARCHAR2(20)   PATH ''$.estado'',',
'         calificacion        NUMBER         PATH ''$.calificacion'',',
'         comentario          VARCHAR2(4000) PATH ''$.comentario'',',
'         tiene_respuesta     VARCHAR2(5)    PATH ''$.tiene_respuesta'',',
'         fecha_creacion      VARCHAR2(30)   PATH ''$.fecha_creacion'')) jt',
'LEFT JOIN estudiantes e ON e.documento_id = jt.documento_conductor',
'WHERE jt.id_viaje IS NOT NULL',
'ORDER BY jt.ord'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261129160218Z')
,p_updated_on=>wwv_flow_imp.dz('20261201022519Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932030656964139322)
,p_query_column_id=>4
,p_column_alias=>'CALIFICACION'
,p_column_display_sequence=>40
,p_column_heading=>'Calificacion'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129160218Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932030759224139323)
,p_query_column_id=>5
,p_column_alias=>'COMENTARIO'
,p_column_display_sequence=>50
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129160218Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932030437943139320)
,p_query_column_id=>2
,p_column_alias=>'CONDUCTOR'
,p_column_display_sequence=>20
,p_column_heading=>'Conductor'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129160218Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932030864740139324)
,p_query_column_id=>6
,p_column_alias=>'CON_RESPUESTA'
,p_column_display_sequence=>60
,p_column_heading=>'Con Respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129160218Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932030535291139321)
,p_query_column_id=>3
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>30
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129160218Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932030960095139325)
,p_query_column_id=>7
,p_column_alias=>'FECHA_CREACION'
,p_column_display_sequence=>70
,p_column_heading=>'Fecha Creacion'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129160218Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932030326944139319)
,p_query_column_id=>1
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>10
,p_column_heading=>'Id Viaje'
,p_column_link=>'f?p=&APP_ID.:220:&SESSION.::&DEBUG.:220:P220_VIAJE:#ID_VIAJE#'
,p_column_linktext=>'#ID_VIAJE#'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129234209Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00210
begin
wwv_flow_imp_page.create_page(
 p_id=>210
,p_name=>unistr('Crear rese\00F1a')
,p_alias=>unistr('CREAR-RESE\00D1A')
,p_step_title=>unistr('Crear rese\00F1a')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10307058717113030307)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261129150713Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130011648Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18447658966298330640)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129150713Z')
,p_updated_on=>wwv_flow_imp.dz('20261129150713Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(15932029661446139312)
,p_plug_name=>unistr('Nueva Rese\00F1a ')
,p_static_id=>unistr('nueva-rese\00F1a')
,p_title=>unistr('Nueva Rese\00F1a ')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129151827Z')
,p_updated_on=>wwv_flow_imp.dz('20261129151827Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15932030062244139316)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(15932029661446139312)
,p_button_name=>'PUBLICAR'
,p_static_id=>'publicar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Publicar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129151827Z')
,p_updated_on=>wwv_flow_imp.dz('20261129151827Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(18558274900931245822)
,p_branch_name=>unistr('Ir a mis rese\00F1as')
,p_branch_action=>'f?p=&APP_ID.:200:&SESSION.::&DEBUG.:210::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15932030062244139316)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261129233806Z')
,p_updated_on=>wwv_flow_imp.dz('20261129233806Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932029841991139314)
,p_name=>'P210_CALIFICACION'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(15932029661446139312)
,p_prompt=>'Calificacion'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:1;1,2;2,3;3,4;4,5;5'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129151827Z')
,p_updated_on=>wwv_flow_imp.dz('20261129232742Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932029939137139315)
,p_name=>'P210_COMENTARIO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(15932029661446139312)
,p_prompt=>'Comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129151827Z')
,p_updated_on=>wwv_flow_imp.dz('20261129232743Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932029743448139313)
,p_name=>'P210_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(15932029661446139312)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Viaje '' || v.id_viaje || '' - '' || TO_CHAR(v.fecha_hora_salida,''YYYY-MM-DD'')',
'       || '' - '' || e.nombre || '' '' || e.apellidos AS d, v.id_viaje AS r',
'FROM viajes v',
'JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'JOIN estudiantes e ON e.documento_id = ve.conductor_id',
'WHERE v.estado = ''completado''',
'  AND EXISTS (SELECT 1 FROM paradas p JOIN solicitudes s ON s.id_parada = p.id_parada',
'              WHERE p.id_viaje = v.id_viaje AND s.documento_id = :G_DOCUMENTO',
'                AND s.estado_solicitud = ''aceptada'')',
'  AND NOT EXISTS (',
'        SELECT 1 FROM JSON_TABLE(',
'          wa_api.llamar(''GET'',''/pasajeros/'' || wa_api.documento || ''/resenas''),',
'          ''$[*]'' COLUMNS (id_viaje NUMBER PATH ''$.id_viaje'')) jt',
'        WHERE jt.id_viaje = v.id_viaje)',
'ORDER BY v.fecha_hora_salida DESC'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129151827Z')
,p_updated_on=>wwv_flow_imp.dz('20261129232742Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15932030144170139317)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_static_id=>'new'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_conductor VARCHAR2(20);',
'  v_nombre    VARCHAR2(300);',
'  v_n         NUMBER;',
'  v_cuerpo    CLOB;',
'  v_resp      CLOB;',
'  v_dup NUMBER;',
'BEGIN',
'  SELECT COUNT(*) INTO v_n',
'  FROM viajes v',
'  JOIN paradas p ON p.id_viaje = v.id_viaje',
'  JOIN solicitudes s ON s.id_parada = p.id_parada',
'  WHERE v.id_viaje = :P210_VIAJE AND v.estado = ''completado''',
'    AND s.documento_id = :G_DOCUMENTO AND s.estado_solicitud = ''aceptada'';',
'  IF v_n = 0 THEN',
unistr('    raise_application_error(-20010, ''Solo puedes rese\00F1ar viajes completados en los que participaste.'');'),
'  END IF;',
'SELECT COUNT(*) INTO v_dup',
'FROM JSON_TABLE(wa_api.llamar(''GET'',''/pasajeros/'' || :G_DOCUMENTO || ''/resenas''),',
'       ''$[*]'' COLUMNS (id_viaje NUMBER PATH ''$.id_viaje'')) jt',
'WHERE jt.id_viaje = TO_NUMBER(:P210_VIAJE);',
'IF v_dup > 0 THEN',
unistr('  raise_application_error(-20013, ''Ya rese\00F1aste este viaje.'');'),
'END IF;',
'',
'  SELECT ve.conductor_id INTO v_conductor',
'  FROM viajes v JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'  WHERE v.id_viaje = :P210_VIAJE;',
'',
'  SELECT nombre || '' '' || apellidos INTO v_nombre',
'  FROM estudiantes WHERE documento_id = :G_DOCUMENTO;',
'',
'  SELECT JSON_OBJECT(',
'           ''id_viaje''            VALUE TO_NUMBER(:P210_VIAJE),',
'           ''documento_conductor'' VALUE v_conductor,',
'           ''documento_pasajero''  VALUE :G_DOCUMENTO,',
'           ''nombre_pasajero''     VALUE v_nombre,',
'           ''calificacion''        VALUE TO_NUMBER(:P210_CALIFICACION),',
'           ''comentario''          VALUE :P210_COMENTARIO',
'           RETURNING CLOB)',
'  INTO v_cuerpo FROM dual;',
'',
'  v_resp := wa_api.llamar(''POST'', ''/resenas'', v_cuerpo);',
'  wa_api.exigir_ok(v_resp);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15932030062244139316)
,p_process_success_message=>unistr('Rese\00F1a publicada.')
,p_internal_uid=>15932030144170139317
,p_created_on=>wwv_flow_imp.dz('20261129151827Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011648Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00220
begin
wwv_flow_imp_page.create_page(
 p_id=>220
,p_name=>unistr('Editar rese\00F1a')
,p_alias=>unistr('EDITAR-RESE\00D1A')
,p_step_title=>unistr('Editar rese\00F1a')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10307058717113030307)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261129160355Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130011914Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18463506012786670866)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129160356Z')
,p_updated_on=>wwv_flow_imp.dz('20261129160356Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18558276027618245833)
,p_plug_name=>unistr('Editar rese\00F1a')
,p_static_id=>unistr('editar-rese\00F1a')
,p_title=>unistr('Editar rese\00F1a')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130011913Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011914Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15932031383888139329)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(18558276027618245833)
,p_button_name=>'ELIMINAR'
,p_static_id=>'eliminar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Eliminar'
,p_button_execute_validations=>'N'
,p_confirm_message=>unistr('\00BFEliminar tu rese\00F1a?')
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129161300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011914Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15932031282540139328)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(18558276027618245833)
,p_button_name=>'GUARDAR'
,p_static_id=>'guardar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Guardar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129161300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011914Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(18558275287632245825)
,p_branch_name=>unistr('Volver a mis rese\00F1as')
,p_branch_action=>'f?p=&APP_ID.:200:&SESSION.::&DEBUG.:220::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261130000102Z')
,p_updated_on=>wwv_flow_imp.dz('20261130000102Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18558275023104245823)
,p_name=>'P220_CALIFICACION'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18558276027618245833)
,p_prompt=>'Calificacion'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:1;1,2;2,3;3,4;4,5;5'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129234607Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011914Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932031127650139327)
,p_name=>'P220_COMENTARIO'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(18558276027618245833)
,p_prompt=>'Comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129161300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011914Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932031093055139326)
,p_name=>'P220_VIAJE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18558276027618245833)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129161300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011914Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(18558275162905245824)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>unistr('Cargar Rese\00F1as')
,p_static_id=>unistr('cargar-rese\00F1as')
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'BEGIN',
'  SELECT jt.calificacion, jt.comentario',
'  INTO :P220_CALIFICACION, :P220_COMENTARIO',
'  FROM JSON_TABLE(wa_api.llamar(''GET'',''/pasajeros/'' || wa_api.documento || ''/resenas''),',
'         ''$[*]'' COLUMNS (id_viaje NUMBER PATH ''$.id_viaje'',',
'                         estado VARCHAR2(20) PATH ''$.estado'',',
'                         calificacion NUMBER PATH ''$.calificacion'',',
'                         comentario VARCHAR2(4000) PATH ''$.comentario'')) jt',
'  WHERE jt.id_viaje = :P220_VIAJE AND jt.estado <> ''eliminada'';',
'EXCEPTION WHEN NO_DATA_FOUND THEN NULL;',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_process_when=>'P220_VIAJE'
,p_process_when_type=>'ITEM_IS_NOT_NULL'
,p_internal_uid=>18558275162905245824
,p_created_on=>wwv_flow_imp.dz('20261129234607Z')
,p_updated_on=>wwv_flow_imp.dz('20261129234607Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15932031468876139330)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_static_id=>'new'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_cuerpo CLOB;',
'  v_resp   CLOB;',
'BEGIN',
'  SELECT JSON_OBJECT(',
'           ''calificacion'' VALUE TO_NUMBER(:P220_CALIFICACION),',
'           ''comentario''   VALUE :P220_COMENTARIO',
'           RETURNING CLOB)',
'  INTO v_cuerpo FROM dual;',
'  v_resp := wa_api.llamar(''PUT'', ''/resenas/'' || :P220_VIAJE || ''/'' || wa_api.documento, v_cuerpo);',
'  wa_api.exigir_ok(v_resp);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15932031282540139328)
,p_process_success_message=>unistr('Rese\00F1a editada')
,p_internal_uid=>15932031468876139330
,p_created_on=>wwv_flow_imp.dz('20261129161300Z')
,p_updated_on=>wwv_flow_imp.dz('20261129161300Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15932031566258139331)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_static_id=>'new_1'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_resp CLOB;',
'BEGIN',
'  v_resp := wa_api.llamar(''PUT'', ''/resenas/'' || :P220_VIAJE || ''/'' || wa_api.documento || ''/eliminar'');',
'  wa_api.exigir_ok(v_resp);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15932031383888139329)
,p_process_success_message=>unistr('Rese\00F1a eliminada')
,p_internal_uid=>15932031566258139331
,p_created_on=>wwv_flow_imp.dz('20261129161300Z')
,p_updated_on=>wwv_flow_imp.dz('20261129161300Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00230
begin
wwv_flow_imp_page.create_page(
 p_id=>230
,p_name=>unistr('Rese\00F1as de un conductor')
,p_alias=>unistr('RESE\00D1AS-DE-UN-CONDUCTOR')
,p_step_title=>unistr('Rese\00F1as de un conductor')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261129161336Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130012334Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18465799494183728924)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129161336Z')
,p_updated_on=>wwv_flow_imp.dz('20261129161336Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18558275303591245826)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130000821Z')
,p_updated_on=>wwv_flow_imp.dz('20261130000822Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(15932031928674139335)
,p_name=>unistr('Rese\00F1as del conductor')
,p_static_id=>'new'
,p_title=>unistr('Rese\00F1as del conductor')
,p_template=>4075786578761660127
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.nombre_pasajero, jt.calificacion, jt.comentario, jt.fecha_creacion,',
'       jt.votos_utiles, jt.respuesta',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/conductores/'' || :P230_CONDUCTOR',
'                            || ''/resenas?orden='' || NVL(:P230_ORDEN,''fecha'') || ''&tamano=100''),',
'       ''$.resenas[*]'' COLUMNS (',
'         ord FOR ORDINALITY,',
'         nombre_pasajero VARCHAR2(100)  PATH ''$.nombre_pasajero'',',
'         calificacion    NUMBER         PATH ''$.calificacion'',',
'         comentario      VARCHAR2(4000) PATH ''$.comentario'',',
'         fecha_creacion  VARCHAR2(30)   PATH ''$.fecha_creacion'',',
'         votos_utiles    NUMBER         PATH ''$.votos_utiles'',',
'         respuesta       VARCHAR2(1000) PATH ''$.respuesta.texto'')) jt',
'ORDER BY jt.ord'))
,p_display_when_condition=>'P230_CONDUCTOR'
,p_display_condition_type=>'ITEM_IS_NOT_NULL'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P230_CONDUCTOR,P230_ORDEN'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_on=>wwv_flow_imp.dz('20261130000821Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932032173886139337)
,p_query_column_id=>2
,p_column_alias=>'CALIFICACION'
,p_column_display_sequence=>20
,p_column_heading=>'Calificacion'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932032275244139338)
,p_query_column_id=>3
,p_column_alias=>'COMENTARIO'
,p_column_display_sequence=>30
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932032322731139339)
,p_query_column_id=>4
,p_column_alias=>'FECHA_CREACION'
,p_column_display_sequence=>40
,p_column_heading=>'Fecha Creacion'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932032016181139336)
,p_query_column_id=>1
,p_column_alias=>'NOMBRE_PASAJERO'
,p_column_display_sequence=>10
,p_column_heading=>'Nombre Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932032531909139341)
,p_query_column_id=>6
,p_column_alias=>'RESPUESTA'
,p_column_display_sequence=>60
,p_column_heading=>'Respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(15932032453924139340)
,p_query_column_id=>5
,p_column_alias=>'VOTOS_UTILES'
,p_column_display_sequence=>50
,p_column_heading=>'Votos Utiles'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15932031840608139334)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(18558275303591245826)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_on=>wwv_flow_imp.dz('20261130000822Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932031676339139332)
,p_name=>'P230_CONDUCTOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18558275303591245826)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos AS d, c.documento_id AS r',
'FROM conductores c JOIN estudiantes e ON e.documento_id = c.documento_id',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012334Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932031708615139333)
,p_name=>'P230_ORDEN'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18558275303591245826)
,p_prompt=>'Orden'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Fecha;fecha,Utilidad;utilidad'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129161711Z')
,p_updated_on=>wwv_flow_imp.dz('20261130000822Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00240
begin
wwv_flow_imp_page.create_page(
 p_id=>240
,p_name=>'Calificar pasajero'
,p_alias=>'CALIFICAR-PASAJERO'
,p_step_title=>'Calificar pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261129194517Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130012101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18548769913103999071)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129194517Z')
,p_updated_on=>wwv_flow_imp.dz('20261129194517Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18558275490008245827)
,p_plug_name=>'Calificar Pasajero'
,p_static_id=>'calificar-pasajero'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>70
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130001139Z')
,p_updated_on=>wwv_flow_imp.dz('20261130001139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(15932033036518139346)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(18558275490008245827)
,p_button_name=>'Calificar'
,p_static_id=>'calificar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Calificar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129195300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130001139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(18558275572948245828)
,p_branch_name=>'Volver a calificar'
,p_branch_action=>'f?p=&APP_ID.:240:&SESSION.::&DEBUG.:240::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_when_button_id=>wwv_flow_imp.id(15932033036518139346)
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261130001139Z')
,p_updated_on=>wwv_flow_imp.dz('20261130001139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932032933846139345)
,p_name=>'P240_COMENTARIO'
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(18558275490008245827)
,p_prompt=>'Comentario'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cMaxlength=>280
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129195300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932032789450139343)
,p_name=>'P240_PASAJERO'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18558275490008245827)
,p_prompt=>'Pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT DISTINCT e.nombre || '' '' || e.apellidos AS d, s.documento_id AS r',
'FROM solicitudes s',
'JOIN paradas p ON p.id_parada = s.id_parada',
'JOIN estudiantes e ON e.documento_id = s.documento_id',
'WHERE p.id_viaje = :P240_VIAJE AND s.estado_solicitud = ''aceptada''',
'ORDER BY 1'))
,p_lov_display_null=>'YES'
,p_lov_cascade_parent_items=>'P240_VIAJE'
,p_ajax_optimize_refresh=>'Y'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129195300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932032814403139344)
,p_name=>'P240_PUNTUACION'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(18558275490008245827)
,p_prompt=>'Puntuacion'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:1;1,2;2,3;3,4;4,5;5'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129195300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932032671302139342)
,p_name=>'P240_VIAJE'
,p_is_required=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18558275490008245827)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''Viaje '' || v.id_viaje || '' - '' || TO_CHAR(v.fecha_hora_salida, ''YYYY-MM-DD'') AS d, v.id_viaje AS r',
'FROM viajes v JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'WHERE v.estado = ''completado'' AND ve.conductor_id = wa_api.documento',
'ORDER BY v.fecha_hora_salida DESC'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129195300Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(15932033157659139347)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'New'
,p_static_id=>'new'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_doc    VARCHAR2(20) := wa_api.documento;',
'  v_n      NUMBER;',
'  v_cuerpo CLOB;',
'  v_resp   CLOB;',
'BEGIN',
'  SELECT COUNT(*) INTO v_n',
'  FROM viajes v',
'  JOIN vehiculos ve ON ve.placa = v.placa_vehiculo',
'  JOIN paradas p ON p.id_viaje = v.id_viaje',
'  JOIN solicitudes s ON s.id_parada = p.id_parada',
'  WHERE v.id_viaje = :P240_VIAJE AND v.estado = ''completado''',
'    AND ve.conductor_id = v_doc',
'    AND s.documento_id = :P240_PASAJERO AND s.estado_solicitud = ''aceptada'';',
'  IF v_n = 0 THEN',
'    raise_application_error(-20011, ''Solo puedes calificar pasajeros de viajes completados que condujiste.'');',
'  END IF;',
'',
'  SELECT JSON_OBJECT(',
'           ''id_viaje''            VALUE TO_NUMBER(:P240_VIAJE),',
'           ''documento_conductor'' VALUE v_doc,',
'           ''documento_pasajero''  VALUE :P240_PASAJERO,',
'           ''puntuacion''          VALUE TO_NUMBER(:P240_PUNTUACION),',
'           ''comentario''          VALUE :P240_COMENTARIO',
'           RETURNING CLOB)',
'  INTO v_cuerpo FROM dual;',
'',
'  v_resp := wa_api.llamar(''POST'', ''/calificaciones'', v_cuerpo);',
'  wa_api.exigir_ok(v_resp);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(15932033036518139346)
,p_process_success_message=>unistr('Calificaci\00F3n registrada')
,p_internal_uid=>15932033157659139347
,p_created_on=>wwv_flow_imp.dz('20261129195300Z')
,p_updated_on=>wwv_flow_imp.dz('20261129195308Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00250
begin
wwv_flow_imp_page.create_page(
 p_id=>250
,p_name=>unistr('Rese\00F1as recibidas')
,p_alias=>unistr('RESE\00D1AS-RECIBIDAS')
,p_step_title=>unistr('Rese\00F1as recibidas')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261129195337Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130011749Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18552138858563049100)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129195338Z')
,p_updated_on=>wwv_flow_imp.dz('20261129195338Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18558275659054245829)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130002754Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002754Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18558272950730245802)
,p_name=>'P250_ORDEN'
,p_static_id=>'p250-orden'
,p_title=>unistr('Rese\00F1as recibidas')
,p_template=>4075786578761660127
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.id_viaje, jt.documento_pasajero, jt.nombre_pasajero, jt.estado,',
'       jt.calificacion, jt.comentario,',
unistr('       DECODE(jt.tiene_respuesta, ''true'', ''S\00ED'', ''No'') AS con_respuesta,'),
'       jt.fecha_creacion',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/conductores/'' || wa_api.documento',
'                            || ''/historial?orden='' || NVL(:P250_ORDEN, ''fecha'')),',
'       ''$[*]'' COLUMNS (',
'         ord FOR ORDINALITY,',
'         id_viaje           NUMBER         PATH ''$.id_viaje'',',
'         documento_pasajero VARCHAR2(20)   PATH ''$.documento_pasajero'',',
'         nombre_pasajero    VARCHAR2(100)  PATH ''$.nombre_pasajero'',',
'         estado             VARCHAR2(20)   PATH ''$.estado'',',
'         calificacion       NUMBER         PATH ''$.calificacion'',',
'         comentario         VARCHAR2(4000) PATH ''$.comentario'',',
'         tiene_respuesta    VARCHAR2(5)    PATH ''$.tiene_respuesta'',',
'         fecha_creacion     VARCHAR2(30)   PATH ''$.fecha_creacion'')) jt',
'ORDER BY jt.ord'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P250_ORDEN'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_on=>wwv_flow_imp.dz('20261130011749Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273467416245807)
,p_query_column_id=>5
,p_column_alias=>'CALIFICACION'
,p_column_display_sequence=>50
,p_column_heading=>'Calificacion'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273589604245808)
,p_query_column_id=>6
,p_column_alias=>'COMENTARIO'
,p_column_display_sequence=>60
,p_column_heading=>'Comentario'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273675558245809)
,p_query_column_id=>7
,p_column_alias=>'CON_RESPUESTA'
,p_column_display_sequence=>70
,p_column_heading=>'Con Respuesta'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273152205245804)
,p_query_column_id=>2
,p_column_alias=>'DOCUMENTO_PASAJERO'
,p_column_display_sequence=>20
,p_column_heading=>'Documento Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273320865245806)
,p_query_column_id=>4
,p_column_alias=>'ESTADO'
,p_column_display_sequence=>40
,p_column_heading=>'Estado'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273713820245810)
,p_query_column_id=>8
,p_column_alias=>'FECHA_CREACION'
,p_column_display_sequence=>80
,p_column_heading=>'Fecha Creacion'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273032042245803)
,p_query_column_id=>1
,p_column_alias=>'ID_VIAJE'
,p_column_display_sequence=>10
,p_column_heading=>'Id Viaje'
,p_column_link=>'f?p=&APP_ID.:255:&SESSION.::&DEBUG.::P255_VIAJE,P255_PASAJERO:#ID_VIAJE#,#DOCUMENTO_PASAJERO#'
,p_column_linktext=>'#ID_VIAJE#'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130011749Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18558273236630245805)
,p_query_column_id=>3
,p_column_alias=>'NOMBRE_PASAJERO'
,p_column_display_sequence=>30
,p_column_heading=>'Nombre Pasajero'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(15932033209450139348)
,p_name=>'P250_ORDEN'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18558275659054245829)
,p_prompt=>'Orden'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>unistr('STATIC:Fecha;fecha,Calificaci\00F3n;calificacion')
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002754Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(15932033318655139349)
,p_name=>'Cambiar orden'
,p_static_id=>'cambiar-orden'
,p_event_sequence=>10
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P250_ORDEN'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261129202727Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002754Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(18558275745750245830)
,p_event_id=>wwv_flow_imp.id(15932033318655139349)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(18558272950730245802)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130002754Z')
,p_updated_on=>wwv_flow_imp.dz('20261130002754Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00255
begin
wwv_flow_imp_page.create_page(
 p_id=>255
,p_name=>unistr('Gestionar Rese\00F1a')
,p_alias=>unistr('GESTIONAR-RESE\00D1A')
,p_step_title=>unistr('Gestionar Rese\00F1a')
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(10006916171503454379)
,p_protection_level=>'C'
,p_page_component_map=>'16'
,p_created_on=>wwv_flow_imp.dz('20261129203045Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130012152Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18561565883036966286)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261129203045Z')
,p_updated_on=>wwv_flow_imp.dz('20261129203045Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18558275830338245831)
,p_plug_name=>unistr('Responder rese\00F1a')
,p_static_id=>unistr('responder-rese\00F1a')
,p_title=>unistr('Responder rese\00F1a')
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>80
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130003101Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18558274432357245817)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(18558275830338245831)
,p_button_name=>'Destacar'
,p_static_id=>'desacar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Destacar'
,p_button_execute_validations=>'N'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18558274303186245816)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(18558275830338245831)
,p_button_name=>'ELIMINAR'
,p_static_id=>'eliminar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Eliminar'
,p_button_execute_validations=>'N'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18558274119904245814)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(18558275830338245831)
,p_button_name=>'Responder'
,p_static_id=>'responder'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Responder'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(18558275932609245832)
,p_branch_name=>unistr('Volver a rese\00F1as recibidas')
,p_branch_action=>'f?p=&APP_ID.:250:&SESSION.::&DEBUG.:255::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261130003101Z')
,p_updated_on=>wwv_flow_imp.dz('20261130003101Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18558273957532245812)
,p_name=>'P255_PASAJERO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18558275830338245831)
,p_prompt=>'Pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012152Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18558274064984245813)
,p_name=>'P255_RESPUESTA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(18558275830338245831)
,p_prompt=>'Respuesta'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>30
,p_cHeight=>5
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012152Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18558273833118245811)
,p_name=>'P255_VIAJE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18558275830338245831)
,p_prompt=>'Viaje'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261130012152Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(18558274748975245820)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Destacar'
,p_static_id=>'destacar'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_cuerpo CLOB;',
'  v_resp   CLOB;',
'BEGIN',
'  SELECT JSON_OBJECT(''documento_conductor'' VALUE wa_api.documento RETURNING CLOB)',
'  INTO v_cuerpo FROM dual;',
'  v_resp := wa_api.llamar(''PUT'', ''/resenas/'' || :P255_VIAJE || ''/'' || :P255_PASAJERO || ''/destacar'', v_cuerpo);',
'  wa_api.exigir_ok(v_resp);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(18558274432357245817)
,p_process_success_message=>unistr('Rese\00F1a destacada')
,p_internal_uid=>18558274748975245820
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261129210020Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(18558274630094245819)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Eliminar'
,p_static_id=>'eliminar'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_cuerpo CLOB;',
'  v_resp   CLOB;',
'BEGIN',
'  SELECT JSON_OBJECT(''documento_conductor'' VALUE wa_api.documento RETURNING CLOB)',
'  INTO v_cuerpo FROM dual;',
'  v_resp := wa_api.llamar(''PUT'', ''/resenas/'' || :P255_VIAJE || ''/'' || :P255_PASAJERO || ''/eliminar-conductor'', v_cuerpo);',
'  wa_api.exigir_ok(v_resp);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(18558274303186245816)
,p_process_success_message=>unistr('Rese\00F1a eliminada')
,p_internal_uid=>18558274630094245819
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261129210020Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(18558274560644245818)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'responder'
,p_static_id=>'responder'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'  v_cuerpo CLOB;',
'  v_resp   CLOB;',
'BEGIN',
'  IF :P255_RESPUESTA IS NULL THEN',
'    raise_application_error(-20012, ''Escribe la respuesta.'');',
'  END IF;',
'  SELECT JSON_OBJECT(''documento_conductor'' VALUE wa_api.documento,',
'                     ''texto''               VALUE :P255_RESPUESTA',
'                     RETURNING CLOB)',
'  INTO v_cuerpo FROM dual;',
'  v_resp := wa_api.llamar(''PUT'', ''/resenas/'' || :P255_VIAJE || ''/'' || :P255_PASAJERO || ''/respuesta'', v_cuerpo);',
'  wa_api.exigir_ok(v_resp);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(18558274119904245814)
,p_process_success_message=>'Respuesta guardada'
,p_internal_uid=>18558274560644245818
,p_created_on=>wwv_flow_imp.dz('20261129210020Z')
,p_updated_on=>wwv_flow_imp.dz('20261129210020Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/pages/page_00300
begin
wwv_flow_imp_page.create_page(
 p_id=>300
,p_name=>'RFC1 - Top 10 conductores'
,p_alias=>'RFC1-TOP-10-CONDUCTORES'
,p_step_title=>'RFC1 - Top 10 conductores'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261130165850Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130171653Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18858717304398334775)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130165851Z')
,p_updated_on=>wwv_flow_imp.dz('20261130165851Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16271534633034009537)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>5
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16271531687426009507)
,p_plug_name=>'Top 10 conductores'
,p_static_id=>'top-10-conductores'
,p_title=>'Top 10 conductores'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre||'' ''||e.apellidos AS conductor, jt.calificacion_promedio,',
'       jt.total_resenas, jt.viajes_con_resena',
'FROM JSON_TABLE(',
'  wa_api.llamar(''GET'',''/rfc1?desde=''||:P300_DESDE||''&hasta=''||:P300_HASTA||',
'    CASE WHEN :P300_ZONA IS NOT NULL THEN ''&conductores=''||',
'      (SELECT LISTAGG(c,'','') WITHIN GROUP (ORDER BY c) FROM',
'        (SELECT DISTINCT ve.conductor_id c FROM viajes v',
'         JOIN vehiculos ve ON ve.placa=v.placa_vehiculo',
'         WHERE v.ruta_general=:P300_ZONA)) END),',
'  ''$[*]'' COLUMNS (ord FOR ORDINALITY,',
'    documento_conductor VARCHAR2(20) PATH ''$.documento_conductor'',',
'    calificacion_promedio NUMBER PATH ''$.calificacion_promedio'',',
'    total_resenas NUMBER PATH ''$.total_resenas'',',
'    viajes_con_resena NUMBER PATH ''$.viajes_con_resena'')) jt',
'JOIN estudiantes e ON e.documento_id=jt.documento_conductor',
'ORDER BY jt.ord'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P300_DESDE,P300_HASTA,P300_ZONA'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header=>'Top 10 conductores'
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
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171653Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16271531736048009508)
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16271531736048009508
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171653Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16271532485145009515)
,p_db_column_name=>'CALIFICACION_PROMEDIO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Calificacion Promedio'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16271532343610009514)
,p_db_column_name=>'CONDUCTOR'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16271532511750009516)
,p_db_column_name=>'TOTAL_RESENAS'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Total Resenas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16271532629079009517)
,p_db_column_name=>'VIAJES_CON_RESENA'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Viajes Con Resena'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(18864278780906748693)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CONDUCTOR:CALIFICACION_PROMEDIO:TOTAL_RESENAS:VIAJES_CON_RESENA'
,p_created_on=>wwv_flow_imp.dz('20261130171653Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171653Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16271535095680009541)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16271534633034009537)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16271534798989009538)
,p_name=>'P300_DESDE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16271534633034009537)
,p_item_default=>'2026-01-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16271534882283009539)
,p_name=>'P300_HASTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16271534633034009537)
,p_item_default=>'2026-12-31'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16271534948973009540)
,p_name=>'P300_ZONA'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16271534633034009537)
,p_prompt=>'Zona'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select distinct ruta_general d, ruta_general r from viajes where ruta_general is not null order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'- Todas -'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130171546Z')
,p_updated_on=>wwv_flow_imp.dz('20261130171546Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_00301
begin
wwv_flow_imp_page.create_page(
 p_id=>301
,p_name=>'RFC2 - Evolucion de la reputacion de un conductor'
,p_alias=>'RFC2-EVOLUCION-DE-LA-REPUTACION-DE-UN-CONDUCTOR'
,p_step_title=>'RFC2 - Evolucion de la reputacion de un conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261130165930Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130184130Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18859729618495644373)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130165931Z')
,p_updated_on=>wwv_flow_imp.dz('20261130165931Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16271531853998009509)
,p_name=>'Evolucion de la reputacion de un conductor'
,p_static_id=>'evolucion-de-la-reputacion-de-un-conductor'
,p_title=>'Evolucion de la reputacion de un conductor'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.mes, jt.total_resenas, jt.promedio',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfc2/'' || :P301_CONDUCTOR || ''?anio='' || :P301_ANIO),',
'       ''$[*]'' COLUMNS (',
'         mes           NUMBER PATH ''$.mes'',',
'         total_resenas NUMBER PATH ''$.total_resenas'',',
'         promedio      NUMBER PATH ''$.promedio'')) jt',
'ORDER BY jt.mes'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P301_CONDUCTOR,P301_ANIO'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130183124Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184003Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18876020297047178112)
,p_query_column_id=>1
,p_column_alias=>'MES'
,p_column_display_sequence=>10
,p_column_heading=>'Mes'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130184003Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18876020455424178114)
,p_query_column_id=>3
,p_column_alias=>'PROMEDIO'
,p_column_display_sequence=>30
,p_column_heading=>'Promedio'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130184003Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18876020354110178113)
,p_query_column_id=>2
,p_column_alias=>'TOTAL_RESENAS'
,p_column_display_sequence=>20
,p_column_heading=>'Total Resenas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130184003Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16271535651707009547)
,p_plug_name=>'Evolucion Mensual'
,p_static_id=>'evolucion-mensual'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.mes, jt.total_resenas, jt.promedio',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfc2/'' || :P301_CONDUCTOR || ''?anio='' || :P301_ANIO),',
'       ''$[*]'' COLUMNS (',
'         mes           NUMBER PATH ''$.mes'',',
'         total_resenas NUMBER PATH ''$.total_resenas'',',
'         promedio      NUMBER PATH ''$.promedio'')) jt',
'ORDER BY jt.mes'))
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_ajax_items_to_submit=>'P301_CONDUCTOR,P301_ANIO'
,p_created_on=>wwv_flow_imp.dz('20261130183124Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184130Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16271535833849009549)
,p_region_id=>wwv_flow_imp.id(16271535651707009547)
,p_chart_type=>'line'
,p_height=>'400'
,p_lazy_loading=>false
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
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261130183125Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184130Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16271535974328009550)
,p_chart_id=>wwv_flow_imp.id(16271535833849009549)
,p_static_id=>'promedio_1'
,p_seq=>10
,p_name=>'- Select -'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT LPAD(jt.mes, 2, ''0'') AS mes_lbl, jt.promedio',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfc2/'' || :P301_CONDUCTOR || ''?anio='' || :P301_ANIO),',
'       ''$[*]'' COLUMNS (',
'         mes      NUMBER PATH ''$.mes'',',
'         promedio NUMBER PATH ''$.promedio'')) jt',
'ORDER BY jt.mes'))
,p_ajax_items_to_submit=>'P301_CONDUCTOR,P301_ANIO'
,p_items_value_column_name=>'PROMEDIO'
,p_items_label_column_name=>'MES_LBL'
,p_line_style=>'solid'
,p_line_type=>'auto'
,p_marker_rendered=>'auto'
,p_marker_shape=>'auto'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261130183125Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184130Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(18876019125151178101)
,p_chart_id=>wwv_flow_imp.id(16271535833849009549)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261130183125Z')
,p_updated_on=>wwv_flow_imp.dz('20261130183125Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(18876019264236178102)
,p_chart_id=>wwv_flow_imp.id(16271535833849009549)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261130183125Z')
,p_updated_on=>wwv_flow_imp.dz('20261130183125Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16271535364376009544)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>5
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130183124Z')
,p_updated_on=>wwv_flow_imp.dz('20261130183125Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16271535543190009546)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16271535364376009544)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261130183124Z')
,p_updated_on=>wwv_flow_imp.dz('20261130183124Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16271535490119009545)
,p_name=>'P301_ANIO'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16271535364376009544)
,p_item_default=>'2026'
,p_prompt=>'Anio'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130183124Z')
,p_updated_on=>wwv_flow_imp.dz('20261130183124Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16271535784790009548)
,p_name=>'P301_CONDUCTOR'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16271535364376009544)
,p_item_default=>'1000001'
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select e.nombre||'' ''||e.apellidos d, c.documento_id r from conductores c join estudiantes e on e.documento_id=c.documento_id order by 1'
,p_lov_display_null=>'YES'
,p_lov_null_text=>'1000001'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130183124Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184003Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_00302
begin
wwv_flow_imp_page.create_page(
 p_id=>302
,p_name=>'Perfil comparativo de conductores por universidad'
,p_alias=>'PERFIL-COMPARATIVO-DE-CONDUCTORES-POR-UNIVERSIDAD'
,p_step_title=>'Perfil comparativo de conductores por universidad'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261130170002Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130184913Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18858826057888341990)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130170003Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170003Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18876020640304178116)
,p_plug_name=>'Conductores de la Universidad'
,p_static_id=>'conductores-de-la-universidad'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos AS conductor,',
'       jt.calificacion_promedio,',
'       jt.total_resenas,',
'       jt.porcentaje_respuesta,',
'       jt.promedio_universidad,',
unistr('       DECODE(jt.bajo, ''true'', ''S\00ED'', ''No'') AS bajo_el_promedio'),
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfc3?conductores='' ||',
'         (SELECT LISTAGG(c.documento_id, '','') WITHIN GROUP (ORDER BY c.documento_id)',
'            FROM conductores c',
'            JOIN estudiantes x ON x.documento_id = c.documento_id',
'           WHERE x.universidad = :P302_UNIVERSIDAD)),',
'       ''$[*]'' COLUMNS (',
'         documento_conductor   VARCHAR2(20) PATH ''$.documento_conductor'',',
'         calificacion_promedio NUMBER       PATH ''$.calificacion_promedio'',',
'         total_resenas         NUMBER       PATH ''$.total_resenas'',',
'         porcentaje_respuesta  NUMBER       PATH ''$.porcentaje_respuesta'',',
'         promedio_universidad  NUMBER       PATH ''$.promedio_universidad'',',
'         bajo                  VARCHAR2(5)  PATH ''$.bajo_el_promedio'')) jt',
'JOIN estudiantes e ON e.documento_id = jt.documento_conductor',
'ORDER BY jt.calificacion_promedio DESC'))
,p_plug_source_type=>'NATIVE_IR'
,p_ajax_items_to_submit=>'P302_UNIVERSIDAD'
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
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184810Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(18876020776669178117)
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>18876020776669178117
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184810Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18876021394301178123)
,p_db_column_name=>'BAJO_EL_PROMEDIO'
,p_display_order=>60
,p_column_identifier=>'F'
,p_column_label=>'Bajo El Promedio'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18876020904274178119)
,p_db_column_name=>'CALIFICACION_PROMEDIO'
,p_display_order=>20
,p_column_identifier=>'B'
,p_column_label=>'Calificacion Promedio'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18876020858587178118)
,p_db_column_name=>'CONDUCTOR'
,p_display_order=>10
,p_column_identifier=>'A'
,p_column_label=>'Conductor'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18876021125858178121)
,p_db_column_name=>'PORCENTAJE_RESPUESTA'
,p_display_order=>40
,p_column_identifier=>'D'
,p_column_label=>'Porcentaje Respuesta'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18876021238380178122)
,p_db_column_name=>'PROMEDIO_UNIVERSIDAD'
,p_display_order=>50
,p_column_identifier=>'E'
,p_column_label=>'Promedio Universidad'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18876021078933178120)
,p_db_column_name=>'TOTAL_RESENAS'
,p_display_order=>30
,p_column_identifier=>'C'
,p_column_label=>'Total Resenas'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(18884986115845296332)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'CONDUCTOR:CALIFICACION_PROMEDIO:TOTAL_RESENAS:PORCENTAJE_RESPUESTA:PROMEDIO_UNIVERSIDAD:BAJO_EL_PROMEDIO'
,p_created_on=>wwv_flow_imp.dz('20261130184810Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184810Z')
,p_created_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
,p_updated_by=>'ANA.PRUEBA@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16271535146710009542)
,p_plug_name=>'FIltros'
,p_static_id=>'filtros'
,p_title=>'FIltros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>5
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130183421Z')
,p_updated_on=>wwv_flow_imp.dz('20261130183421Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18876020501969178115)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16271535146710009542)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261130184759Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16271535209936009543)
,p_name=>'P302_UNIVERSIDAD'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16271535146710009542)
,p_item_default=>'Universidad del Rosario'
,p_prompt=>'Universidad'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select distinct universidad d, universidad r from estudiantes where universidad is not null order by 1'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130183421Z')
,p_updated_on=>wwv_flow_imp.dz('20261130184759Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_00303
begin
wwv_flow_imp_page.create_page(
 p_id=>303
,p_name=>'RFA1 - Tablero de Reputacion de conductor'
,p_alias=>'RFA1-TABLERO-DE-REPUTACION-DE-CONDUCTOR'
,p_step_title=>'RFA1 - Tablero de Reputacion de conductor'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261130170052Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18859024559325346980)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130170053Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170053Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18876022400589178134)
,p_plug_name=>'Evolucion'
,p_static_id=>'evolucion'
,p_title=>'Evolucion'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.anio || ''-'' || LPAD(jt.mes, 2, ''0'') AS periodo, jt.promedio',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfa1/'' || :P303_CONDUCTOR ||',
'         ''?desde='' || :P303_DESDE || ''&hasta='' || :P303_HASTA),',
'       ''$.evolucion[*]'' COLUMNS (',
'         anio     NUMBER PATH ''$.anio'',',
'         mes      NUMBER PATH ''$.mes'',',
'         promedio NUMBER PATH ''$.promedio'')) jt',
'ORDER BY jt.anio, jt.mes'))
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_ajax_items_to_submit=>'P303_DESDE,P303_HASTA,P303_CONDUCTOR'
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(18876022532094178135)
,p_region_id=>wwv_flow_imp.id(18876022400589178134)
,p_chart_type=>'bar'
,p_height=>'400'
,p_lazy_loading=>false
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
,p_legend_rendered=>'on'
,p_legend_position=>'auto'
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(18876022643831178136)
,p_chart_id=>wwv_flow_imp.id(18876022532094178135)
,p_static_id=>'new'
,p_seq=>10
,p_name=>'New'
,p_data_source_type=>'SQL'
,p_data_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.anio || ''-'' || LPAD(jt.mes, 2, ''0'') AS periodo, jt.promedio',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfa1/'' || :P303_CONDUCTOR ||',
'         ''?desde='' || :P303_DESDE || ''&hasta='' || :P303_HASTA),',
'       ''$.evolucion[*]'' COLUMNS (',
'         anio     NUMBER PATH ''$.anio'',',
'         mes      NUMBER PATH ''$.mes'',',
'         promedio NUMBER PATH ''$.promedio'')) jt',
'ORDER BY jt.anio, jt.mes'))
,p_items_value_column_name=>'PROMEDIO'
,p_items_label_column_name=>'PERIODO'
,p_assigned_to_y2=>'off'
,p_items_label_rendered=>false
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(18876022791949178137)
,p_chart_id=>wwv_flow_imp.id(18876022532094178135)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(18876022834010178138)
,p_chart_id=>wwv_flow_imp.id(18876022532094178135)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'none'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'on'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18876021453457178124)
,p_plug_name=>'FILTROS'
,p_static_id=>'filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>5
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18876021915004178129)
,p_name=>'Resumen'
,p_static_id=>'resumen_1'
,p_title=>'Resumen'
,p_template=>4075786578761660127
,p_display_sequence=>20
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.total_resenas, jt.resenas_eliminadas,',
'       jt.calificacion_promedio, jt.porcentaje_respondidas',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfa1/'' || :P303_CONDUCTOR ||',
'         ''?desde='' || :P303_DESDE || ''&hasta='' || :P303_HASTA),',
'       ''$.resumen'' COLUMNS (',
'         total_resenas          NUMBER PATH ''$.total_resenas'',',
'         resenas_eliminadas     NUMBER PATH ''$.resenas_eliminadas'',',
'         calificacion_promedio  NUMBER PATH ''$.calificacion_promedio'',',
'         porcentaje_respondidas NUMBER PATH ''$.porcentaje_respondidas'')) jt'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P303_DESDE,P303_HASTA,P303_CONDUCTOR'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18876022291291178132)
,p_query_column_id=>3
,p_column_alias=>'CALIFICACION_PROMEDIO'
,p_column_display_sequence=>30
,p_column_heading=>'Calificacion Promedio'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18876022313694178133)
,p_query_column_id=>4
,p_column_alias=>'PORCENTAJE_RESPONDIDAS'
,p_column_display_sequence=>40
,p_column_heading=>'Porcentaje Respondidas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18876022136980178131)
,p_query_column_id=>2
,p_column_alias=>'RESENAS_ELIMINADAS'
,p_column_display_sequence=>20
,p_column_heading=>'Resenas Eliminadas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18876022014234178130)
,p_query_column_id=>1
,p_column_alias=>'TOTAL_RESENAS'
,p_column_display_sequence=>10
,p_column_heading=>'Total Resenas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18876021879137178128)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(18876021453457178124)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18876021789562178127)
,p_name=>'P303_CONDUCTOR'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(18876021453457178124)
,p_prompt=>'Conductor'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'select e.nombre||'' ''||e.apellidos d, c.documento_id r from conductores c join estudiantes e on e.documento_id=c.documento_id order by 1'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18876021577159178125)
,p_name=>'P303_DESDE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18876021453457178124)
,p_item_default=>'2026-01-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18876021663087178126)
,p_name=>'P303_HASTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18876021453457178124)
,p_item_default=>'2026-12-31'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190148Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190148Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_00304
begin
wwv_flow_imp_page.create_page(
 p_id=>304
,p_name=>'RFA2 - Tablero de reputacion del pasajero'
,p_alias=>'RFA2-TABLERO-DE-REPUTACION-DEL-PASAJERO'
,p_step_title=>'RFA2 - Tablero de reputacion del pasajero'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261130170131Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261130191202Z')
,p_created_by=>'BYCHOPY'
,p_last_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18859090574686350889)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(10004564948591282339)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261130170132Z')
,p_updated_on=>wwv_flow_imp.dz('20261130170132Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18876022999075178139)
,p_plug_name=>'Filtros'
,p_static_id=>'filtros'
,p_title=>'Filtros'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>5
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(16271532220591009513)
,p_name=>'Resumen'
,p_static_id=>'resumen'
,p_title=>'Resumen'
,p_template=>4075786578761660127
,p_display_sequence=>10
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT jt.resenas_escritas,',
'       jt.resenas_con_respuesta,',
'       jt.promedio_otorgado,',
'       jt.calificaciones_recibidas,',
'       jt.promedio_recibido',
'FROM JSON_TABLE(',
'       wa_api.llamar(''GET'', ''/rfa2/'' || :P304_PASAJERO ||',
'         ''?desde='' || :P304_DESDE || ''&hasta='' || :P304_HASTA),',
'       ''$'' COLUMNS (',
'         resenas_escritas         NUMBER PATH ''$.resenas_escritas.total_resenas_escritas'',',
'         resenas_con_respuesta    NUMBER PATH ''$.resenas_escritas.resenas_con_respuesta'',',
'         promedio_otorgado        NUMBER PATH ''$.resenas_escritas.promedio_otorgado'',',
'         calificaciones_recibidas NUMBER PATH ''$.calificaciones_recibidas.total_calificaciones_recibidas'',',
'         promedio_recibido        NUMBER PATH ''$.calificaciones_recibidas.promedio_recibido''',
'       )',
'     ) jt'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P304_DESDE,P304_HASTA'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16271534374618009534)
,p_query_column_id=>4
,p_column_alias=>'CALIFICACIONES_RECIBIDAS'
,p_column_display_sequence=>40
,p_column_heading=>'Calificaciones Recibidas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16271534201218009533)
,p_query_column_id=>3
,p_column_alias=>'PROMEDIO_OTORGADO'
,p_column_display_sequence=>30
,p_column_heading=>'Promedio Otorgado'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16271534417885009535)
,p_query_column_id=>5
,p_column_alias=>'PROMEDIO_RECIBIDO'
,p_column_display_sequence=>50
,p_column_heading=>'Promedio Recibido'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16271534179314009532)
,p_query_column_id=>2
,p_column_alias=>'RESENAS_CON_RESPUESTA'
,p_column_display_sequence=>20
,p_column_heading=>'Resenas Con Respuesta'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(16271534044021009531)
,p_query_column_id=>1
,p_column_alias=>'RESENAS_ESCRITAS'
,p_column_display_sequence=>10
,p_column_heading=>'Resenas Escritas'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_disable_sort_column=>'N'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18876023353517178143)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(18876022999075178139)
,p_button_name=>'BUSCAR'
,p_static_id=>'buscar'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Buscar'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18876023035125178140)
,p_name=>'P304_DESDE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18876022999075178139)
,p_item_default=>'2026-01-01'
,p_prompt=>'Desde'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18876023166025178141)
,p_name=>'P304_HASTA'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(18876022999075178139)
,p_item_default=>'2026-12-31'
,p_prompt=>'Hasta'
,p_format_mask=>'YYYY-MM-DD'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>30
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_on=>wwv_flow_imp.dz('20261130190753Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18876023275413178142)
,p_name=>'P304_PASAJERO'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(18876022999075178139)
,p_item_default=>'1000103'
,p_prompt=>'Pasajero'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT e.nombre || '' '' || e.apellidos || '' ('' || e.documento_id || '')'' AS d,',
'       e.documento_id AS r',
'FROM estudiantes e',
'WHERE e.documento_id IN (SELECT documento_id FROM pasajeros)',
'ORDER BY e.nombre, e.apellidos, e.documento_id'))
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261130190753Z')
,p_updated_on=>wwv_flow_imp.dz('20261130191202Z')
,p_created_by=>'BYCHOPY'
,p_updated_by=>'BYCHOPY'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'Wheels Alpes - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(10004570728669282355)
,p_plug_name=>'Wheels Alpes'
,p_static_id=>'wheels-alpes'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(10004572349318282389)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(10004570728669282355)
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
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10004571636751282388)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(10004570728669282355)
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
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10004572039682282389)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(10004570728669282355)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(10004571289270282387)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(10004570728669282355)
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
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10004576463591282393)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>10004576463591282393
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10004576025449282392)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>10004576025449282392
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10004572747580282390)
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
,p_internal_uid=>10004572747580282390
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10004573773067282391)
,p_page_process_id=>wwv_flow_imp.id(10004572747580282390)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10004574269416282391)
,p_page_process_id=>wwv_flow_imp.id(10004572747580282390)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10004573273512282390)
,p_page_process_id=>wwv_flow_imp.id(10004572747580282390)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(10004574647736282391)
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
,p_internal_uid=>10004574647736282391
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10004575627862282392)
,p_page_process_id=>wwv_flow_imp.id(10004574647736282391)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(10004575175435282392)
,p_page_process_id=>wwv_flow_imp.id(10004574647736282391)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261101220139Z')
,p_updated_on=>wwv_flow_imp.dz('20261101220139Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
end;
/
prompt --application/deployment/definition
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp_shared.create_install(
 p_id=>wwv_flow_imp.id(10004940171655311980)
,p_deinstall_script_clob=>wwv_flow_imp.varchar2_to_clob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261101220635Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261101220635Z')
,p_created_by=>'F.MEJIAL@UNIANDES.EDU.CO'
,p_last_updated_by=>'F.MEJIAL@UNIANDES.EDU.CO'
);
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
