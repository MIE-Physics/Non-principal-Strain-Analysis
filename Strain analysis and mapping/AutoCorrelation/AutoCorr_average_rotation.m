%% Autocorrelation of domains.
% Referencing: https://www.nature.com/articles/s41563-019-0387-3, Fig. 4

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
convert = 2; % nm/px
main_path ='';
suffixes = {'1','2', '3'};
filename5= 'AutoCorr_rot.fig';
filename6= 'AutoCorr_rot.tif';
excel_name = 'rotation';
Mask_name = 'mask.tif';
output_folder = fullfile(main_path, 'AutoCorrelation');
% Load data
A = {};
M = {};

for k = 1:length(suffixes)

    filename = [excel_name, ' ', suffixes{k}, '.xlsx'];
    mask_name = ['mask ', suffixes{k}, '.tif'];
    excel_file = fullfile(main_path, filename);
    Mask_file = fullfile(main_path, mask_name);
    A{k} = xlsread(excel_file);
    M{k} = imread(Mask_file);
    if ~exist(excel_file, 'file')
        warning('file %s not ?drop %s', excel_name, suffixes{k});
        continue;
    end
end


% Can change bin size here.
bins_dist = [0:1:30];
bins_delta_angle = [0:0.02:10];
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


for i = 1:length(suffixes)
    i
    rec_temp = autocorr_ori(A{i},M{i},bins_dist,bins_delta_angle);
    if i==1
        rec = rec_temp;
    else
        rec = rec + rec_temp;
    end
end

rec_mean = sum(rec,2) / length(bins_delta_angle);
for i = 1:length(bins_dist)
    rec(i,:) = rec(i,:)./rec_mean(i);
end

rec_mod = rec;
rec_mod(rec_mod==0) = 1;

bins_dist = bins_dist*convert;

figure();
surf(bins_dist,bins_delta_angle,rec',rec','LineStyle','none');

load('cmapAutoCorr.mat','cmap');ax = gca; colormap(ax,cmap);%cmapCor2.mat
caxis([0,10]);
xlabel('Distance (nm)')
ylabel('Delta degree (deg)')
hcb = colorbar;
hcb.Title.String = 'normalized count';
axis tight
view(2)
xlim([2,40])
ylim([0,4])

savefig (fullfile(output_folder,filename5)); saveas(gcf, fullfile(output_folder,filename6));

function rec = autocorr_ori(A,M,bins_dist,bins_delta_angle)
    rec = zeros(length(bins_dist),length(bins_delta_angle));

    % Am = mean(A(M),'omitnan'); Am = mean(Am,'omitnan');
    for i = 1:size(A,1)
        for j = 1:size(A,2)
            if M(i,j)>0 && ~isnan(A(i,j))
                ag_temp = A(i,j);
                for ii = 1:size(A,1)
                    for jj = 1:size(A,2)
                        if M(ii,jj)>0 && ~isnan(A(ii,jj)) &&...
                                (ii~=i && jj~=j)
                            dist = sqrt(sum([ii-i,jj-j].^2));
                            delta_angle = abs(ag_temp - A(ii,jj));
                            ind_dist = sum(bins_dist<dist);
                            ind_angle = sum(bins_delta_angle<=delta_angle);
                            rec(ind_dist,ind_angle) = rec(ind_dist,ind_angle)+1;
                        end
                    end
                end
            end
        end
    end
end
