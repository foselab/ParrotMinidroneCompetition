# Search-based Software Testing for Drone Applications: An Experience with the Simulink Environment

This repository contains the necessary files to replicate a series of tests described in the *Search-based Software Testing for Drone Applications: An Experience with the Simulink Environment* paper. The tests involve using the [Staliro](https://users.fit.cvut.cz/~apelttom/s_taliro.html) tool for tracks generation and the Parrot minidrone Simulink model to evaluate different controllers behavior against defined requirements.

## Requirements

To run the simulation and be able to open the Simulink model, ensure the following software is installed:

- [MATLAB](https://it.mathworks.com/products/matlab.html?requestedDomain) version R2024a or newer and the following Add-Ons:
  - Simulink  
  - Stateflow
  - Aerospace Blockset 
  - Aerospace Toolbox 
  - Computer Vision Toolbox 
  - Control System Toolbox
  - Global Optimization Toolbox
  - Image Processing Toolbox
  - MATLAB Coder
  - MATLAB Support for MinGW-w64 C/C++/Fortran Compiler
  - Optimization Toolbox
  - Parallel Computing Toolbox
  - Signal Processing Toolbox
  - Simulink 3D Animation
  - Simulink Support Package for Parrot Minidrones

## How to Install

In MATLAB, open the _MinidroneCompetition.prj_ project file. This action will initialize the project path, set up working folders, open the Quadcopter Model and the simulation.

## How to Run

After the Simulink model is open, in MATLAB execute the file

```matlab
falsification_test
```

to generate different tracks and test the chosen controller using S-Taliro.

The function used by S-Taliro to generate new paths is in the file _generate_path.m_.

## Possible configurations

Inside the _falsification_test.m_ file, the user can select different S-Taliro options:

- `opt.optimization_solver`: optimization algorithm (UR_Taliro, SA_Taliro);
- `opt.runs`: number of runs;
- `opt.optim_params.n_tests`: number of tests per each run;
- `opt.save_intermediate_results`: set 1 to save intermediate results during the experiments, otherwise 0.

The user can also select the parameters to generate different tracks:

- `controller_selector`: the controller version under test (1,2,3);
- `angle_threshold`: the minimum valid angle;
- `distance_threshold`: the minimum distance between two lines;
- `allow_interstions`: set 1 to allow intersections between lines.

## Contributors

The following authors contributed to the *Search-based Software Testing for Drone Applications: An Experience with the Simulink Environment* paper:

- _Annalisa Sergi_, University of Bergamo, Italy
- _Yousef Ahmed Abdel Rahman Shoeib_, University of Bergamo, Italy
- _Andrea Bombarda_, University of Bergamo, Italy
- _Nunzio Marco Bisceglia_, University of Bergamo, Italy
- _Claudio Menghi_, University of Bergamo, Italy and McMaster University, Canada
