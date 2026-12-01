% Possible horizontal movement
movement(X,Y,XX,Y) :- number(X,Y,N), area(XX,Y,A), X != XX.

% Possible vertical movement
movement(X,Y,X,YY) :- number(X,Y,N), area(X,YY,A), Y != YY.

% Chooses what number goes where
1 { target(X,Y,XX,YY) : movement(X,Y,XX,YY) } 1 :- number(X,Y,N).

% Makes sure that no gray area is empty
:- area(X1,Y1,A), { target(X,Y,XX,YY) : area(XX,YY,A) } < 1.

% Path going left
path(X,Y,I,Y) :- target(X,Y,XX,Y), cell(I,Y), I <= X, I >= XX.

% Path going right
path(X,Y,I,Y) :- target(X,Y,XX,Y), cell(I,Y), I >= X, I <= XX.

% Path going up
path(X,Y,X,J) :- target(X,Y,X,YY), cell(X,J), J <= Y, J >= YY.

% Path going down
path(X,Y,X,J) :- target(X,Y,X,YY), cell(X,J), J >= Y, J <= YY.

% Make sure that paths aren't crossing or meeting
:- path(X,Y,I,J), path(X1,Y1,I,J), X != X1.
:- path(X,Y,I,J), path(X1,Y1,I,J), Y != Y1.

% Make sure that the numbers are added up to the goal
:- goal(A,G), #sum{ N,X,Y : target(X,Y,XX,YY), number(X,Y,N), area(XX,YY,A) } != G.

#show target/4.