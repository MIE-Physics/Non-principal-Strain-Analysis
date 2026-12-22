main_path = ''; 
suffixes = {'1', '2', '3'};
excel_name = 'phasemap';
output_folder = fullfile(main_path, 'RDF');
for k = 1:length(suffixes)

    filename = [excel_name, ' ', suffixes{k}, '.xlsx'];
    excel_file = fullfile(main_path, filename);

    B = xlsread(excel_file);
    C=B;
    D=B;
    [XX,YY] = size(B);

     for x=1:1:XX
         for y=1:1:YY
             if B(x,y)~=2
                C(x,y)=0; % [100]t
             end
            if B(x,y)~=1
            	D(x,y)=0; % [111]t
            end
         end
     end

	L = bwlabel(C,4);
	M = bwlabel(D,4);

    N1=max(max(L));
    Result=[0,0];
    for n=1:1:N1
        count=0;
        Corx=0;
        Cory=0;

        for x=1:1:XX
        for y=1:1:YY
            if L(x,y)==n
                Corx=Corx+x; 
                Cory=Cory+y;
                count=count+1;
            end
        end
        end
    
        Result(n,1)=Corx/count;  
        Result(n,2)=Cory/count;  
    end
    
    N2=max(max(M));
    for n=1:1:N2
        count=0;
        Corx=0;
        Cory=0;

        for x=1:1:XX
        for y=1:1:YY
            if M(x,y)==n
                Corx=Corx+x; 
                Cory=Cory+y;
                count=count+1;
            end
        end
        end
    
        Result(n,3)=Corx/count;
        Result(n,4)=Cory/count;
    end
    
    output_filename= ['DCoM ',suffixes{k},'.xlsx'];
    output_path = fullfile(output_folder, output_filename);
    xlswrite(output_path, Result);
    
    fprintf('results have been saved: %s\n', output_path);
end

disp('Done!');