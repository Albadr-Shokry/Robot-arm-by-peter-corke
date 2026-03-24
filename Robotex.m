disp('Articulated Manipulator')

% Link lengths (Note: these should match your D-H 'a' or 'd' parameters)
L1 = 3; 
L2 = 3;
L3 = 3;

%% D-H Parameters: [theta, d, a, alpha]
% Link( [theta, d, a, alpha, jointType] )
% For a Revolute joint, the first parameter is usually 0 (acting as the variable 'q')

% Link 1: Waist (Rotation about Z, then tilt for Link 2)
H0_1 = Link([0, L1, 0, pi/2], 'standard');
H0_1.qlim = [-pi/2, pi/2];

% Link 2: Shoulder
H1_2 = Link([0, 0, L2, 0], 'standard');
H1_2.qlim = [-pi/6, pi/2];

% Link 3: Elbow
H2_3 = Link([0, 0, L3, 0], 'standard');
H2_3.qlim = [-pi/2, pi/2];

%% Create and Plot
Arti = SerialLink([H0_1 H1_2 H2_3], 'name', 'Articulated Robot');

% Define a viewing workspace [xmin xmax ymin ymax zmin zmax]
ws = [-10 10 -10 10 0 10];

% Plot the robot at initial joint angles [0, 0, 0]
Arti.plot([0 0 0], 'workspace', ws, 'joints');

% Open the GUI to manually move joints
Arti.teach;