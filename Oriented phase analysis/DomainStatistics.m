main_path ='';
suffixes = {'1','2', '3'};
excel_name = 'phasemap';
output_folder = fullfile(main_path, 'RDF');

for k = 1:length(suffixes)

    filename = [excel_name, ' ', suffixes{k}, '.xlsx'];
    mask_name = ['mask ', suffixes{k}, '.tif'];
    excel_file = fullfile(main_path, filename);
    mask_file = fullfile(main_path, mask_name);

    if ~exist(excel_file, 'file')
        warning('file %s not ?drop %s', excel_name, subfolders{k});
        continue;
    end
    
    B = xlsread(excel_file);
    C=B;
    D=B;
    [XX,YY] = size(B);

     for x=1:1:XX
         for y=1:1:YY
             if B(x,y)~=2
                C(x,y)=0; % select oriented phase domain of [100]t orientation
             end
            if B(x,y)~=1
            	D(x,y)=0; % select oriented phase domain of [111]t orientation
            end
         end
     end

	L = bwlabel(C,4);
	M = bwlabel(D,4);

	LL=L(:);
    MM=M(:);
	LLmax=max(LL);
    MMmax=max(MM);
    [x1,y1]=hist(LL,2*LLmax);  % x1 returns the list of area (unit: pixel) of each [110]t domain; It contains the background and zeros
    [x2,y2]=hist(MM,2*MMmax);  % x2 returns the list of area (unit: pixel) of each [110]t domain; It contains the background and zeros

	DomainAreaA = x1*4; % x1*4 convert the unit from pixel^2 to nm^2 (1 pixel^2=4 nm^2)
	CountA = numel(DomainAreaA);
	DomainAreaA2 = DomainAreaA(2:CountA); % remove the background, which is usually the first element in the array
	DomainAreaA2 = nonzeros(DomainAreaA2); % remove the zeros generated in the frequency count

	DomainAreaB = x2*4; % x1*4 convert the unit from pixel^2 to nm^2 (1 pixel^2=4 nm^2)
	CountB = numel(DomainAreaB);
	DomainAreaB2 = DomainAreaB(2:CountB); % remove the background, which is usually the first element in the array
	DomainAreaB2 = nonzeros(DomainAreaB2); % remove the zeros generated in the frequency count

	summary=[DomainAreaA2;DomainAreaB2];

	NumberDomain = numel(summary);      % Total domain number in the particle
    TotalDomainArea = sum(summary);  % Total domain area (nm^2) in the particle

    mask = imread(mask_file);
    ParticleArea = 4*sum(mask(:) == 255); % Particle area (nm^2)

    result1 = {'NumberOfDomains', 'ParticleArea(nm2)', 'TotalDomainArea(nm2)'};
    result2 = [NumberDomain, ParticleArea, TotalDomainArea;] ;
    result = [result1;num2cell(result2)];
    
    output_filename = ['DomainStatistics ', suffixes{k}, '.xlsx'];

    output_path = fullfile(main_path, output_filename);
    xlswrite(output_path, result);
    
    fprintf('results have been saved: %s\n', output_path);
end

disp('Done!');