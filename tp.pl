% Faits
couleur(pomme, rouge).
couleur(ballon, bleu).
couleur(citron, jaune).
couleur(carotte, orange).
couleur(banane, jaune).

mange(romain, pomme).
mange(lea, citron).
mange(sarah, pomme).
mange(bob, carotte).
mange(claire, banane).

% Règles
% X aime Y si X mange Y
aime(X, Y) :- mange(X, Y).

% Faits
type(pomme, fruit).
type(citron, fruit).
type(banane, fruit).
type(carotte, legume).
type(ballon, objet).

% Règles
aime_fruit(Personne) :- mange(Personne, Objet), type(Objet, fruit).
meme_couleur(X, Y) :- couleur(X, Couleur), couleur(Y, Couleur), X \= Y.
aiment_la_memechose(A, B) :- mange(A, Objet), mange(B, Objet), A \= B.

% H = tête de liste, T = reste de la liste
%[H|T] = [1,2,3].
% Donne : H = 1, T = [2,3]

longueur([], 0).
longueur([_|T], N) :-
    longueur(T, N1),
    N is N1 + 1.

% longueur ([], 0). indique que la longueur d'une liste vide est 0.
% longueur ([_|T], N) indique que la longueur d'une liste avec au moins un élément est N, où N est la longueur de la queue T plus 1
% Le symbole  utilisée lorsque la valeur n'a pas d'importance.

somme([], 0).
somme([H|T], Résultat) :-
    somme(T, Résultat_T),
    Résultat is H + Résultat_T.

%Faits
homme(pierre).
homme(luc).
homme(andre).

femme(marie).
femme(sara).

parent(pierre, luc).
parent(marie, luc).
parent(andre, pierre).
parent(sara, marie).

% Règles
pere(P, E) :- parent(P, E), homme(P).
mere(M, E) :- parent(M, E), femme(M).

grand_parent(GP, E) :- parent(GP, Personne), parent(Personne, E).

% Ancêtre direct
ancetre(A, E) :- parent(A, E).
% Ancêtre récursif 
ancetre(A, E) :- parent(A, X), ancetre(X, E).

frere_ou_soeur(A, B) :- parent(P, A), parent(P, B), A \= B.


% X est le premier élément de la liste
membre(X, [X|_]).
% X se trouve ailleurs dans le reste de la liste
membre(X, [_|T]) :- membre(X, T).

% Cas où il n'y a qu'un seul élement dans la liste  
max_liste([X], X).
% Cas où il y a plusieurs élements dans la liste (recusrif)
max_liste([H|T], Max) :-
    max_liste(T, MaxT), % Calcul max du reste
    (H > MaxT -> Max = H ; Max = MaxT). % Condition -> Then ; Else // Si H > MaxT alors Max sera H sinon Max sera MaxT 