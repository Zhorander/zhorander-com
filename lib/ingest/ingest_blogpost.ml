open Cohttp
open Cohttp_lwt_unix
open Core

type post =
{ id: string
; uuid: string
; title: string
; slug: string
; html: string
; comment_id: string
; feature_image: string option
; featured: bool
; visibility: string
; created_at: string
; updated_at: string
; published_at: string
; custom_excerpt: string option
; codeinjection_head: string option
; codeinjection_foot: string option
; custom_template: string option
; canonical_url: string option
; url: string
; excerpt: string
; reading_time: int
; access: bool
; comments: bool
; og_image: string option
; og_title: string option
; og_description: string option
; twitter_image: string option
; twitter_title: string option
; twitter_description: string option
; meta_title: string option
; meta_description: string option
; email_subject: string option
; frontmatter: string option
; feature_image_alt: string option
; feature_image_caption: string option
} [@@deriving yojson]

type pagination =
{ page: int
; limit: int
; pages: int
; total: int
; next: int option
; prev: int option
} [@@deriving yojson]

type meta =
{ pagination: pagination
} [@@deriving yojson]

type post_list =
{ posts: post list
; meta: meta
} [@@deriving yojson]

let src = Logs.Src.create "Ingest.Ingest_blogpost" ~doc:"Logs blog ingest events"
module Log = (val Logs.src_log src : Logs.LOG)

let base_uri =
  Sys.getenv "API_URL"
  |> Option.value_exn ~message:"API_URL not set!"
let key =
  Sys.getenv "API_KEY"
  |> Option.value_exn ~message:"API_KEY not set!"

let posts_uri =
  Printf.sprintf "%s/content/posts/?key=%s" base_uri key
  |> Uri.of_string

let query_posts () =
  Log.info (fun m -> m "Pulling blogposts..");
  let%lwt (resp, body) = Client.get posts_uri in
  let code = resp |> Response.status |> Code.code_of_status in
  Log.info (fun m -> m "Response Code from [%s]: %d" (Uri.to_string posts_uri) code);
  let%lwt body = Cohttp_lwt.Body.to_string body in
  let posts = Yojson.Safe.from_string body
    |> post_list_of_yojson
    |> function
      | Ok posts -> posts
      | Error message ->
        Log.err (fun m -> m "Failed to convert body to struct:\n>>>>>>>>>>\n%s\n<<<<<<<<<<"
          (Yojson.Safe.pretty_to_string (Yojson.Safe.from_string body)));
        failwith message
  in
  Lwt.return posts
