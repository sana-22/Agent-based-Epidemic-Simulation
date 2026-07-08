%%  Task 3: 

% This code aims to represnt the data from the files in task 2 in
% histograms, to see how the ratio of healthy people vary in time and with
% the number of individuals considered 

% Variables used in the script: 

% data_N1_03 : the rate of healthy people for N = 100 and t =0.3
% data_N2_03 : the rate of healthy people for N = 200 and t =0.3
% data_N3_03 : the rate of healthy people for N = 400 and t =0.3
% data_N1_08 : the rate of healthy people for N = 100 and t =0.8
% data_N2_08 : the rate of healthy people for N = 200 and t =0.8
% data_N3_08 : the rate of healthy people for N = 400 and t =0.8


%% Inputs 

clear, clc, close all 

% reading from the folder results 

files = dir('results');
files(1:2) = [];
n = length(files);

% load the data in the files and order it in a struct
for i = 1:n
    v = load(['results','\',files(i).name]);
    data(i) = v;
end
for i = 1:n
    data_t1(i) = data(i).v(1);
    data_t2(i) = data(i).v(2);
    
end

data_N1_03 = data_t1(1:10);
data_N2_03 = data_t1(11:20);
data_N3_03 = data_t1(21:n);
data_N1_08 = data_t2(1:10);
data_N2_08 = data_t2(11:20);
data_N3_08 = data_t2(21:n);

%% plots 

figure(1), hold on, box on 
subplot(2,3,1)
histfit(data_N1_03)
axis([0 1 0 6])
xlabel('Healthy individuals in %')
ylabel('density')
title('N = 100, t = 0.3')

subplot(2,3,2)
histfit(data_N2_03)
axis([0 1 0 6])
xlabel('Healthy individuals in %')
ylabel('density')
title('N = 200, t = 0.3')

subplot(2,3,3)
histfit(data_N3_03)
axis([0 1 0 6])
xlabel('Healthy individuals in %')
ylabel('density')
title('N = 400, t = 0.3')

subplot(2,3,4)
histfit(data_N1_08)
axis([0 1 0 6])
xlabel('Healthy individuals in %')
ylabel('density')
title('N = 100, t = 0.8')

subplot(2,3,5)
histfit(data_N1_08)
axis([0 1 0 6])
xlabel('Healthy individuals in %')
ylabel('density')
title('N = 200, t = 0.8')

subplot(2,3,6)
histfit(data_N1_08)
axis([0 1 0 6])
xlabel('Healthy individuals in %')
ylabel('density')
title('N = 400, t = 0.8')
sgtitle('The percentage of healthy people in two different times for various N')












