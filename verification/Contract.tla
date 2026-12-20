---- MODULE Contract ----
\* sync: 91d7bb80bfe1e220b664aaa4bdb3ea71a6fd7028
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@91d7bb8
\* anchor accepted: verification/model.k:5@91d7bb8
\* anchor post: verification/model.k:5@91d7bb8
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,11,12}
Observed == {6,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@91d7bb8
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
