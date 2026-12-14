
% returns true if an element is a member of a list
member(X, [X|_]). % base case
member(X, [_|Y]) :- member(X, Y).

% Concatenate two lists
append([], X, X). % base case
append([H|T], Y, [H|Z]) :- append(T, Y, Z).