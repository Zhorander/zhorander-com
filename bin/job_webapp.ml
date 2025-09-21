open Opium

(** This webapp is to control jobs associated with the main web application.
 * It also handles endpoints to insert other records into the database, such as
 * bookmarks.
 *)

let port =
  match Core.Sys.getenv "PORT" with
    | Some p -> Core.Int.of_string p
    | None -> 8001
    
(** Add routes for the blog ingest job and for creating bookmarks *)
let routes_middleware =
  Router.empty
  |> Controllers.Blog_ingest.Job_controller.execute
  |> Controllers.Bookmarks.Crud_controller.create
  |> Middleware.router

let app =
  App.empty
  |> App.cmd_name "Elias's Spot Job Control"
  |> App.middleware (
    Middleware.allow_cors
      ~headers:[
        "Access-Control-Allow-Origin"
        ; "Access-Control-Allow-Headers"
        ; "Authorization"
        ; "Access-Control-Allow-Method"
        ; "Access-Control-Allow-Credentials"
        ; "Content-Type"]
      ~origins:["http://localhost:8080"]
      ~methods:[`GET; `POST]
      ~credentials:true
      ())
  |> App.port port
  |> Database.Interface.middleware
  |> App.middleware routes_middleware

let log_level = Some Logs.Info

(** Configure the Logger **)
let set_logger () =
  Logs.set_reporter (Logs_fmt.reporter ());
  Logs.set_level log_level

(** Run the application **)
let () =
  set_logger ();
  App.run_command app
