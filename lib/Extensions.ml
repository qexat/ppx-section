open Ppxlib

let module_as_section =
  Extension.V3.declare
    "section"
    Extension.Context.structure_item
    Ast_pattern.(
      pstr
        (pstr_module (module_binding ~name:__ ~expr:__) ^:: nil))
    Converters.convert_module_to_section

let module_type_as_section =
  Extension.V3.declare
    "section"
    Extension.Context.signature_item
    Ast_pattern.(
      pstr
        (pstr_modtype
           (module_type_declaration ~name:__ ~type_:(some __))
         ^:: nil))
    Converters.convert_module_type_to_section
