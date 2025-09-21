open Caqti_request.Infix

let create_table_query query_string (module Connection : Caqti_lwt.CONNECTION) =
  let caqti_query =
    (Caqti_type.unit -->. Caqti_type.unit)
    @:- query_string
  in
  Connection.exec caqti_query ()

let create_bookmarks_table =
  create_table_query
    "CREATE TABLE IF NOT EXISTS bookmarks (name VARCHAR(64) NOT NULL, link TEXT NOT NULL, about TEXT NOT NULL)"

let create_blog_preview_table =
  create_table_query
    "CREATE TABLE IF NOT EXISTS blog_preview (id VARCHAR(24) NOT NULL, title VARCHAR(32) NOT NULL, link TEXT NOT NULL, date TEXT NOT NULL)"

let migrations =
[ "create bookmarks table", create_bookmarks_table
; "create blog preview table", create_blog_preview_table
]

let () = Lwt_main.run (Database.Interface.Migrations.execute migrations)