open Caqti_request.Infix

let create_table_query query_string (module Connection : Caqti_lwt.CONNECTION) =
  let caqti_query =
    (Caqti_type.unit -->. Caqti_type.unit)
    @:- query_string
  in
  Connection.exec caqti_query ()

let create_bookmarks_table =
  create_table_query
    "DROP TABLE bookmarks"

let create_favorite_books_table =
  create_table_query
    "DROP TABLE favorite_books"
    
let migrations =
[ "drop bookmarks table", create_bookmarks_table
; "drop favorite books table", create_favorite_books_table
]

let () = Lwt_main.run (Database.Interface.Migrations.execute migrations)