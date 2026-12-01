% Possible horizontal movement
movement(X,Y,XX,Y) :- number(X,Y,N), area(XX,Y,A), X != XX.

% Possible vertical movement
movement(X,Y,X,YY) :- number(X,Y,N), area(X,YY,A), Y != YY.

% Chooses what number goes where
1 { target(X,Y,XX,YY) : movement(X,Y,XX,YY) } 1 :- number(X,Y,N).

#show target/4.