# Chapter 4 Practice: Path Planning and Obstacle Avoidance Based on A* and DWA

## Assignment Objectives

Complete 2D navigation map creation, global path planning, and local obstacle avoidance in indoor scenarios within the Gazebo simulation environment. Master the implementation process and parameter optimization of A* and DWA algorithms, and understand the underlying implementation of path planning.

## System Requirements

Ubuntu 20.04 + ROS1 Noetic + Gazebo + >=6G VRAM

## Code Download

Download the G1 robot indoor simulation environment based on Gazebo:
- Baidu Cloud Link: https://pan.baidu.com/s/1fmXPQjXIZUAnMBocQUwrDw 
- Extract Code: m1eq
- robocup_g1.zip (564.19MB)

Download navigation code:
- Baidu Cloud Link: https://pan.baidu.com/s/1sIWQsHAeCBwsPKkBKRridA 
- Extract Code: 2d5i
- catkin_ws.zip (253.35MB)

**Note:** The code consists of 2 workspaces. Do not put them together as they will conflict. Compile them separately.

## Chapter Assignment

Implement planning algorithms based on A* and DWA in your own constructed map.

**Tasks:**
- Process your own 3D point cloud, complete pcd2pgm, and generate 2D navigation maps
- Complete and improve the A* algorithm to implement global path planning
- Complete and improve the DWA algorithm, optimize parameters, and implement local obstacle avoidance

**Bonus Task:** Improve the existing DWA
- Optimize the logic of DWA and position_control, merge them into a local planner

## Code Execution (Can only run successfully after completing the assignment)

### Compilation & Execution

After downloading the Gazebo simulation environment robocup_g1, compile and run according to the readme in robocup_g1.

### Load Indoor Scene

```bash
cd robocup_g1
```

**Terminal 1:**
```bash
source devel/setup.bash
roslaunch unitree_guide gazebo.launch
```

**Terminal 2:**
```bash
cd robocup_g1
source devel/setup.bash
./devel/lib/unitree_guide/junior_ctrl
```

### Run Navigation Planning

**Terminal 3:**
```bash
cd catkin_ws
source devel/setup.bash
roslaunch g1_nav fusion.launch
```

## Submission Requirements

- Submit code supplementary documentation and actual operation effect documentation
- Submit videos of global planning and local obstacle avoidance
- Recommended to submit markdown format file compressed package, file size not exceeding 100M

## Reference Materials

- Indoor and outdoor environment model files from: https://www.cmu-exploration.com/development-environment
