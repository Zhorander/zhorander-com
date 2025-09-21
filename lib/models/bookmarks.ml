open Core

module T = struct 
  type t =
  { name: string
  ; link: string
  ; about: string
  } [@@deriving yojson, fields]

  type key = string
  
  type fields = string * string * string

  let table_name = "bookmarks"
  let key_field = "name"
  let caqti_key_type = Caqti_type.string
  let caqti_types = Caqti_type.(tup3 string string string)
  let caqtup_of_t t = (t.name, t.link, t.about)
  let t_of_caqtup (name, link, about) = {name; link; about}
  let key_of_string s = s
end

module Repository = Model.Make_single_key_repository(T)
