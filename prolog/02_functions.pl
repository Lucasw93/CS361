% define f(x) = if x=0 then 1 else 5
f(0, 1).
f(X, 5) :- X > 0.

% define g(x) = 2*x
g(X, Y) :- Y is 2 * X.