---- MODULE Contract ----
\* sync: f68bcbf149a091606da8fb8ea083687dc9822e3e
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f68bcbf
\* anchor accepted: verification/model.k:5@f68bcbf
\* anchor post: verification/model.k:5@f68bcbf
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,5,6,7,8,9,10}
Observed == {2,3,4,5,6,7,8,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f68bcbf
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
