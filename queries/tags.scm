; Module-level units are the declarations: modules, operator and function definitions,
; `CONSTANT` and `VARIABLE` declarations, and named theorems and assumptions. `LET` definitions and quantifier
; bindings are local.

(module
  name: (identifier) @name) @definition.module

; `LOCAL` hides a definition from instantiating modules; it is still declared by this one.
(module
  [
    (operator_definition
      name: (_) @name) @definition.function
    (local_definition
      (operator_definition
        name: (_) @name) @definition.function)
  ])

(module
  [
    (function_definition
      name: (identifier) @name) @definition.function
    (local_definition
      (function_definition
        name: (identifier) @name) @definition.function)
  ])

(module
  (constant_declaration
    (identifier) @name) @definition.constant)

; `CONSTANT Op(_, _)`
(module
  (constant_declaration
    (operator_declaration
      name: (_) @name)) @definition.constant)

(module
  (variable_declaration
    (identifier) @name) @definition.variable)

; Named theorems and assumptions
(module
  [
    (theorem
      name: (identifier) @name)
    (assumption
      name: (identifier) @name)
  ] @definition.function)

; `M == INSTANCE Other WITH ...`
(module
  (module_definition
    name: (identifier) @name) @definition.module)
