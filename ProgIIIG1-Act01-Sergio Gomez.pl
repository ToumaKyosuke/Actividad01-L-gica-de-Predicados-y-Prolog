% -------- Arbol Genealogico de los Simpsons -------------

%------------- Hechos -----------------------

% Padres
es_padre(homero, bart).
es_padre(homero, lisa).
es_padre(homero, maggie).

es_padre(abraham, homero).
es_padre(abraham, helbert).

es_padre(clancy, patty).
es_padre(clancy, selma).
es_padre(clancy, marge).

% Madres
es_madre(marge, bart).
es_madre(marge, lisa).
es_madre(marge, maggie).

es_madre(mona, homero).
es_madre(mona, helbert).

es_madre(jacqueline, patty).
es_madre(jacqueline, selma).
es_madre(jacqueline, marge).

es_madre(selma, ling).

% ------------- Reglas -------------------------

% X es hijo de Y si Y es padre de X o madre de X.
es_hijo(X, Y):- 
    es_padre(Y, X); 
    es_madre(Y, X).

/*
   X es abuelo de Y si existe un Z tal que:
   1. Z es hijo de X
   2. Z es padre o madre de Y
*/
es_abuelo(X, Y):- 
    es_hijo(Z, X), 
    (es_padre(Z, Y); es_madre(Z, Y)).

/*
   X es hermano de Y si:
   1. Comparte un mismo progenitor Z
   2. X es diferente de Y
*/
es_hermano(X, Y):- 
    es_hijo(X, Z), 
    es_hijo(Y, Z), 
    X \= Y.
    				
/*
   X es tío de Y si:
   1. X es hermano de Z
   2. Y es hijo de Z
*/
es_tio(X, Y):- 
    son_hermanos(X, Z), 
    es_hijo(Y, Z).

/*
   X es primo de Y si:
   1. El padre/madre de X es A
   2. El padre/madre de Y es B
   3. A y B son hermanos
*/
es_primo(X, Y):- 
    es_hijo(X, A), 
    es_hijo(Y, B), 
    son_hermanos(A, B).

% X es nieto de Y si Y es abuelo de X.
es_nieto(X, Y):- 
    es_abuelo(Y, X).

% ------------ Consultas -----------------------------------

% ?- es_abuelo(clancy, bart).
% true

% ?- es_primo(herbert, homero).
% false

% ?- es_tio(patty, lisa).
% true

% ?- es_abuelo(clancy, homero).
% false 

% ?- es_hermano(lisa, maggie).
% true

%es_nieto(bart, jacqueline).
% true

% --------- Probar que West es un criminal ----------

% ------------ Hechos ------------------------- 

% West es estadounidense.
estadounidense(west).

% Corea del Sur es una nación.
nacion(corea_del_sur).

% Corea del Sur es enemigo de EE.UU.
enemigo(corea_del_sur, eeuu).

% Un misil es un arma.
arma(misil).

% Corea del Sur tiene misiles.
tiene(corea_del_sur, misil).

% Todos los misiles de Corea del Sur le fueron vendidos por West.
vende(west, misil, corea_del_sur).

% -------------- Reglas  ------------------------

% Una nación es hostil si es enemiga de EE.UU.
hostil(Nacion) :- 
    enemigo(Nacion, eeuu).

% La Ley: Es un crimen si un estadounidense vende armas a una nación hostil.
criminal(Persona) :-
    estadounidense(Persona),
    arma(Arma),
    hostil(Nacion),
    vende(Persona, Arma, Nacion).

% ----------------- Consulta ------------------------

% ?- criminal(west).
% true
