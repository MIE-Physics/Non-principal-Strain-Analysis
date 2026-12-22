
main_path = ''; 
subnames = {'1','2', '3',};
fixedFileName = 'mask ';
pixelArea = 4;  

particleDiameters = [];

for i = 1:length(subnames)
    imgPath = fullfile(main_path, [fixedFileName,subnames{i},'.tif']);
    if isfile(imgPath)
        img = imread(imgPath);
        BW = imbinarize(img);
        stats = regionprops(BW, 'Area');

        for j = 1:length(stats)          
            actualArea = stats(j).Area * pixelArea;   
            radius = sqrt(actualArea / pi);
            diameter = 2 * radius;
            particleDiameters = [particleDiameters, diameter]; 
        end
    else
        warning('File %s not found', imgPath);
    end
end

disp('Size：');
disp(particleDiameters);

outputFile = fullfile(main_path, 'NP_size.xlsx');
T = table(particleDiameters');
writetable(T, outputFile, 'WriteVariableNames', false);

fprintf('Saved: %s\n', outputFile);
