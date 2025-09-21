open Core

module T = struct 
  type t =
  { id: string
  ; title: string
  ; link: string
  ; date: string
  } [@@deriving yojson, fields]

  type key = string
  
  type fields = string * string * string * string

  let table_name = "blog_preview"
  let key_field = "id"
  let caqti_key_type = Caqti_type.string
  let caqti_types = Caqti_type.(tup4 string string string string)
  let caqtup_of_t t = (t.id, t.title, t.link, t.date)
  let t_of_caqtup (id, title, link, date) = {id; title; link; date}
  let key_of_string s = s
end

module Repository = Model.Make_single_key_repository(T)
