(* data type definition *)
Inductive day: Type := 
| monday
| tuesday
| wednesday
| thursday
| friday
| saturday
| sunday.


(* a function on days => pattern matching *)
Definition next_weekday (d: day): day :=
    match d with
    | monday => tuesday
    | tuesday => wednesday
    | wednesday => thursday
    | thursday => friday
    | friday => saturday
    | saturday => sunday
    | sunday => monday
    end.

(* simplification *)
Compute (next_weekday friday).




(* expected results - just like in testing libraries *)
Example test_next_weekday:
    (next_weekday(next_weekday saturday)) = monday.

(*
    Proof   
    simplify => evaluates/reduces computable expressions in the goal
    reflexivity => x = x for any x
    Qed => quod erat demonstrandum
 *)
Proof. simpl. reflexivity. Qed.