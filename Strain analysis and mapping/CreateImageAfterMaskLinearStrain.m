num = 3; %1,2,3
strainName = 'c strain ';% or 'a strain'
fixedFileName = [strainName,num2str(num),'.xlsx']; 
filename2= ['mask ',num2str(num),'.tif']; 
filename3= [strainName,'hist ',num2str(num),'.xlsx']; 
filename4= [strainName,num2str(num),'.fig']; 
filename5= [strainName,num2str(num),'.tif']; 

data = xlsread(fixedFileName);  
D = imread(filename2);
[XX,YY] = size(data);

G=data(:);
H=[0;0];   % F is used to store histogram of shear strain after removing background
MAX=XX*YY;
count=0;               

for x=1:1:MAX
    if G(x)~= -40
        count=count+1;
        H(count,1)=G(x);
    end
end                

backup = data; 
for x=1:1:XX
    for y=1:1:YY      
        if data(x,y)<-2.9 && data(x,y)~=-40 
            data(x,y)=-2.9;
        end
    end
end

figure
P=imagesc(data);
caxis([-3 16]);
load('cmapNAME_normal.mat','mycmap');ax = gca; colormap(ax,mycmap);colorbar;%cmapNAMEboundary110
axis equal;

xlswrite (filename3, H);
savefig (filename4); saveas(gcf, filename5);