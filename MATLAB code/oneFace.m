% oneFace

%Play around looking at just one face. 

% clean up
clearvars
close all
clc

%% get one face of the isoheadron
[vv,ff] = makeIcosphere(0);

numDelta = 400;
DeltaRange = linspace(-0.3, 0.15, numDelta);

sizeRecord = zeros(3,numDelta);

for ii = 1:numDelta
    thisDelta = DeltaRange(ii);
f=ff(1,:);

    [v, f] = splitTri (vv,f, 9, thisDelta);

numFace = size(f,1);

faceSize = zeros(numFace, 1);

for jj = 1:numFace
    P1 = v(f(jj,1),:);
    P2 = v(f(jj,2),:);
    P3 = v(f(jj,3),:);
    faceSize(jj) = findSpherTriArea(P1, P2, P3);
end

sizeRecord(:,ii) = faceSize(1:3);

% patch('Faces',f,'Vertices',v,...
%     'VertexNormals',v,...
%     'LineWidth',0.5,'FaceLighting','phong',...
%     'BackFaceLighting','unlit',...
%     'AmbientStrength',0.3,'DiffuseStrength',0.6,...
%     'SpecularExponent',10,'SpecularStrength',0.9,...
%     'FaceColor','flat','CData',v(:,3),...
%     'Parent',gca,'Tag','Icosphere');
end

plot(DeltaRange, sizeRecord(1,:), 'DisplayName',"Corner")
hold on
plot(DeltaRange, sizeRecord(2,:), 'DisplayName',"Edge")
plot(DeltaRange, sizeRecord(3,:), 'DisplayName',"Interior")
legend
