%%BASE DE CONOCIMIENTO
%PROFESORES
%profesor(Nombre, Materia)
profesor("Aurora Carmina Cabrera Aguilar", "Programacion Logica").
profesor("Aurora Carmina Cabrera Aguilar", "Ingenieria Software").
profesor("Maria Eugenia Puga Nathal",      "Vision Artificial").
profesor("Maria Eugenia Puga Nathal",      "Aprendizaje Automatico").
profesor("Francisco Salvador Vargas",      "Administracion Redes").
profesor("Felipe Alfonso Ordognez Garcia", "Taller Investigacion II").
profesor("Ruth Clementina Barragan Lopez", "Disegno Web").
profesor("Karla Liliana Puga Nathal",      "Algebra Lineal").

%GRUPOS
%grupo(Materia, Aula)
grupo("Programacion Logica",     "V4").
grupo("Ingenieria Software",     "E7").
grupo("Vision Artificial",       "V1").
grupo("Aprendizaje Automatico",  "V1").
grupo("Administracion Redes",    "V6").
grupo("Taller Investigacion II", "E7").
grupo("Disegno Web",             "V6").
grupo("Algebra Lineal",          "M6").

%CALIFICACIONES
% calificacion(Nombre, Materia, Calificacion).
calificacion("Esteban Barragan", "Programacion Logica", 95).
calificacion("Carlos Urzua",     "Programacion Logica", 99).
calificacion("Fatima Pizano",    "Programacion Logica", 90).
calificacion("Juan Hernandez",   "Programacion Logica", 95).
calificacion("Isaac Lopez",      "Programacion Logica", 100).

calificacion("Esteban Barragan", "Vision Artificial", 90).
calificacion("Carlos Urzua",     "Vision Artificial", 99).
calificacion("Fatima Pizano",    "Vision Artificial", 95).
calificacion("Juan Hernandez",   "Vision Artificial", 96).
calificacion("Isaac Lopez",      "Vision Artificial", 95).

calificacion("Esteban Barragan", "Aprendizaje Automatico", 100).
calificacion("Carlos Urzua",     "Aprendizaje Automatico", 98).
calificacion("Fatima Pizano",    "Aprendizaje Automatico", 90).
calificacion("Juan Hernandez",   "Aprendizaje Automatico", 95).
calificacion("Isaac Lopez",      "Aprendizaje Automatico", 95).

calificacion("Esteban Barragan", "Administracion Redes", 95).
calificacion("Carlos Urzua",     "Administracion Redes", 94).
calificacion("Fatima Pizano",    "Administracion Redes", 95).
calificacion("Juan Hernandez",   "Administracion Redes", 97).
calificacion("Isaac Lopez",      "Administracion Redes", 100).

calificacion("Esteban Barragan", "Taller Investigacion II", 85).
calificacion("Carlos Urzua",     "Taller Investigacion II", 99).
calificacion("Fatima Pizano",    "Taller Investigacion II", 90).
calificacion("Juan Hernandez",   "Taller Investigacion II", 100).
calificacion("Isaac Lopez",      "Taller Investigacion II", 100).

calificacion("Esteban Barragan", "Disegno Web", 100).
calificacion("Carlos Urzua",     "Disegno Web", 100).
calificacion("Fatima Pizano",    "Disegno Web", 100).
calificacion("Juan Hernandez",   "Disegno Web", 100).
calificacion("Isaac Lopez",      "Disegno Web", 100).

calificacion("Esteban Barragan", "Algebra Lineal", 85).
calificacion("Carlos Urzua",     "Algebra Lineal", 100).
calificacion("Fatima Pizano",    "Algebra Lineal", 94).
calificacion("Juan Hernandez",   "Algebra Lineal", 98).
calificacion("Isaac Lopez",      "Algebra Lineal", 90).

calificacion("Esteban Barragan", "Ingenieria Software", 95).
calificacion("Carlos Urzua",     "Ingenieria Software", 96).
calificacion("Fatima Pizano",    "Ingenieria Software", 99).
calificacion("Juan Hernandez",   "Ingenieria Software", 100).
calificacion("Isaac Lopez",      "Ingenieria Software", 100).

