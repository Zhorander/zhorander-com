module T : Controller.Controller_single_key = struct
  let path = "/blog_preview"

  module R = Models.Blogpost_preview.Repository
  module M = Models.Blogpost_preview.T
end

module Crud_controller = Controller.Create_crud_single_key(T)