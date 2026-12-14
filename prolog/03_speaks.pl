% who sepaks what langage 
speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

% people can talk if they speak the same langage
talkwith(P1, P2) :-
    speaks(P1, L),
    speaks(P2, L),
    P1 \= P2.