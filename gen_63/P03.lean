import Lean

def tosses : List (Bool × Bool × Bool × Bool) :=
  [(false, false, false, false),
   (false, false, false, true),
   (false, false, true, false),
   (false, false, true, true),
   (false, true, false, false),
   (false, true, false, true),
   (false, true, true, false),
   (false, true, true, true),
   (true, false, false, false),
   (true, false, false, true),
   (true, false, true, false),
   (true, false, true, true),
   (true, true, false, false),
   (true, true, false, true),
   (true, true, true, false),
   (true, true, true, true)]

def twoTrue (p : Bool × Bool × Bool × Bool) : Bool :=
  ([p.1, p.2.1, p.2.2.1, p.2.2.2].filter (fun b => b)).length == 2

theorem p03 : (tosses.filter twoTrue).length = 6 ∧
    ((tosses.filter twoTrue).filter (fun p => p.1)).length = 3 := by decide
