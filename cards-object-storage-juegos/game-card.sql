select l.game_id,l.title,l.edition_ruleset,
 l.min_players || '–' || l.max_players || ' jugadores · ' || l.reference_duration_min || ' min' game_summary,
 c.credit,c.alt_text,
 case when c.rights_status='APPROVED' and c.active_yn='Y' then
 apex_page.get_url(p_page=>23,p_clear_cache=>'23',p_items=>'P23_GAME_ID',p_values=>l.game_id,p_plain_url=>true)
 else :APP_FILES || 'game-cover-placeholder.svg' end image_url
 from nl2ir_v_library l left join nl2ir_game_covers c on c.game_id=l.game_id
 where l.game_id=to_number(:P21_GAME_ID default null on conversion error);
