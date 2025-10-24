open Ppxlib

let () =
  Driver.register_transformation
    ~extensions:
      [ Extensions.module_as_section
      ; Extensions.module_type_as_section
      ]
    "ppx_section"
