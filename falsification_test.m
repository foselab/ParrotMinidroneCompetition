
if staliro_ready == 0
    cd('staliro\')
    setup_staliro
    cd('..')
end
clc
warning('off','all');

clear
cd('mainModels')

disp(' ')
disp('This is an S-TaLiRo test on a Simulink model of Parrot Minidrone Controller.')

model1 = 'parrotMinidroneCompetition';

disp(' ')
disp('The constraints on the initial conditions defined as a hypercube:')
init_cond = [];

disp(' ')
disp('The constraints on the input signal defined as a range:')
%input_range = [1 4]
points=zeros(8);
cd('..')
%input_range=get_input_range(input_mat,0.2)
range=0.2;

input_range = {[0.4 3.75; 0.4 3.75; 0.4 3.75 ;0.4 3.75;0.4 3.75; 0.4 3.75; 0.4 3.75 ; 0.4 3.75; 0.4 3.6 ; 0.5 3.5]};
disp(' ')   
disp('The number of control points for the input signal:')
cp_array = [];
disp(' ')
disp('The specification:')
phi = '([]r1 /\ <>r2 /\ []r3)' 
%phi = '([]r3)' 
% Define the predicates
%x1: time outside the line x2: circle found x3: distance from the line
% x1 <= 250 (time)
% which is represented as (1) x1 + 0 x2 <= 250 
% or [1 0] [x1; x2] <= 250
ii = 1;
preds(ii).str='r1';
preds(ii).A = [1 0 0];
preds(ii).b = 250;

%  (completed)
% which is represented as 0 x1 + (-1) x2 <= -25
% or [0 -1] [x1; x2] <= -25
ii = ii+1;
preds(ii).str='r2';
preds(ii).A = [0 -10 0];
preds(ii).b = -1;

% x3 >= 25 (max distance)
% which is represented as 0 x1 + (-1) x2 <= -20
% or [0 1] [x1; x2] <= 25 Ax <= b Ax3 <= 20
ii = ii+1;
preds(ii).str='r3';
preds(ii).A = [0 0 1];
preds(ii).b = 25;


% tempo, n run, n run in cui fallisce
disp(' ')
disp('Total Simulation time:')
time = 300

disp(' ')
disp(' S-Taliro options: ')

% Create an staliro_options object with the default options:
opt = staliro_options();
% Execute only one run (experiment)
opt.runs = 10; %10
% The number of tests (simulations) for the experiment
n_tests = 1500; %1500
%cd('..');
startVars
staliro_ready = 1;

% select controller 1, 2 or 3
controller_selector = 3;

%set minimum allowed angle
angle_threshold = 15;

%set minimum allowed distance between points in meters
distance_threshold = 0.20;

%set if intersections are allowed
allow_interstions=0;



opt.interpolationtype = {@generate_path};
opt;
opt.save_intermediate_results = 1;
opt.save_intermediate_results_varname = generate_name('UR');

opt.optimization_solver = 'UR_Taliro';
opt.falsification=1;
opt.optim_params.n_tests = n_tests;

disp(' ')
disp('Running S-TaLiRo with chosen solver ...')
tic

[results,history] = staliro(model1,init_cond,input_range,cp_array,phi,preds,time,opt);
runtime=toc;

runtime;
%save('testhistory.mat', '-struct', 'history');
disp('Displaying the results of the falsification process ...')
results.run(results.optRobIndex).bestRob

% disp('Plotting the falsifying behavior ...')
% figure
% [T1,XT1,YT1,IT1] = SimSimulinkMdl(model1,init_cond,input_range,cp_array,results.run(results.optRobIndex).bestSample(:,1),time,opt);
% subplot(3,1,1)
% plot(IT1(:,1),IT1(:,2))
% title('points')
% subplot(3,1,2)
% plot(T1,YT1(:,3))
% hold on 
% plot([0 time],[30 30],'r');
% title('distance')
% subplot(3,1,3)
% plot(T1,YT1(:,1),'g')
% hold on 
% plot([0 time],[50 50],'r');
% title('time outside line')

%cd('..')