%PRUEBA PARA COMPROBAR REPROBADOS
calificacion("Carlos Urzua",     "Paciencia I", -30).
calificacion("Fatima Pizano",    "Altura", 3).
calificacion("Toda la Generacion 2025-2030", "Programacion Logica", 0).


semestre(8, "Programacion Logica").
semestre(8, "Vision Artificial").
semestre(8, "Aprendizaje Automatico").
semestre(8, "Administracion Redes").
semestre(8, "Taller Investigacion II").
semestre(8, "Disegno Web").
semestre(7, "Ingenieria Software").
semestre(2, "Algebra Lineal").




%Realice una consulta de las materias que cursas este semestre.
materias_cursando(Nombre, Semestre):-
    semestre(Semestre, Materia),
    calificacion(Nombre, Materia, X),
    writeln(Materia),
    fail.

%Realice una consulta para conocer los alumnos que cursan 
%programación lógica.
alumnos_pl :-
    calificacion(Nombre, "Programacion Logica", X),
    writeln(Nombre),
    fail.

alumnos(Materia):-
    calificacion(Nombre, Materia, X),
    writeln(Nombre),
    fail.

%Crea una regla para imprimir la calificación específicas de un alumno, 
%es decir se busca con el nombre y la materia.
imprimir_calificacion(Nombre, Materia) :-
    calificacion(Nombre, Materia, Cal),
    format('Alumno: ~w ~nMateria: ~w ~nCalificación: ~w.~n', [Nombre, Materia, Cal]).

imprimir(Nombre, Materia, _) :-
    calificacion(Nombre, Materia, Cal),
    format('Alumno: ~w ~nMateria: ~w ~nCalificación: ~w.~n', [Nombre, Materia, Cal]).

imprimir(Nombre, Materia, Cal) :-
    format('Alumno: ~w ~nMateria: ~w ~nCalificación: ~w.~n', [Nombre, Materia, Cal]).

%Realice una consulta de todos los registros de los alumnos.
consulta_general_calificaciones:-
    calificacion(Nombre, Materia, Cal),
    format('Alumno: ~w ~nMateria: ~w ~nCalificación: ~w.~n~n', [Nombre, Materia, Cal]),
    fail.

%Realice una consulta para conocer los alumnos que han reprobado. 
es_reprobado(Nombre, Materia) :-
    calificacion(Nombre, Materia, Cal),
    Cal < 70,
    writeln("El alumno ha reprobado la materia").

total_reprobados:-
    calificacion(Nombre, Materia, Cal),
    Cal < 70,
    format('Alumno: ~w ~nMateria: ~w ~nCalificación: ~w.~n~n', [Nombre, Materia, Cal]),
    fail.

reprobados(Materia):-
    calificacion(Nombre, Materia, Cal),
    Cal < 70,
    writeln(Nombre),
    fail.

%Realice una consulta para conocer los alumnos 
%reprobados de Programación Lógica.
reprobados_pl:-
    calificacion(Nombre, "Programacion Logica", Cal),
    Cal < 70,
    writeln(Nombre),
    fail.

%Realice una consulta para conocer el promedio 
%del semestre de un alumno.
promedio_alumno(Nombre, Semestre, Promedio) :-
    findall(Cal, (calificacion(Nombre, Materia, Cal), semestre(Semestre, Materia)), Calificaciones),
    sum_list(Calificaciones, Suma),
    length(Calificaciones, Total),
    Total > 0,
    Promedio is Suma / Total.

imprimir_promedio_alumno(Nombre, Semestre) :-
    findall(Cal, (calificacion(Nombre, Materia, Cal), semestre(Semestre, Materia)), Calificaciones),
    sum_list(Calificaciones, Suma),
    length(Calificaciones, Total),
    Total > 0,
    Promedio is Suma / Total,
    format('Alumno: ~w~nSemestre: ~w~nPromedio: ~2f~n~n', [Nombre, Semestre, Promedio]).


