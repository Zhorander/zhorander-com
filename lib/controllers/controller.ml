open Core
open Opium

module type S = sig
  val path : string
end

type request_route = (Request.t -> Response.t Lwt.t) Router.t -> (Request.t -> Response.t Lwt.t) Router.t

module type Controller_single_key = sig
  include S

  module M : Models.Model.Single_key_model
  module R : Models.Model.Single_key_repository with type t := M.t and type key := M.key
end

module type Job = sig
  include S

  val execute : Request.t -> (string, string) Lwt_result.t
end

module type Crud_single_key = sig
  val create : request_route
  val read : request_route
  val read_all : request_route
  val update : request_route
  val delete : request_route
end

module Create_job_controller(M: Job) = struct
  let execute router =
    let handler req =
      match%lwt M.execute req with
      | Ok t ->
        Response.of_plain_text t
        |> Lwt.return
      | Error msg ->
        `Assoc [("result", (`String "error")); ("error_message", `String msg)]
        |> Response.of_json
        |> Lwt.return
    in
    let route = M.path ^ "/execute" in
    Router.add router ~route:(Route.of_string route) ~action:handler ~meth:`GET
end

module Create_crud_single_key(C : Controller_single_key) = struct
  let create router =
    let handler req =
      let%lwt json = Request.to_json_exn req in
      let%lwt insert = match C.M.of_yojson json with
        | Ok t -> C.R.add t req
        | Error err -> (Lwt.return err |> Lwt_result.error)
      in
      match insert with
        | Ok _ -> Response.of_plain_text "Inserted data\n" |> Lwt.return
        | Error err -> Response.of_plain_text (Printf.sprintf "Failed to insert data: %s\n" err) |> Lwt.return
    in
    let route = C.path ^ "/create" in
    Router.add router ~route:(Route.of_string route) ~action:handler ~meth:`POST

  let update router = router
  let delete router = router
  let read router =
    let handler req =
    let id = Router.param req "id" |> C.M.key_of_string in
    match%lwt C.R.get id req with
    | Ok t ->
      Option.map ~f:(C.M.to_yojson) t
      |> Option.map ~f:Response.of_json
      |> (function Some value -> Lwt.return value | None -> Lwt.return (Response.of_plain_text ""))
    | Error msg ->
      `Assoc [("result", (`String "error")); ("error_message", `String msg)]
      |> Response.of_json
      |> Lwt.return
  in
  let route = C.path ^ "/get/:id" in
  Router.add router ~route:(Route.of_string route) ~action:handler ~meth:`GET

  let read_all router =
    let path = Route.of_string (C.path^"/all") in
    let handler req =
      match%lwt C.R.all req with
      | Ok favorites ->
        `List (List.map ~f:C.M.to_yojson favorites)
        |> Response.of_json
        |> Lwt.return
      | Error msg ->
        `Assoc [("result", (`String "error")); ("error_message", `String msg)]
        |> Response.of_json
        |> Lwt.return
    in
    Router.add router ~action:handler ~meth:`GET ~route:path
end
