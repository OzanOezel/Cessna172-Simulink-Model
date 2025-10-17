
% Parameters Required to Initialize the Flight Model
init.dt = 0.01; % Simulation Time step 
% Load Aerodynamic Coefficients
load AeroData
load Engdata

% Mass & CG position Data 
init.CG_pos = [2.2;0;1.7]; % [m] from SL,BL,WL
init.m = 1111; % [kg] total mass
init.g = 9.81; % [m/s2] gravitational acceleration
init.I = [948 0    0;
          0   1346 0;
          0   0    1967]*(14.5939029*(0.3048)^2); % [kg*m2] moment of inertia

init.invI = inv(init.I);      

init.Datum2Body = [-1 0 0;0 1 0;0 0 -1]; % Datum to Body Transformation.

% Left Wing
init.S_LW = 7.51; %8.1; % [m2] Half wing area of Cessna-172
init.R_LW_pos = [2.4; -2.3; 2.8]; % [m] from SL,BL,WL
init.R_LW = init.Datum2Body * (init.R_LW_pos - init.CG_pos);
init.c_LW = 1.533; %1.5; % [m] chord length
init.Wing_incidence = 0; %degree
init.FlapSetting_prc = 0 ; %degree

% Right Wing
init.S_RW = 7.51; %8.1; % [m2] Half wing area of Cessna-172
init.R_RW_pos = [2.4; 2.3; 2.8]; % [m] from SL,BL,WL
init.R_RW = init.Datum2Body * (init.R_RW_pos - init.CG_pos);
init.c_RW = 1.533; %1.5; % [m] chord length

% Horizontal Tail
init.S_HT = 3.5; % [m2] Approximate HT wing area of Cessna-172
init.R_HT_pos = [7.9; 0; 1.8]; % [m] from SL,BL,WL
init.R_HT = init.Datum2Body * (init.R_HT_pos - init.CG_pos);
init.c_HT = 1; % [m] chord length
init.HT_incidence = 0; %degree

% Vertical Tail
init.S_VT = 2.4; % [m2] Approximate VT wing area of Cessna-172
init.R_VT_pos = [8.4; 0; 2.8];  % [m] from SL,BL,WL
init.R_VT = init.Datum2Body * (init.R_VT_pos - init.CG_pos);
init.c_VT = 1.1; % [m] chord length
init.VT_incidence = 0; %degree

% Fuselage
init.S_front = 1.8; %[m2]
init.S_side = 9.3;
init.S_up = 8.28;

% Propeller
init.R_Prop_pos = [0; 0; 1.7];
init.R_Prop = init.Datum2Body * (init.R_Prop_pos - init.CG_pos);
init.n = 670; %Rpm
init.long_tilt = 0;
init.lat_tilt = 0;
init.mixture_lever = 0.8;
init.pitch_lever = 0.6667;

% Landing Gear parameters
init.Meters2Inches = 39.3700787;
init.CG_pos_body = init.Datum2Body * init.CG_pos * init.Meters2Inches; % inches
init.Lgear_Front = [0.90; 0; 0] * init.Meters2Inches; % inches 
init.Lgear_RearLeft = [2.6; -1.26; 0] * init.Meters2Inches; % inches
init.Lgear_RearRight = [2.6; 1.26; 0] * init.Meters2Inches; % inches

init.Lgear_Front_body = init.Datum2Body * init.Lgear_Front;
init.Lgear_RearLeft_body = init.Datum2Body * init.Lgear_RearLeft;
init.Lgear_RearRight_body = init.Datum2Body * init.Lgear_RearRight;

init.Cg_LandingGear_Zdistance = init.CG_pos(3);

% Environment
init.T0 = 288.15; % Sea Level Outside Air Temperature, K (Kelvin, 15 deg Celcius)
init.L = 0.0065; % Lapse rate, K/m (Kelvin per meter)
init.P0 = 101325; % Sea Level Atmospheric Pressure, Pa (Pascal)
init.M = 0.0289644; % Molar Mass, kg/mol
init.R = 8.31447; % [J/(mol.K)] Ideal gas constant
init.DeltaISA = 0; 

% Initial Conditions EQM
init.Xe = 10; % [m]
init.Ye = 10;
init.Ze = -1; % -10;

init.u = 0.1; % 40; % [m/s]
init.v = 0.1; % 1;
init.w = 0.1; % 1;

init.phi = 0*pi/180; % [rad]
init.theta = 0*pi/180;
init.psi = 0*pi/180;

init.p = 0*pi/180; % [rad/s]
init.q = 0*pi/180;
init.r = 0*pi/180;

%%% Initialization for Trimmer
alpha_init = 0;
v_init = 0;
phi_init = 0;
elevator_init = 0;
throttle_init = 0;
rudder_init = 0;
aileron_init = 0;
rpm_init = init.n; %%% RPM is not in Trim Struct it is a free 
                   %%% state during trimming

% Flight gear settings
% Sim.textIP = '127.0.0.1';
% Sim.textPort = '5500';
% 
% Sim.JoystickEnable = 1;
% Sim.FlightGearEnable = 1;
% Sim.StepInputFlag = 0;
% Sim.PulseInputFlag = 0;
% Sim.step_throttle = 0;
% Sim.step_lat = 0;
% Sim.step_long = 0;
% Sim.step_pedal = 0;












