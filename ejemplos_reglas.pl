es_par(X):
    %numero(X),
    0 is X mod 2,
    write('El numero es par');
    1 is X mod 2,
    write('El numero es impar').

es_primo(2).
es_primo(N):-
    N > 2,
    \+ divisor(N,2).

divisor(N,D):-
    D * D =< N,
    (N mod D =:= 0; D1 is D + 1, divisor(N,D1)).

factorial(0,1).
factorial(1,1).
factorial(N,F):-
    N > 0,
    N is N - 1,
    factorial(N1, F1),
    F is N * F1.

fibonacci(0,0).
fibonacci(1,1).
fibonacci(N, F):-
    N > 1,
    N1 is N - 1,
    N2 is N - 2,
    fibonacci(N1, F1),
    fibonacci(N2, F2),
    F is F1 + F2.

suma(0,0).
suma(1,1).
suma(N, Resultado):-
    N > 1,
    N1 is N - 1,
    suma(N1, R1),
    Resultado is R1 + N,
    write('Resultado: '),
    write(Resultado).

longitud([],0).
longitud([_|T],N):-
    longitud(T, Suma),
    N is Suma + 1.

/*SUMA DE LOS ELEMENTOS DE UNA LISTA*/
suma_lista([], 0).
suma_lista([H|T], S):-
    suma_lista(T,R),
    S is R + H.

primer_elemento([],null).
primer_elemento([X], X).
primer_elemento([H|T], P):-
    P is H.

ultimo([X], X):-
    write(X).
ultimo([_|T], X):-
    ultimo(T,X).

invertir([],[]).
invertir([H|T], R):-
    invertir(T, RT),
    append(RT, [H], R).

insertar_final(E, [], [E]).
insertar_final(E, [H|T], [H|R]):-
    insertar_final (E, T, R).

eliminar(E, [E|T], T). %Se elimina el primer elemento
eliminar(E, [H|T], [H|R]):-
    eliminar(E, T, R).

%Contar elementos pares
pares([],0).
%cuenta los pares
pares([H|T], N):-
    0 is H mod 2,
    pares(T, R),
    N is R + 1.

%pasa los no pares
pares([_|T], N):-
    pares(T, N).


