# Chapter 3 Practice: Unitree G1 Humanoid Robot LiDAR Mapping and Localization

## 1. Assignment Description

### 1. System Environment Requirements

Ubuntu 20.04 + ROS1 Noetic

### 2. Download Code

Baidu Netdisk Link: https://pan.baidu.com/s/1F0Yoxr250p0I-lhRgAR7aw  
Extraction Code: pfg4

### 3. Compile Code

Compile and install Livox-SDK, which is the Software Development Kit for Livox Mid-360 LiDAR:

```bash
$ cd catkin_ws/Livox-SDK/
$ mkdir build
$ cd build
$ cmake .. && make -j
$ sudo make install
```

Enter the catkin_ws folder and compile the code:

```bash
$ cd catkin_ws/
$ source /opt/ros/noetic/setup.bash
$ catkin_make
```

### 4. Run Mapping Program

Data playback:
```bash
rosbag play map.bag
```

Run algorithm:
```bash
source devel/setup.bash
roslaunch fast_lio mapping_mid360.launch
```

Since the LiDAR on the Unitree G1 robot is mounted upside down, you will get an inverted map at this point.

### 5. Run Localization Program

Data playback:
```bash
rosbag play localization_test.bag
```

Run algorithm:
```bash
source devel/setup.bash
roslaunch mid360_locate localization.launch
```

Algorithm flowchart as follows:

## 2. Assignment Requirements

### 1. Modify Mapping Code

Build a map with the z-axis pointing upward. Reference mapping results as follows:

### 2. Modify Localization Code

Replace the original map with the map you built yourself.
