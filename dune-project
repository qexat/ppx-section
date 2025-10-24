(lang dune 3.20)

(name ppx-section)

(generate_opam_files true)

(source
 (github qexat/ppx-section))

(authors "lexa <hello@lexa.qexat.com>")

(maintainers "lexa <hello@lexa.qexat.com>")

(license MIT)

(documentation https://qexat.github.io/ppx-section)

(package
 (name ppx-section)
 (synopsis "A PPX to split modules into sections")
 (description
  "ppx-section is a PPX that allows to split a module into meaningful parts, enabling section-scoped opens.")
 (depends
  (ocaml
   (>= 5.2))
  (ppxlib
   (>= 0.27.0)))
 (tags
  (ppx sections modules)))
