project_name = zhorander_com
opam_file = $(project_name).opam

.PHONY: deps run run-debug migrate rollback

# Alis to update the opam file and install the needed deps
deps: $(opam_file)
	
build: build-webapp build-client

build-webapp:
	dune build

build-client:
	cd client && yarn build
	mv client/dist .
	mv dist/assets/index*.js dist/assets/index.js

run-main:
	cat .env | xargs dune exec elias_website

run-debug:
	dune exec $(project_name) -- --debug

migrate:
	dune exec migrate_database

rollback:
	dune exec rollback_database

$(opam_file): dune-project
	-dune build @install        # Update the $(project_name).opam file
	-git add $(opam_file)       # opam uses the state of master for it updates
	-git commit $(opam_file) -m "Updating package dependencies"
	opam install . --deps-only  # Install the new dependencies