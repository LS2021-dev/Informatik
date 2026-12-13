fib_rek(0, 0):- !.
fib_rek(1, 1):- !.

fib_rek(N, F):-
    N > 1,
    N_1 is N-1,
    N_2 is N-2,
    fib_rek(N_1, F_1),
    fib_rek(N_2, F_2),
   	F is F_1 + F_2.