-- Run after install.sql. Keep environment values out of the public example.
whenever sqlerror exit failure rollback
create table nl2ir_media_config (
    application_id number primary key,
    base_url varchar2(1000 char) not null,
    editor_username varchar2(255 char) not null,
    constraint nl2ir_media_endpoint_ck check (
        regexp_like(base_url, '^https://objectstorage[.][a-z0-9-]+[.]oraclecloud[.]com/n/[a-z0-9]+/b/[A-Za-z0-9._-]+/o/$')
    )
);
-- Configure one row for your application using local, unversioned SQL.
-- insert into nl2ir_media_config values (<APP_ID>, '<BUCKET_OBJECT_BASE_URL>', '<EDITOR_USERNAME>');
