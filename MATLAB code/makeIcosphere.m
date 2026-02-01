function [vv,ff] = makeIcosphere(varargin)
%ICOSPHERE Generate icosphere.
% Create a unit geodesic sphere created by subdividing a regular
% icosahedron with normalised vertices.
%
%   [V,F] = ICOSPHERE(N) generates to matrices containing vertex and face
%   data so that patch('Faces',F,'Vertices',V) produces a unit icosphere
%   with N subdivisions.
%
%   FV = ICOSPHERE(N) generates an FV structure for using with patch.
%
%   ICOSPHERE(N) and just ICOSPHERE display the icosphere as a patch on the
%   current axes and does not return anything.
%
%   ICOSPHERE uses N = 3.
%
%   ICOSPHERE(AX,...) plots into AX instead of GCA.
%
%   See also SPHERE.
%
%
%   Based on MATLAB code by Wil O.C. Ward 19/03/2015, University of Nottingham, UK
%   that is 
%   Based on C# code by Andres Kahler
%   http://blog.andreaskahler.com/2009/06/creating-icosphere-mesh-in-code.html
%
%   Code was vectorized and rewritten to make much faster JAN-2026 by Teds 

% Parse possible axes input
if nargin > 2
    error('Too many input variables, must be 0, 1 or 2.');
end
[cax,args,nargs] = axescheck(varargin{:});

n = 3; % default number of sub-divisions
if nargs > 0, n = args{1}; end % override based on input

% generate regular unit icosahedron (20 faced polyhedron)
[v,f] = icosahedron(); % size(v) = [12,3]; size(f) = [20,3];
%[v,f] = tetrahedron(); % size(v) = [4,3]; size(f) = [4,3];

% recursively subdivide triangle faces
for gen = 1:n

    % find the coners of each face
    C1=v(f(:,1),:);
    C2=v(f(:,2),:);
    C3=v(f(:,3),:);

    % find the midpoint between each of these corners
    A = (C1+C2)/2;
    A = A./sqrt(sum(A.^2,2)); % norm
    B = (C2+C3)/2;
    B = B./sqrt(sum(B.^2,2)); % norm
    C = (C1+C3)/2;
    C = C./sqrt(sum(C.^2,2)); % norm

    % add all these points to the list of verticies, and make index to them
    numVert = size(v,1);
    numFace = size(f,1);

    aIndex = uint32(numVert + (1:numFace)');
    bIndex = aIndex(end) + uint32((1:numFace)');
    cIndex = bIndex(end) + uint32((1:numFace)');
    v=[v;A;B;C];  %#ok<AGROW> % this only grows once per split

    % each face become 4 faces
    f1 = [f(:,1), aIndex, cIndex ];
    f2 = [f(:,2), bIndex, aIndex ];
    f3 = [f(:,3), cIndex, bIndex ];
    f4 = [aIndex, bIndex, cIndex ];

    % repalce f with the sub faces
    f =  [f1;f2;f3;f4];

end

%% remove duplicate vertices
% this could have been done with clever programming so that this was not
% needed... 

%[v,b,ix] = unique(v,'rows'); clear b % b dummy / compatibility
[v,~,ix] = unique(v,'rows');

% reassign faces to trimmed vertex list and remove any duplicate faces
ix =uint32(ix);
f = unique(ix(f),'rows');


%%
switch(nargout)
    case 0 % no output
        cax = newplot(cax); % draw to given axis (or gca)
        showSphere(cax,f,v);
        axis equal
    case 1 % return fv structure for patch
        vv = struct('Vertices',v,'Faces',f,...
                    'VertexNormals',v,'FaceVertexCData',v(:,3));
    case 2 % return vertices and faces
        vv = v; ff = f;
    otherwise
        error('Too many output variables, must be 0, 1 or 2.');
end

end





function showSphere(cax,f,v)
%SHOWSPHERE displays icosphere given faces and vertices.
%   Displays a patch surface on the axes, cax, and sets the view.
%   
%   Properties:
%       - vertex normals == vertex vectors
%       - no backface lighting
%       - colour data matches z value of vertex
%       - material properties match default SURF
%
%   Wil O.C. Ward 19/03/2015
%   University of Nottingham, UK

% set some axes properties if not held
if ~ishold(cax)
    az = -37.5; el = 30;
    view(az,el)
    grid
end
% create patch object on cax
patch('Faces',f,'Vertices',v,...
    'VertexNormals',v,...
    'LineWidth',0.5,'FaceLighting','phong',...
    'BackFaceLighting','unlit',...
    'AmbientStrength',0.3,'DiffuseStrength',0.6,...
    'SpecularExponent',10,'SpecularStrength',0.9,...
    'FaceColor','flat','CData',v(:,3),...
    'Parent',cax,'Tag','Icosphere');
end