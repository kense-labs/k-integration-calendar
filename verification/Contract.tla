---- MODULE Contract ----
\* sync: 206fce47ae9338bf739a7f7b9cdf6ea340b6dbad
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@206fce4
\* anchor accepted: verification/model.k:5@206fce4
\* anchor post: verification/model.k:5@206fce4
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1}
Observed == {1}
PostOK == {1,2,3,4,5,6,7,8,9}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@206fce4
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
