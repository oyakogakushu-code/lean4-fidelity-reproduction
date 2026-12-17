import Lean

def space : List (Bool × Bool × Bool × Bool) := [(false,false,false,false),(false,false,false,true),(false,false,true,false),(false,false,true,true),(false,true,false,false),(false,true,false,true),(false,true,true,false),(false,true,true,true),(true,false,false,false),(true,false,false,true),(true,false,true,false),(true,false,true,true),(true,true,false,false),(true,true,false,true),(true,true,true,false),(true,true,true,true)]
def two (q : Bool × Bool × Bool × Bool) : Bool :=
  ([q.1,q.2.1,q.2.2.1,q.2.2.2].filter id).length == 2
theorem result : (space.filter two).length = 6 ∧ (space.filter (fun q => two q && q.1)).length = 3 := by decide
