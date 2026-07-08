%% Task 1: 

% This program simulates the evolution of a pandemic in a population
% confined in a space 
% if the distance between an infected person and a healthy person is less
% than 0.055 the healthy person gets infected 
% an infected person recovers / dies after 0.35s 

% ===================== Parameters =================================

% Intervals of x and y         :   x_min = a, x_max = b
%                                  y_min = c, y_max = d,
% The number of individuals    :   N 
% The time interval            :   time 
% Time step                    :   dt
% Coordinates                  :   (x,y)
% Speed                        :   (v_x,v_y)
% Number of infected people    :   n_infected
% Number of healthy people     :   n_healthy
% Number of recovered people   :   n_recovered
% Initially infected people    :   n_infected_0
% Initially healthy people     :   n_healthy_0
% Status                       :   0 if the person is healthy 
%                                  1 if the person is infected 
%                                  2 if the person has recovered 
% ===================================================================
%% Inputs 

clear, clc, close all 
 
a = 0;
b = 2;
c = 0;
d = 1;
N = 100;

% time vector
t0 = 0;
t1 = 1;
dt = 0.001;
time = t0:dt:t1;
l = length(time);

n_infected_0 = 10*N/100;

% creating a struct named individual to handle the coordinates and speeds
% of each person and also its status 

for k=1:N
    individual(k).x = 2*rand(1);
    individual(k).y = rand(1);
    individual(k).v_x = 2*rand(1)-1;
    individual(k).v_y = 2*rand(1)-1;
    individual(k).status = 0;
end

% we initialize the structure that handles the evolution of the pandemic in
% time 
for i=1:l
    
    time_individual(i).t = t0+(i-1)*dt;
    time_individual(i).healthy = 0; 
    time_individual(i).infected = 0;
    time_individual(i).recovered = 0;
    time_individual(i).person = individual;   
end

% motion of the individuals 
for i=2:l
    for k=1:N
        x_old = time_individual(i-1).person(k).x;
        y_old = time_individual(i-1).person(k).y;
        v_x = time_individual(i).person(k).v_x;
        v_y = time_individual(i).person(k).v_y;
        z = new_position(x_old,y_old,v_x,v_y,dt,a,b,c,d);
        time_individual(i).person(k).x = z(1);
        time_individual(i).person(k).y = z(2);
    end 
end 

% infection
for i=1:l
    s = [time_individual(i).person.status];
    % 10% of people are initially infected 
    if i == 1
        indice = randperm(numel(s),n_infected_0);
        s(indice) = 1;
        time_individual(i).healthy = histc(s,0);
        time_individual(i).infected = histc(s,1);
        for k=1:N
            time_individual(i).person(k).status = s(k);
        end
    % spread of the infection among the individuals depending on the distance
    else
        s1 = [time_individual(i-1).person.status];
        for k=1:N
            if s1(k) == 1
                for j =1:N
                    if j~=k
                        distance = norm([time_individual(i-1).person(j).x,...
                            time_individual(i-1).person(j).y]...
                            -[time_individual(i-1).person(k).x,...
                            time_individual(i-1).person(k).y]);
                        if distance < 0.055
                            s1(j)=1;
                            time_individual(i).healthy = histc(s1,0);
                            time_individual(i).infected = histc(s1,1);
                        end
                    end
                    time_individual(i).person(j).status = s1(j);
                end
            end
        end
    end
end
% recovery process
for i=1:l
    for j=i:l
        if j == i+350
            for k = 1:N
                if time_individual(i).person(k).status == 1
                    time_individual(j).person(k).status = 2;
                elseif time_individual(i).person(k).status == 2
                     time_individual(j).person(k).status = 2;
                end
            end
            time_individual(j).infected = histc([time_individual(j).person.status],1);
            time_individual(j).recovered = histc([time_individual(j).person.status],2);
            
        end
    end
end

%% Outputs - Plots 
% Dynamic plot 
figure(1), box on 
for i=1:l
    for k = 1:N
        x_coordinate = time_individual(i).person(k).x;
        y_coordinate = time_individual(i).person(k).y;
        if time_individual(i).person(k).status == 0
            plot(x_coordinate, y_coordinate,'.g'), hold on
        elseif time_individual(i).person(k).status == 1
            plot(x_coordinate, y_coordinate,'.r'),hold on 
        else 
            plot(x_coordinate, y_coordinate,'.b'), hold on 
        end 
    end
    hold off
    axis([a b c d]);
    drawnow; 
end 
xlabel('x coordinate')
ylabel('y coordinate')
title('Dynamic plot of the moving individuals')

% Infections over time 
figure(2), box on
for i=1:l
    n_healthy(i) = time_individual(i).healthy;
    n_infected(i) = time_individual(i).infected;
    n_recovered(i) = time_individual(i).recovered;
end  
infections =[n_healthy',n_infected',n_recovered'];
area(time,infections)
axis([t0 t1 0 N])
xlabel('Time')
ylabel('Individuals')
legend('Healthy','Infected','Recovered')
title('Infections over time')


 
%% functions
function z = new_position(x,y,v_x,v_y,dt,a,b,c,d)

% this function calculates the  new position of each person 
% depending if it hits the walls or not 

if (x <= a) || (x >= b)
    x_new = x-v_x*dt;
    y_new = y-v_y*dt;
elseif (y <= c) || (y >= d)
    x_new = x-v_x*dt;
    y_new = y-v_y*dt;
else
    x_new = x+v_x*dt;
    y_new = y+v_y*dt;
end
z(1) = x_new;
z(2) = y_new;
end

 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 