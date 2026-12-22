filename = 'rotation 1.xlsx';
filename2= 'mask 1.tif';
filename3= 'rotation map 1.xlsx';
filename4= 'rotation map_hist 1.xlsx';
filename5= 'rotation 1.fig';
filename6= 'rotation 1.tif';

B = xlsread(filename);
D = imread(filename2);
[XX,YY] = size(B);

Backup = B;  % set the rotation reference as the average of the rotation histogram

for x=1:1:XX
    for y=1:1:YY
        if D(x,y)==0
            B(x,y)=-40;
        end 
        if B(x,y)~=-40 && B(x,y)<2
        %fprintf('(%d,%d)=%f\n',x,y,average);
        end
    end
end

E=B(:);
F=[0;0];   % F is used to store histogram of shear strain after removing background
MAX=XX*YY;
count=0;

idE = 1:length(E);
E_fill = E;
E_fill(isnan(E)) = interp1(idE(~isnan(E)), E(~isnan(E)), idE(isnan(E)));

for x=1:1:MAX
    if E_fill(x)~= -40
        count=count+1;
        F(count,1)=E_fill(x);
    end

end

B=B-average;
Backup=B;

for x=1:1:XX
    for y=1:1:YY
        if D(x,y)==0
            B(x,y)=-40;
            Backup(x,y)=-40;
        end
       
        if B(x,y)<-1.9 && B(x,y)~=-40 
            B(x,y)=-1.9;
        end
    end
end

figure
P=imagesc(B);
caxis([-2 2]);
load('colorbar_rot_2.mat','mycmap');c = colorbar;ax = gca; colormap(ax,mycmap);colorbar;
axis equal
G=Backup(:);
H=[0;0];
MAX=XX*YY;
count=0;

for x=1:1:MAX
    if G(x)~=-40
        count=count+1;
        H(count,1)=G(x);
    end

end

savefig (filename5); saveas(gcf, filename6);
xlswrite (filename3, Backup);xlswrite (filename4, H); 