% Consultas sobre profesores y aulas 
% Construya las reglas para realizar las siguientes consultas: 
% a)	Materia que imparte un profesor 
% ?- profesor("Kena Puga", Materia). 
% Resultado: Materia = "Inteligencia Artificial". 
materias_profesor(Nombre):-
    setof(Materia, profesor(Nombre, Materia), ListaMaterias),
    maplist(writeln, ListaMaterias).
materias_profesor(_).

% b)	Aula donde se imparte una materia 
% ?- grupo("Programación Lógica", Aula). 
% Resultado: Aula = sala3. 
aula(Materia):-
    grupo(Materia, Aula),
    writeln(Aula),
    fail.
aula(_).

% c)	En qué aula da clase un profesor  
% ?- aula("Miss Sandra"). 
% Resultado: El profesor Miss Sandra imparte Inglés 8 en el aula e5. 
aula_profesor(Nombre):-
    profesor(Nombre, Materia),
    grupo(Materia, Aula),
    format('El profesor ~w imparte ~w en el aula ~w.~n', [Nombre, Materia, Aula]),
    fail.
aula_profesor(_).

% d)	Saber en qué aula toma clase un alumno 
% ?- alumno("Juan Perez", Materia, _), grupo(Materia, Aula). 
% Resultado: 
% Materia = "Programación Lógica", Aula = sala3 ; Materia = "Inteligencia Artificial", Aula = sala2 ; Materia = "Inglés 8", Aula = e5. 
aula_alumno(Alumno):-
    calificacion(Alumno, Materia, Cal),
    grupo(Materia, Aula),
    format('Materia: ~w ~n Aula: ~w ~n~n', [Materia, Aula]),
    fail.

alumno(Nombre, Materia, _):-
    calificacion(Alumno, Materia, Cal),
    grupo(Materia, Aula),
    format('Materia: ~w ~n Aula: ~w ~n~n', [Materia, Aula]).
alumno(_, _, _).

% e)	Saber quién imparte clase a un alumno 
% ?- alumno("Maria Lopez", Materia, _), profesor(Profesor, Materia). 
% Resultado: 
% Materia = "Programación Lógica", Profesor = "Carmina Cabrera" ; Materia = "Inteligencia Artificial", Profesor = "Kena Puga" ; Materia = "Inglés 8", Profesor = "Miss Sandra". 
materias_profesor_alumno(Alumno):-
    calificacion(Alumno, Materia, Cal),
    profesor(Profesor, Materia),
    format('Materia: ~w ~n Profesor: ~w ~n~n', [Materia, Profesor]),
    fail.
materias_profesor_alumno(_).

materias_profesor_alumno_s(Alumno, Semestre):-
    calificacion(Alumno, Materia, Cal),
    semestre(Semestre, Materia),
    profesor(Profesor, Materia),
    format('Materia: ~w ~n Profesor: ~w ~n~n', [Materia, Profesor]),
    fail.
materias_profesor_alumno(_).

% f)	Obtener alumno, profesor y aula al mismo tiempo 
% ?- alumno(Nombre, Materia, _),    profesor(Profesor, Materia),    grupo(Materia, Aula). 
% Resultado: 
% Nombre = "Juan Perez", Materia = "Programación Lógica", Profesor = "Carmina Cabrera", Aula = sala3 ; 
% Nombre = "Juan Perez", Materia = "Inteligencia Artificial", Profesor = "Kena Puga", Aula = sala2 ; 
% Nombre = "Juan Perez", Materia = "Inglés 8", Profesor = "Miss Sandra", Aula = e5 ; 
% Nombre = "Maria Lopez", Materia = "Programación Lógica", Profesor = "Carmina Cabrera", Aula = sala3 ; 
% ... 

alumno_profesor_materia:-
    calificacion(Alumno, Materia, Cal),
    profesor(Profesor, Materia),
    grupo(Materia, Aula),
    format('Nombre =  ~w, Materia =  ~w, Profesor = ~w, Aula = ~w;~n', [Alumno, Materia, Profesor, Aula]),
    fail.
