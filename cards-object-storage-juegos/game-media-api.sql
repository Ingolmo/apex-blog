-- Private bucket access: the Web Credential never reaches the browser.
whenever sqlerror exit failure rollback
create or replace package nl2ir_game_media_api authid definer as
    function is_editor return boolean;
    procedure save_game(p_game_id number, p_title varchar2, p_edition varchar2,
        p_temp_name varchar2, p_credit varchar2, p_alt_text varchar2, p_approved varchar2);
    procedure retire_cover(p_game_id number);
    procedure read_cover(p_game_id number, p_blob out blob, p_mime out varchar2);
end;
/
create or replace package body nl2ir_game_media_api as
    c_credential constant varchar2(30) := 'oci_game_covers';
    c_limit constant pls_integer := 2 * 1024 * 1024;

    function is_editor return boolean is
        l_count pls_integer;
    begin
        if not apex_authentication.is_authenticated then return false; end if;
        select count(*) into l_count from nl2ir_media_config
         where application_id = apex_application.g_flow_id
           and upper(editor_username) = upper(apex_application.g_user);
        return l_count = 1;
    end;

    procedure require_editor is
    begin
        if not is_editor then raise_application_error(-20001, 'No tienes permiso para editar esta colección.'); end if;
    end;

    function object_url(p_key varchar2) return varchar2 is
        l_base nl2ir_media_config.base_url%type;
    begin
        if not regexp_like(p_key, '^covers/[0-9]+/[a-z0-9-]+[.](webp|png|jpg)$') then
            raise_application_error(-20002, 'Referencia de imagen no válida.');
        end if;
        select base_url into l_base from nl2ir_media_config
         where application_id = apex_application.g_flow_id;
        return l_base || p_key;
    end;

    function get_object(p_key varchar2) return blob is
        l_result blob;
    begin
        apex_web_service.g_request_headers.delete;
        l_result := apex_web_service.make_rest_request_b(
            p_url => object_url(p_key), p_http_method => 'GET',
            p_credential_static_id => c_credential, p_transfer_timeout => 20);
        if apex_web_service.g_status_code != 200 then
            raise_application_error(-20003, 'No se ha podido recuperar la imagen del bucket.');
        end if;
        return l_result;
    end;

    procedure save_game(p_game_id number, p_title varchar2, p_edition varchar2,
        p_temp_name varchar2, p_credit varchar2, p_alt_text varchar2, p_approved varchar2) is
        l_current_title nl2ir_games.title%type;
        l_blob blob;
        l_check blob;
        l_response clob;
        l_signature varchar2(32);
        l_mime varchar2(100);
        l_ext varchar2(4);
        l_key varchar2(500);
    begin
        require_editor;
        if trim(p_title) is null or trim(p_edition) is null then
            raise_application_error(-20004, 'Indica el título y la edición.');
        end if;
        -- Validate before the remote write. The row lock serializes this editor workflow.
        select title into l_current_title from nl2ir_games
         where game_id = p_game_id and active_yn = 'Y' for update wait 5;
        if p_temp_name is not null then
            if trim(p_credit) is null or nvl(p_approved, 'N') != 'Y' then
                raise_application_error(-20005, 'Indica el crédito y confirma que puedes usar esta imagen.');
            end if;
            select blob_content into l_blob from apex_application_temp_files
             where name = p_temp_name and application_id = apex_application.g_flow_id;
            if dbms_lob.getlength(l_blob) < 12 or dbms_lob.getlength(l_blob) > c_limit then
                raise_application_error(-20006, 'La imagen debe ocupar entre 12 bytes y 2 MB.');
            end if;
            l_signature := rawtohex(dbms_lob.substr(l_blob, 12, 1));
            if substr(l_signature, 1, 16) = '89504E470D0A1A0A' then
                l_mime := 'image/png'; l_ext := 'png';
            elsif substr(l_signature, 1, 6) = 'FFD8FF' then
                l_mime := 'image/jpeg'; l_ext := 'jpg';
            elsif substr(l_signature, 1, 8) = '52494646' and substr(l_signature, 17, 8) = '57454250' then
                l_mime := 'image/webp'; l_ext := 'webp';
            else
                raise_application_error(-20007, 'Utiliza una imagen PNG, JPEG o WebP.');
            end if;
            -- Header checks constrain formats; they do not replace a full image decoder.
            l_key := 'covers/' || to_char(p_game_id, 'FM9990') || '/' || lower(rawtohex(sys_guid())) || '.' || l_ext;
            apex_web_service.g_request_headers.delete;
            apex_web_service.g_request_headers(1).name := 'Content-Type';
            apex_web_service.g_request_headers(1).value := l_mime;
            apex_web_service.g_request_headers(2).name := 'If-None-Match';
            apex_web_service.g_request_headers(2).value := '*';
            l_response := apex_web_service.make_rest_request(
                p_url => object_url(l_key), p_http_method => 'PUT', p_body_blob => l_blob,
                p_credential_static_id => c_credential, p_transfer_timeout => 20);
            if apex_web_service.g_status_code not in (200,201) then
                raise_application_error(-20008, 'No se ha podido guardar la imagen. La referencia anterior se conserva.');
            end if;
            l_check := get_object(l_key);
            if dbms_lob.compare(l_blob, l_check) != 0 then
                raise_application_error(-20009, 'La comprobación de la imagen ha fallado. La referencia anterior se conserva.');
            end if;
            merge into nl2ir_game_covers c using (select p_game_id game_id from dual) s
            on (c.game_id = s.game_id)
            when matched then update set c.object_key=l_key, c.content_type=l_mime,
                c.credit=p_credit, c.alt_text=p_alt_text, c.source_url=null,
                c.rights_status='APPROVED', c.active_yn='Y', c.sha256=null
            when not matched then insert (game_id,object_key,content_type,credit,alt_text,rights_status,active_yn)
                values (p_game_id,l_key,l_mime,p_credit,p_alt_text,'APPROVED','Y');
        end if;
        update nl2ir_games set title=trim(p_title), edition_ruleset=trim(p_edition)
         where game_id=p_game_id and active_yn='Y';
        -- APEX owns the transaction. A failed DB save can leave an unreferenced object.
    end;

    procedure retire_cover(p_game_id number) is
    begin
        require_editor;
        update nl2ir_game_covers set active_yn='N' where game_id=p_game_id;
    end;

    procedure read_cover(p_game_id number, p_blob out blob, p_mime out varchar2) is
        l_key nl2ir_game_covers.object_key%type;
    begin
        if not apex_authentication.is_authenticated then
            raise_application_error(-20010, 'Inicia sesión para ver la imagen.');
        end if;
        select c.object_key,c.content_type into l_key,p_mime
          from nl2ir_game_covers c join nl2ir_games g on g.game_id=c.game_id
         where c.game_id=p_game_id and g.active_yn='Y'
           and c.active_yn='Y' and c.rights_status='APPROVED';
        p_blob := get_object(l_key);
    end;
end;
/
show errors
