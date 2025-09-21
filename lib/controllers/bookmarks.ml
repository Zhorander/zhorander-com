module T : Controller.Controller_single_key = struct
  let path = "/bookmarks"

  module R = Models.Bookmarks.Repository
  module M = Models.Bookmarks.T
end

module Crud_controller = Controller.Create_crud_single_key(T)