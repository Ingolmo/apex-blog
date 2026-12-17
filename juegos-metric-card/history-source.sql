with selected_game as (
select l.*
    from nl2ir_v_library l
    where l.game_id = case
        when regexp_like(:P21_GAME_ID, '^[0-9]{1,4}$')
        then to_number(:P21_GAME_ID)
    end
)
select s.session_id, g.title, s.played_on, s.player_count,
       s.actual_duration_min,
       case s.completed_yn
           when 'Y' then 'Completada'
           else 'Sin completar'
       end play_status
from selected_game g
join nl2ir_play_sessions s on s.game_id = g.game_id
order by s.played_on desc, s.session_id desc;
