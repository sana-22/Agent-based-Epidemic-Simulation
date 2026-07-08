%% Task 2: 

% In this task we vary the number of individuals while conserving the
% ratio area/individual 
% The parameters to consider are: 

% N = 100, a = 0, b = 2, c = 0, d = 1
% N = 200, a = 0, b = 2, c = 0, d = 2 
% N = 400, a = 0, b = 2, c = 0, d = 4 

% we repeat each simulation 10 times 

%% 
clear, clc, close all 

% 1st case: N=100 
figure(1), box on, hold on 
for n=1:10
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
    
    for k=1:N
        individual(k).x = 2*rand(1);
        individual(k).y = rand(1);
        individual(k).v_x = 2*rand(1)-1;
        individual(k).v_y = 2*rand(1)-1;
        individual(k).status = 0;
    end
    for i=1:l
        time_individual(i).t = t0+(i-1)*dt;
        time_individual(i).healthy = 0;
        time_individual(i).infected = 0;
        time_individual(i).recovered = 0;
        time_individual(i).person = individual;
    end
    
    % motion oh the individuals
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
        if i == 1
            indice = randperm(numel(s),n_infected_0);
            s(indice) = 1;
            time_individual(i).healthy = histc(s,0);
            time_individual(i).infected = histc(s,1);
            for k=1:N
                time_individual(i).person(k).status = s(k);
            end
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
    
    v = [time_individual(301).healthy/N,time_individual(801).healthy/N];
    % Saving the vector to a file
    save(sprintf('results/time_individual_100_%04d.mat',n),'v')   
    
    % creating the subplots for each experience
    subplot(2,5,n)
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
    sgtitle('Infections over time for 100 individuals')
end
%% 2nd case: N=200
figure(2), box on, hold on 
for n=1:10
    
    a = 0;
    b = 2;
    c = 0;
    d = 2;
    N = 200;
    
    % time vector
    t0 = 0;
    t1 = 1;
    dt = 0.001;
    time = t0:dt:t1;
    l = length(time);
    
    n_infected_0 = 10*N/100;
    
    for k=1:N
        individual(k).x = (b-a)*rand(1)+a;
        individual(k).y = (d-c)*rand(1)+c; 
        individual(k).v_x = 2*rand(1)-1;
        individual(k).v_y = 2*rand(1)-1;
        individual(k).status = 0;
    end
    for i=1:l
        
        time_individual(i).t = t0+(i-1)*dt;
        time_individual(i).healthy = 0;
        time_individual(i).infected = 0;
        time_individual(i).recovered = 0;
        time_individual(i).person = individual;
    end
    
    % motion oh the individuals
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
        if i == 1
            indice = randperm(numel(s),n_infected_0);
            s(indice) = 1;
            time_individual(i).healthy = histc(s,0);
            time_individual(i).infected = histc(s,1);
            for k=1:N
                time_individual(i).person(k).status = s(k);
            end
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
     v = [time_individual(301).healthy/N,time_individual(801).healthy/N];
    % Saving the vector to a file
    save(sprintf('results/time_individual_200_%04d.mat',n),'v')  
    
    subplot(2,5,n)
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
    sgtitle('Infections over time for 200 individuals')
end
%% 3rd case: N = 400 
figure(3), box on, hold on 
for n=1:10
    
    a = 0;
    b = 2;
    c = 0;
    d = 4;
    N = 400;
    
    % time vector
    t0 = 0;
    t1 = 1;
    dt = 0.001;
    time = t0:dt:t1;
    l = length(time);
    
    n_infected_0 = 10*N/100;
    
    for k=1:N
        individual(k).x = (b-a)*rand(1)+a;
        individual(k).y = (d-c)*rand(1)+c; 
        individual(k).v_x = 2*rand(1)-1;
        individual(k).v_y = 2*rand(1)-1;
        individual(k).status = 0;
    end
    for i=1:l
        
        time_individual(i).t = t0+(i-1)*dt;
        time_individual(i).healthy = 0;
        time_individual(i).infected = 0;
        time_individual(i).recovered = 0;
        time_individual(i).person = individual;
    end
    
    % motion oh the individuals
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
        if i == 1
            indice = randperm(numel(s),n_infected_0);
            s(indice) = 1;
            time_individual(i).healthy = histc(s,0);
            time_individual(i).infected = histc(s,1);
            for k=1:N
                time_individual(i).person(k).status = s(k);
            end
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
     v = [time_individual(301).healthy/N,time_individual(801).healthy/N];
    % Saving the vector to a file
    save(sprintf('results/time_individual_400_%04d.mat',n),'v')   
    
    subplot(2,5,n)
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
    sgtitle('Infections over time for 400 individuals')
end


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