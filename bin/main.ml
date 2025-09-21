open Opium
open Tyxml

(** Main webapp that serves both the react application and the read endpoints *)

let static = Middleware.static_unix
  ~local_path:"./dist/"
  ~uri_prefix:"/"
  ()

let%html mypage =
  {|<html>
      <head>
        <meta charset="UTF-8" />
        <link rel="icon" href="/favicon.png" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Elias' Spot</title>
        <script type="module" src="/assets/index.js"></script>
        <link rel="stylesheet" href="/assets/index-2r7T1B5l.css">
      </head>
      <body class="">
        <div id="root"></div>
        <script>
          var global = global || window
        </script>
        <footer class="bg-slate-600">
          <div class="items-center justiy-center text-center">
            <p>&copy; 2025 Elias' Spot </p>
            <a href="/about">About</a> |
            <a href="/contact">Contact</a> |
            <a href="https://blog.zhorander.com">Blog</a>
          </div>
        </footer>
      </body>
     </html>
|}
let port =
  match Core.Sys.getenv "PORT" with
    | Some p -> Core.Int.of_string p
    | None -> 8000

(** Add routes for only reading models from the database *)
let routes_middleware =
  Router.empty
  |> Controllers.Bookmarks.Crud_controller.read_all
  |> Controllers.Bookmarks.Crud_controller.read
  |> Controllers.Blog_preview.Crud_controller.read_all
  |> Controllers.Blog_preview.Crud_controller.read
  |> Middleware.router

let app =
  App.empty
  |> App.cmd_name "Elias' Spot Personal Webpage"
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
  |> App.middleware static
  |> App.port port
  |> Database.Interface.middleware
  |> App.middleware routes_middleware
  |> App.get "/" (fun _ -> Lwt.return @@ Response.of_html mypage)
  |> App.get "/about" (fun _ -> Lwt.return @@ Response.of_html mypage)
  |> App.get "/contact" (fun _ -> Lwt.return @@ Response.of_html mypage)

let log_level = Some Logs.Info

(** Configure the Logger **)
let set_logger () =
  Logs.set_reporter (Logs_fmt.reporter ());
  Logs.set_level log_level

(** Run the application **)
let () =
  set_logger ();
  App.run_command app
