filename= 'exy 1.xlsx';
filename2= 'mask 1.tif';
filename3= 'exy map 1.xlsx';
filename4= 'exy map_hist 1.xlsx';
filename5= 'exy 1.fig';
filename6= 'exy 1.tif';


B = xlsread(filename);
D = imread(filename2);
[XX,YY] = size(B);

for x=1:1:XX
    for y=1:1:YY
        if D(x,y)==0
            B(x,y)=-40;
        end
    end
end

Backup = B;

for x=1:1:XX
    for y=1:1:YY
        if B(x,y)<-1.9 && B(x,y)~=-40 
            B(x,y)=-1.9;
        end
    end
end

for x=1:1:XX
    for y=1:1:YY
        if D(x,y)==0
            B(x,y)=-40;
        end
    end
end

figure
P=imagesc(B);
caxis([-2 2]);
load('cmapNAME_shear.mat','mycmap');ax = gca; colormap(ax,mycmap);colorbar;
axis equal

E=Backup(:);
F=[0;0];   % F is used to store histogram of shear strain after removing background
MAX=XX*YY;
count=0;
for x=1:1:MAX
        if E(x)~=-40
            count=count+1;
            F(count,1)=E(x);
        end

end
xlswrite (filename4, F);xlswrite (filename3, Backup);
savefig (filename5); saveas(gcf, filename6);