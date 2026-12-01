whenever sqlerror exit failure rollback


declare
    l_count number;
begin
    select count(*) into l_count from user_tables where table_name = 'NL2IR_GAME_COVERS';
    if l_count = 0 then
        execute immediate q'[

create table nl2ir_game_covers (
    game_id number(4) not null,
    object_key varchar2(500 char) not null,
    content_type varchar2(100 char) not null,
    source_url varchar2(1000 char),
    credit varchar2(500 char) not null,
    alt_text varchar2(300 char),
    rights_status varchar2(20 char) default 'PENDING' not null,
    active_yn char(1 char) default 'N' not null,
    sha256 varchar2(64 char),
    constraint nl2ir_game_covers_pk primary key (game_id),
    constraint nl2ir_covers_game_fk foreign key (game_id) references nl2ir_games(game_id),
    constraint nl2ir_covers_rights_ck check (rights_status in ('PENDING', 'APPROVED', 'REJECTED')),
    constraint nl2ir_covers_active_ck check (active_yn in ('Y','N')),
    constraint nl2ir_covers_type_ck check (
        content_type in ('image/webp','image/png','image/jpeg','image/svg+xml')
    ),
    constraint nl2ir_covers_key_ck check (
        regexp_like(object_key, '^covers/[0-9]+/[a-z0-9-]+[.](webp|png|jpg|svg)$')
    )
)
        ]';
    end if;
end;
/
