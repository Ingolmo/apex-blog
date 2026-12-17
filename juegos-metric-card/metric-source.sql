with selected_game as (
select l.*
    from nl2ir_v_library l
    where l.game_id = case
        when regexp_like(:P21_GAME_ID, '^[0-9]{1,4}$')
        then to_number(:P21_GAME_ID)
    end
), stats as (
select g.game_id, g.title,
       count(s.session_id) completed_count,
       round(avg(s.actual_duration_min), 1) avg_duration_min,
       round(avg(s.actual_duration_min), 1) - g.reference_duration_min duration_delta_min,
       min(s.actual_duration_min) min_duration_min,
       max(s.actual_duration_min) max_duration_min,
       max(s.played_on) last_completed_on
from selected_game g
left join nl2ir_play_sessions s on s.game_id = g.game_id and s.completed_yn = 'Y'
group by g.game_id, g.title, g.reference_duration_min
)
select 1 metric_order, 'Partidas completadas' metric_title,
       completed_count metric_number, cast(null as date) metric_date,
       to_char(completed_count, 'FM9999990') metric_text,
       'Historial compartido' metric_meta,
       'fa-list-ol' metric_icon,
       cast(null as varchar2(24)) badge_value,
       cast(null as varchar2(7)) badge_state
from stats
union all
select 2, 'Duración media', avg_duration_min, cast(null as date),
       case when completed_count = 0 then 'Sin historial'
            else to_char(avg_duration_min, 'FM999990D0', 'NLS_NUMERIC_CHARACTERS='',.''') || ' min' end,
       case when completed_count = 0 then 'No hay partidas completadas para calcularla'
            when completed_count = 1 then 'Basada en 1 partida completada'
            else 'Basada en ' || to_char(completed_count, 'FM9999990') || ' partidas completadas' end,
       'fa-clock-o',
       case when duration_delta_min is not null then
           case when duration_delta_min > 0 then '+' else '' end
           || to_char(duration_delta_min,
                      case when duration_delta_min = trunc(duration_delta_min)
                           then 'FM999990' else 'FM999990D0' end,
                      'NLS_NUMERIC_CHARACTERS='',.''')
           || ' min'
       end,
       case when duration_delta_min > 0 then 'warning'
            when duration_delta_min is not null then 'info' end
from stats
union all
select 3, 'Última partida completada', cast(null as number), last_completed_on,
       case when last_completed_on is null then 'Sin historial'
            else to_char(last_completed_on, 'YYYY-MM-DD') end,
       case when last_completed_on is null then 'Sin partidas completadas' end,
       'fa-calendar', null, null
from stats
order by metric_order;
