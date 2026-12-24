---- MODULE Lamp ----
\*          ^ definition.module
CONSTANT Watts
\*       ^ definition.constant
CONSTANT Cost(_)
\*       ^ definition.constant
VARIABLE lit
\*       ^ definition.variable
On == lit = TRUE
\* <- definition.function
Flip(x) == ~x
\* <- definition.function
dim[n \in {1}] == n
\* <- definition.function
LOCAL Hidden == 1
\*    ^ definition.function
LOCAL half[n \in {2}] == n
\*    ^ definition.function
Other == INSTANCE Switch
\* <- definition.module
ASSUME Positive == Watts > 0
\*     ^ definition.function
THEOREM Safe == On => lit
\*      ^ definition.function
====
