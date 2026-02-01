function [v, f] = splitTri (v,f, numIn, deltaL)

% this function is used to play around with spitting up triangles
% it can do the "clasic" (4) or the new way (9 with delta)

if nargin < 4
    deltaL =0
end


switch numIn
    case 4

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
        v=[v;A;B;C];

        % each face become 4 faces
        f1 = [f(:,1), aIndex, cIndex ];
        f2 = [f(:,2), bIndex, aIndex ];
        f3 = [f(:,3), cIndex, bIndex ];
        f4 = [aIndex, bIndex, cIndex ];

        % repalce f with the sub faces
        f =  [f1;f2;f3;f4];

    case 9


    otherwise
        error("number of new faces must be 4 or 9")
end