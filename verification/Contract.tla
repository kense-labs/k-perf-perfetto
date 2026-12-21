---- MODULE Contract ----
\* sync: 4e14f895d7dea07df2a6b235f9e96dbe249f6993
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@4e14f89
\* anchor accepted: verification/model.k:5@4e14f89
\* anchor post: verification/model.k:5@4e14f89
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {14,15,17,18}
Observed == {14,15,17,18}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@4e14f89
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
