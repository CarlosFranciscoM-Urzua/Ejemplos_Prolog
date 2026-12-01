arbol(
    arbol(8,
        arbol(3,
            arbol(1, nil, nil),
            arbol(6, nil, nil)
        ),
        arbol(10, nil, arbol(14, nil, nil))
    )
).

raiz(arbol(X,_,_),X).

buscar(X, arbol(X,_,_), X).             %CASO BASE
buscar(X, arbol(_, Izq, _), R):-        %BUSCAR EN LA IZQUIERDA
    Izq \= nil,
    buscar(X, Izq, R).
buscar(X, arbol(_, _, Der), R):-        %BUSCAR EN DERECHA
    Der \= nil,
    buscar(X, Der, R).


%Arbol vacio
hojas(nil,0).

%es hoja si ambos subarboles son nil
hojas(arbol(_, nil, nil),1).

%Sumar hojas subarbol izquierdo y derecho
hojas(arbol(_,Izq,Der), Total):-
    hojas(Izq, H1),
    hojas(Der, H2),
    Total is H1 + H2.

%PROFUNDIDAD
%Arbol vacio
profundidad(nil, 0).

profundidad(arbol(_, Izq, Der), P):-
    profunidad(Izq, P1), 
    profundidad(Der,P2),
    P is max(P1, P2) + 1.


nodos(nil, 0).

nodos(arbol(_, Izq, Der), N):-
    nodos(Izq, Ni),
    nodos(Der, Nd),
    N is Ni + Nd + 1.

preorden(nil, []).

preorden(arbol(X, Izq, Der), L):-
    preorden(Izq, L1),
    preorden(Der, L2),
    append([X|L1], L2, L).

inorden(nil, []).
inorden(arbol(X, Izq, Der), L):-
    inorden(Izq, L1),
    inorden(Der, L2),
    append(L1, [X  | L2], L).

postorden(nil, []).
postorden(arbol(X, Izq, Der), L):-
    postorde(Izq, L1),
    portorden(Der, L2),
    append(L1,L2,L3),
    append(L3, [X], L).