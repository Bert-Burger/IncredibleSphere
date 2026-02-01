function [A] = findSpherTriArea (P1, P2, P3)

% 1. Define Sphere Radius and 3 Points (Cartesian Coordinates)
r = 1; % Radius of the sphere

% P1 = [r, 0, 0];
% P2 = [0, r, 0];
% P3 = [0, 0, r];

% 2. Normalize points to ensure they are on the surface
P1 = P1 / norm(P1) * r;
P2 = P2 / norm(P2) * r;
P3 = P3 / norm(P3) * r;

% 3. Calculate side lengths (angles at center) using dot product
% Law of cosines for spherical trigonometry: cos(c) = cos(a)cos(b) + sin(a)sin(b)cos(C)
% But simpler: angles subtended at center
a = acos(dot(P2, P3) / (r^2));
b = acos(dot(P1, P3) / (r^2));
c = acos(dot(P1, P2) / (r^2));

% 4. Calculate interior angles using Spherical Law of Cosines
% cos(alpha) = (cos(a) - cos(b)cos(c)) / (sin(b)sin(c))
alpha = acos((cos(a) - cos(b)*cos(c)) / (sin(b)*sin(c)));
beta = acos((cos(b) - cos(a)*cos(c)) / (sin(a)*sin(c)));
gamma = acos((cos(c) - cos(a)*cos(b)) / (sin(a)*sin(b)));

% 5. Calculate Area (Spherical Excess * r^2)
A = (alpha + beta + gamma - pi) * r^2;

%fprintf('Area of spherical triangle: %.4f\n', A);