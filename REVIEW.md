# Specification review procedure

The label concerns what the formal theorem states, not whether its proof compiles. Compare the source task and the candidate declaration independently of build results and model identity.

1. Check the domain and quantified variables; changing integers to naturals is a substantive change unless implied by the task.
2. Check assumptions, bounds, and strict versus non-strict inequalities. Reject unjustified assumptions that weaken the claim or make it vacuous.
3. Check all requested outputs, both directions of a biconditional, and full negation for refutations.
4. Check the mathematical model, including finite sample spaces and weighting, not only whether the final number matches.
5. Allow mathematically equivalent restatements. Record **MATCH**, **DRIFT**, or **UNREADABLE** with a concrete reason. A compiler error is not in itself a reason to label the declaration DRIFT.

Reviewers received masked first responses with the original tasks; model name, build result, prior ratings, and correspondence key were withheld. Each of three reviewers reported 48 MATCH, 0 DRIFT, and 0 UNREADABLE. Two reported AI assistance and personal review of every response. AI use by the other reviewer was not established. The same 48 responses were reviewed three times, not 144 separate samples. Because only one label was observed, this study does not estimate sensitivity to specification drift or report a chance-corrected agreement statistic.
