open Ppxlib

let convert_module_to_section ~ctxt _module_name module_expr =
  let loc =
    Expansion_context.Extension.extension_point_loc ctxt
  in
  match module_expr with
  | { pmod_desc = Pmod_structure structure; _ } ->
    let open Ast_builder.Default in
    pstr_include
      ~loc
      (include_infos ~loc (pmod_structure ~loc structure))
  | _ ->
    Location.raise_errorf
      ~loc
      "module%%section expects a struct body"

let convert_module_type_to_section
      ~ctxt
      _module_type_name
      module_type_expr
  =
  let loc =
    Expansion_context.Extension.extension_point_loc ctxt
  in
  match module_type_expr with
  | { pmty_desc = Pmty_signature signature; _ } ->
    let open Ast_builder.Default in
    psig_include
      ~loc
      (include_infos ~loc (pmty_signature ~loc signature))
  | _ ->
    Location.raise_errorf
      ~loc
      "module%%section expects a signature body"
