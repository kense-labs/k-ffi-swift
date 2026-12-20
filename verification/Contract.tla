---- MODULE Contract ----
\* sync: 0b105296d4448e8b662ca126c63ff0b2b97f94df
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@0b10529
\* anchor accepted: verification/model.k:5@0b10529
\* anchor post: verification/model.k:5@0b10529
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {5,6,9,10}
Observed == {5,6,9,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@0b10529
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
