(** Interface to an SQL database for storing blog posts *)

open Core
open Opium

(* Type aliases for the sake of documentation and explication *)
type 'err caqti_conn_pool =
  (Caqti_lwt.connection, [> Caqti_error.connect] as 'err) Caqti_lwt.Pool.t

type ('res, 'err) query =
  Caqti_lwt.connection -> ('res, [< Caqti_error.t ] as 'err) result Lwt.t

type ('res, 'err) query_result = ('res, [> Caqti_error.call_or_retrieve ] as 'err) result Lwt.t

let url = Sys.getenv "DBMS_HOST"
  |> function | Some host -> host
              | None -> "127.0.0.1"
let password = Sys.getenv "DBMS_PASSWORD"
let user = Sys.getenv "DBMS_USER"
let port = Sys.getenv "DBMS_PORT" |> function Some p -> p | None -> "3306"
let database = Sys.getenv "DBMS_DB" |> Option.value_exn ~message:"`DBMS_DB` environment variable must be set"
let connection_uri =
  match user with
    | Some u -> Printf.sprintf "mariadb://%s@%s:%s/%s" u url port database
    | _ -> Printf.sprintf "mariadb://%s:%s/%s" url port database

let connect () =
  connection_uri
  |> Uri.of_string
  |> fun uri -> Uri.with_password uri password
  |> Caqti_lwt.connect_pool ~max_size:10
  |> function | Ok pool -> pool
              | Error err -> failwith (Caqti_error.show err)

let query_pool query pool =
  Caqti_lwt.Pool.use query pool
  |> Lwt_result.map_error Caqti_error.show

type 'err db_pool = 'err caqti_conn_pool
let key: _ db_pool Opium.Context.key = Opium.Context.Key.create ("db pool", fun _ -> sexp_of_string "db_pool")

let middleware app =
  let pool = connect () in
  let filter handler (req : Request.t) =
    let env = Context.add key pool req.env in
    handler {req with env}
  in
  let m = Rock.Middleware.create ~name:"database connection pool" ~filter in
  App.middleware m app

let query_db query (req: Request.t) =
  req.env
  |> Context.find_exn key
  |> query_pool query

module Migrations = struct
  let execute migrations =
    let run pool (migration_name, migration_task) =
      let%lwt () = Lwt_io.printf "Running: %s\n" migration_name in
      match%lwt query_pool (fun c -> migration_task c) pool with
        | Ok () -> Lwt.return ()
        | Error err -> failwith (Printf.sprintf "Failed to run migration: %s [%s]" migration_name err)
    in
    let pool = connect () in
    Lwt_list.iter_s (run pool) migrations
end