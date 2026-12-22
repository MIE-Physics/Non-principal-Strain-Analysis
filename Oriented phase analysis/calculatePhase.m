filename = 'gxx 1.xlsx';
filename2= 'gyy 1.xlsx';
filename3= 'R 1.xlsx';
B = xlsread(filename);
C = xlsread(filename2);
D = B./C;

xlswrite (filename3, D);
