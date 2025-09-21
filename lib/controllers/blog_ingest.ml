module T : Controller.Job = struct
  let path = "/ingest/pull_previews"

  let src = Logs.Src.create "Controllers.Blog_ingest" ~doc:"Logs blog ingest events"
  module Log = (val Logs.src_log src : Logs.LOG)

  (** Call the service to query blog posts from the blog and turn them into preview models and ingest them into the database *)
  let execute req =
    Log.info (fun m -> m "Querying Posts [%s]" (Uri.to_string Ingest.Ingest_blogpost.posts_uri));
    let%lwt posts = Ingest.Ingest_blogpost.query_posts () in
    let query_to_preview : Ingest.Ingest_blogpost.post -> Models.Blogpost_preview.T.t = fun query ->
      {id = query.id; title = query.title; link = query.url; date = query.created_at}
    in
    Log.info (fun m -> m "Mapping posts to models");
    let previews: Models.Blogpost_preview.T.t list = List.map query_to_preview posts.posts
    in
    Log.info (fun m -> m "Inserting into database");
    let%lwt () = Lwt_list.iter_p
      (fun preview ->
        match%lwt Models.Blogpost_preview.Repository.add preview req with
        | Ok () -> Lwt.return ()
        | Error err ->
          Log.err (fun m -> m "Failed to ingest blog preview: %s" preview.title);
          failwith (Printf.sprintf "Failed to ingest blog previews: %s" err))
      previews
    in
    Lwt_result.ok (Lwt.return "done")
end

module Job_controller = Controller.Create_job_controller(T)