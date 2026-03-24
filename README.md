# Articulated Robot Simulation (3-DOF)
This project simulates an articulated manipulator using MATLAB and the Peter Corke Robotics Toolbox.

## Kinematic Model (D-H Parameters)
The robot is defined using the standard Denavit-Hartenberg convention:

| Link | $\theta$ (Angle) | d (Offset) | a (Length) | $\alpha$ (Twist) |
| :--- | :--- | :--- | :--- | :--- |
| 1 | $q_1$ | 3 | 0 | 90° |
| 2 | $q_2$ | 0 | 3 | 0° |
| 3 | $q_3$ | 0 | 3 | 0° |

## How to Run
1. Install [Peter Corke's Robotics Toolbox](https://petercorke.com/toolboxes/robotics-toolbox/).
2. Run the `Robotex.m` file in MATLAB.
3. Use `Arti.teach` to interact with the robot joints.
   
