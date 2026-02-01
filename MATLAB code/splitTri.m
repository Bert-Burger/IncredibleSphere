function [v, f] = splitTri (v,f, numIn, deltaL)

% this function is used to play around with spitting up triangles
% it can do the "classic" (4) or the new way (9 with delta)

if nargin < 4
    deltaL =0;
end

sphereSurf = @(x) x./sqrt(sum(x.^2,2)); % norm to bring to unit circle surface

switch numIn
    case 4
        %           C1
        %           /\ 
        %          /f1\
        %        A/____\C
        %        /\    /\
        %       /f2\f4/f3\
        %      /____\/____\E
        %    C2     B      C3

        % find the coners of each face
        C1=v(f(:,1),:);
        C2=v(f(:,2),:);
        C3=v(f(:,3),:);

        betweenCorn = @(Pt1, Pt2) (Pt1+Pt2)/2; % find the midpoint Pt1 to Pt2
        betweenCornOnSphere = @(Pt1, Pt2) sphereSurf(betweenCorn(Pt1, Pt2));

        % find the midpoint between each of these corners
        A = betweenCornOnSphere(C1,C2);
        B = betweenCornOnSphere(C2,C3);
        C = betweenCornOnSphere(C1,C3);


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
        %           C1
        %           /\ 
        %          /f1\
        %        A/____\B
        %        /\    /\
        %       /f2\f3/f4\
        %     D/____\/C___\E
        %     /\    /\    /\
        %    /f5\f6/f7\f8/f9\
        %   /____\/____\/____\
        %  C2     F     G     C3

        % find the coners of each face
        C1=v(f(:,1),:);
        C2=v(f(:,2),:);
        C3=v(f(:,3),:);

        
        betweenCorn = @(Pt1, Pt2, deltaDist) Pt1+ (Pt2-Pt1)*(1/3+deltaDist); % find the edge point about 1/3 the way from Pt1 to Pt2
        betweenCornOnSphere = @(Pt1, Pt2, deltaDist) sphereSurf(betweenCorn(Pt1, Pt2, deltaDist));

        % find the midpoint between each of these corners
        A = betweenCornOnSphere(C1, C2, deltaL); % A is about 1/3 of the way from C1 to C2
        B = betweenCornOnSphere(C1, C3, deltaL); % do the same for the other 5 side points
        D = betweenCornOnSphere(C2, C1, deltaL);
        E = betweenCornOnSphere(C3, C1, deltaL);
        F = betweenCornOnSphere(C2, C3, deltaL);
        G = betweenCornOnSphere(C3, C2, deltaL);

        C = sphereSurf((C1 + C2+C3)/3); % center

        % add all these points to the list of verticies, and make index to them
        numVert = size(v,1);
        numFace = size(f,1);

        aIndex = uint32(numVert + (1:numFace)');
        bIndex = aIndex(end) + uint32((1:numFace)');
        cIndex = bIndex(end) + uint32((1:numFace)');
        dIndex = cIndex(end) + uint32((1:numFace)');
        eIndex = dIndex(end) + uint32((1:numFace)');
        fIndex = eIndex(end) + uint32((1:numFace)');
        gIndex = fIndex(end) + uint32((1:numFace)');
        v=[v;A;B;C;D;E;F;G];

        % each face is split into 9 faces
        f1 = [f(:,1), aIndex, bIndex ];
        f2 = [aIndex, dIndex, cIndex ];
        f3 = [aIndex, cIndex, bIndex ];
        f4 = [bIndex, cIndex, eIndex ];
        f5 = [dIndex, f(:,2), fIndex ];
        f6 = [dIndex, fIndex, cIndex ];
        f7 = [cIndex, fIndex, gIndex ];
        f8 = [cIndex, gIndex, eIndex ];
        f9 = [eIndex, gIndex, f(:,3) ];

        % repalce f with the sub faces
        f =  [f1;f2;f3;f4;f5;f6;f7;f8;f9];

    otherwise
        error("number of new faces must be 4 or 9")
end