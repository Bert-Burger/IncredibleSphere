function [v,f] = tetrahedron()
% teds Jan 2026

% make a unit regular tetradedron
 t=sqrt(1/2);
% create vertices
v = [ 1,  0, -t
     -1,  0, -t
      0,  1,  t
      0, -1,  t];
v = v./sqrt(sum(v.^2,2)); % norm TODO: fix so this step is not needed

% create faces
f = uint32([ 1, 2, 3; % f1
      1, 2, 4; % f2
      1, 3, 4; % f3
      2, 3, 4]);% f4

end