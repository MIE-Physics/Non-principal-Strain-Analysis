clear all
filename = 'R 1.xlsx';
filename2= 'mask.tif';
filename3= 'phase map.xlsx';
filename4= 'R map(noBG).xlsx';

lowlimit = 0.68;
highlimit = 0.72;
count = 0; %

B = xlsread(filename);
D = imread(filename2);
%D = transpose (D);
%B = transpose (B);
[XX,YY] = size(B);

for x=1:1:XX
    for y=1:1:YY
        if B(x,y)< lowlimit
            B(x,y)=2; % t(100) phase
        elseif B(x,y)> highlimit
                B(x,y)=1; % t(111) phase
        else B(x,y)=0; % c(110) phase
            
        end
    end
end

for x=1:1:XX
    for y=1:1:YY
        if D(x,y)==0
            B(x,y)=-1;
        end
    end
end

xlswrite (filename3, B);

figure
P=imagesc(B);
caxis([-1 2]);
load('cmapNAMEboundary110.mat','mycmap');ax = gca; colormap(ax,mycmap);
% cmapNAMEboundary110
% cmapNAMEboundaryPristine
axis equal

G=B(:);
H=[0;0];
MAX=XX*YY;
count=0;

for x=1:1:MAX
    if G(x)~=-1
        count=count+1;
        H(count,1)=G(x);
    end

end

xlswrite(filename4, H);
savefig('phaseWithBoundary.fig');
saveas(gcf, 'phaseWithBoundary.tif'); 