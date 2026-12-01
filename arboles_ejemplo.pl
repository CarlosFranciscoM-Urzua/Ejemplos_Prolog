%CARLOS FRANCISCO MONTOYA URZUA

%arbol(Valor, Izquierdo, Derecho)
arbol(arbol(20,
    arbol(14,
        arbol(8,
            arbol(1, nil, nil),
            nil
        ),
        arbol(18,
            arbol(16, nil, nil),
            arbol(19, nil, nil)
        )
    ),
    arbol(44,
        arbol(22, nil, nil),
        arbol(50, nil, nil)
    )
)).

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
    profundidad(Izq, P1), 
    profundidad(Der,P2),
    P is max(P1, P2) + 1.

%Contar nodos en arbol vacio
nodos(nil, 0).
%Nodo con subarboles
nodos(arbol(_, Izq, Der), N):-
    nodos(Izq, Ni),
    nodos(Der, Nd),
    N is Ni + Nd + 1.

%RECORRIDO PREORDEN
preorden(nil, []).
preorden(arbol(X, Izq, Der), L):-
    preorden(Izq, L1),
    preorden(Der, L2),
    append([X|L1], L2, L).

%RECORRIDO INORDEN
inorden(nil, []).
inorden(arbol(X, Izq, Der), L):-
    inorden(Izq, L1),
    inorden(Der, L2),
    append(L1, [X  | L2], L).

postorden(nil, []).
postorden(arbol(X, Izq, Der), L):-
    postorden(Izq, L1),
    postorden(Der, L2),
    append(L1,L2,L3),
    append(L3, [X], L).

consultar_raiz(R):-
    arbol(T),
    raiz(T,R).

buscar_en_arbol(Valor,X):-
    arbol(T),
    buscar(Valor,T,X).

contar_hojas(N):-
    arbol(T),
    hojas(T,N).

consultar_profundidad(N):-
    arbol(T),
    profundidad(T, N).

contar_nodos(N):-
    arbol(T),
    nodos(T,N).

consultar_preorden(L):-
    arbol(T),
    preorden(T,L).

consultar_inorden(L):-
    arbol(T),
    inorden(T,L).

consultar_postorden(L):-
    arbol(T),
    postorden(T,L).