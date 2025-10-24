# ppx-section

`ppx-section` is a PPX that allows to split a module into meaningful parts, enabling section-scoped `open`s.

## Example usage

(Definitions elided for simplicity)

```ocaml
type t = ...

module%section Formatting = struct
  open Ansifmt

  let format : t -> Fmt.t = ...
end

(* format is available here but Ansifmt isn't open anymore *)
```

## Should I use this?

Very, very parsimoniously. `open` is more generally to be frowned upon ; this pattern only makes it slightly less bad practice.

## How it works

`ppx-section` simply rewrites the module definition into
an inlined `include` of the struct. That is, the above example outputs the following:

```ocaml
type t = ...

include struct
  open Ansifmt

  let format : t -> Fmt.t = ...
end
```

Note that the result is actually shorter. The goal here isn't to save keystrokes, but to make the intent of sectioning more obvious.
