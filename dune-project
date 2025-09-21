(lang dune 3.16)

(name zhorander_com)

(generate_opam_files true)

(source
 (github zhorander/elias_spot))

(authors "Elias Flores")

(maintainers "Elias Flores")

(license LICENSE)

(documentation https://url/to/documentation)

(package
 (name zhorander_com)
 (synopsis "Webapp for my personal website")
 (description "Webapp for my personal website")
 (depends
  ;; General system dependencies
  (ocaml (>= 4.14.2))
  (dune (>= 2))
  ;; Stdlib replacement
  (core (>= v0.16.2))
  ;; Web toolkit
  (opium (>= 0.20.0))
  (tyxml (>= 4.6.0))
  (tyxml-ppx (>= 4.6.0))
  ;; Cohttp for job client requests
  (cohttp (>= 6.1.1))
  (cohttp-lwt (>= 6.1.1))
  ;; Database interface
  (caqti (>= 1.9.0))
  (caqti-lwt (>= 1.9.0))
  (caqti-driver-mariadb (>= 1.9.0))
  (mariadb (>= 1.1.6))
  (ppx_mysql (>= 1.1.3))
  ;; json lib
  (yojson (>= 2.2.2))
  (ppx_deriving_yojson (>= 3.8.0))
  ;; Logs
  (logs (>= 0.7.0))
  ;; Dev dependencies
  (utop :dev)
  (merlin :dev)
  (ocamlformat :dev)
  (ocp-indent :dev)
  (ocaml-lsp-server :dev))
 (tags
  (topics "to describe" your project)))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
