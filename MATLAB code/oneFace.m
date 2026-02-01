% oneFace

%Play around looking at just one face. 

% clean up
clearvars
close all
clc

%% get one face of the isoheadron
[vv,ff] = makeIcosphere(0);

f=ff(1,:)

    [v, f] = splitTri (vv,f, 4)

numFace = size(f,1);

faceSize = zeros(numFace, 1);

for jj = 1:numFace
    P1 = v(f(jj,1),:);
    P2 = v(f(jj,2),:);
    P3 = v(f(jj,3),:);
    faceSize(jj) = findSpherTriArea(P1, P2, P3)
end



