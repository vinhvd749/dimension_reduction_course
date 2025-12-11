load('football.mat')
a = full(Problem.A);
writematrix(a, 'football.csv');
writematrix(Problem.aux.nodename, 'nodename.csv');
writematrix(Problem.aux.nodevalue, 'nodevalue.csv');