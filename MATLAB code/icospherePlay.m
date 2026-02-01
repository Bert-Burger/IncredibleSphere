% icospherePlay

% clean up
clearvars
close all
clc


thisSplitNum = 0:9;


for ii = thisSplitNum
% make an isosphere
[vv,ff] = makeIcosphere(ii);
numFace = size(ff,1);

faceSize = zeros(numFace, 1);

for jj = 1:numFace
    P1 = vv(ff(jj,1),:);
    P2 = vv(ff(jj,2),:);
    P3 = vv(ff(jj,3),:);
    faceSize(jj) = findSpherTriArea(P1, P2, P3);
end

smallest = min(faceSize);
biggest = max(faceSize);

fprintf("For spilt %i, %5.2f%% diff in size. There are %i faces at this step ", ii,(biggest-smallest)/smallest*100, numFace)
%fprintf(" Total surface Area = %f\n", sum(faceSize)) % Used to make sure
%surface calc is correct... 
end

%fprintf("4pi = %f\n", 4*pi)