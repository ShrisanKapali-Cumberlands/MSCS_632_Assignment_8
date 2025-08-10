% Parent relationships
parent(thomas, robert).
parent(thomas, lisa).
parent(karen, robert).
parent(karen, lisa).
parent(robert, michael).
parent(robert, sarah).
parent(robert, david).
parent(susan, michael).
parent(susan, sarah).
parent(susan, david).
parent(lisa, emily).
parent(lisa, james).
parent(mark, emily).
parent(mark, james).
parent(michael, anna).
parent(sarah, john).
parent(sarah, mary).
parent(david, peter).
parent(david, kate).
parent(emily, alex).
parent(james, sophia).

% Gender facts
male(thomas).
male(robert).
male(mark).
male(michael).
male(david).
male(james).
male(john).
male(peter).
male(alex).
female(karen).
female(lisa).
female(susan).
female(sarah).
female(emily).
female(anna).
female(mary).
female(kate).
female(sophia).

% ===================================================================
% RULES FOR FAMILY RELATIONSHIPS
% ===================================================================

% Father relationship
father(X, Y) :- 
    parent(X, Y), 
    male(X).

% Mother relationship
mother(X, Y) :- 
    parent(X, Y), 
    female(X).

% Child relationship (inverse of parent)
child(X, Y) :- 
    parent(Y, X).

% Son relationship
son(X, Y) :- 
    child(X, Y), 
    male(X).

% Daughter relationship
daughter(X, Y) :- 
    child(X, Y), 
    female(X).

% Grandparent relationship (using recursion)
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% Grandfather relationship
grandfather(X, Y) :- 
    grandparent(X, Y), 
    male(X).

% Grandmother relationship
grandmother(X, Y) :- 
    grandparent(X, Y), 
    female(X).

% Grandchild relationship
grandchild(X, Y) :- 
    grandparent(Y, X).

% Grandson relationship
grandson(X, Y) :- 
    grandchild(X, Y), 
    male(X).

% Granddaughter relationship
granddaughter(X, Y) :- 
    grandchild(X, Y), 
    female(X).

% Sibling relationship (same parents, different persons)
sibling(X, Y) :- 
    parent(Z, X), 
    parent(Z, Y), 
    X \= Y.

% Brother relationship
brother(X, Y) :- 
    sibling(X, Y), 
    male(X).

% Sister relationship
sister(X, Y) :- 
    sibling(X, Y), 
    female(X).

% Uncle relationship (father's or mother's brother)
uncle(X, Y) :- 
    parent(Z, Y), 
    brother(X, Z).

% Aunt relationship (father's or mother's sister)
aunt(X, Y) :- 
    parent(Z, Y), 
    sister(X, Z).

% Cousin relationship (children of siblings)
cousin(X, Y) :- 
    parent(P1, X), 
    parent(P2, Y), 
    sibling(P1, P2).

% ===================================================================
% RELATIONSHIPS USING RECURSION
% ===================================================================

% Ancestor relationship (recursive)
ancestor(X, Y) :- 
    parent(X, Y).
ancestor(X, Y) :- 
    parent(X, Z), 
    ancestor(Z, Y).

% Descendant relationship (inverse of ancestor)
descendant(X, Y) :- 
    ancestor(Y, X).

% ===================================================================
% Queries to find all relatives of a certain type
% ===================================================================

% Find all children of a person
children_of(Parent, Children) :- 
    findall(Child, child(Child, Parent), Children).

% Find all siblings of a person
siblings_of(Person, Siblings) :- 
    findall(Sibling, sibling(Sibling, Person), Siblings).

% Find all descendants of a person
descendants_of(Person, Descendants) :- 
    findall(Descendant, descendant(Descendant, Person), Descendants).

% Find all ancestors of a person
ancestors_of(Person, Ancestors) :- 
    findall(Ancestor, ancestor(Ancestor, Person), Ancestors).

% Find all cousins of a person
cousins_of(Person, Cousins) :- 
    findall(Cousin, cousin(Cousin, Person), Cousins).