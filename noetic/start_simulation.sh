#!/bin/bash

# Source the ROS workspace
source /home/robocup_g1/devel/setup.bash

# Launch Gazebo in the background
echo "Starting Gazebo simulation..."
roslaunch unitree_guide gazebo.launch 

# Wait for Gazebo to start up properly
#sleep 10

# Source the workspace again (as instructed)
#source /home/robocup_g1/devel/setup.bash

# Launch the control program in the foreground for interaction
#echo "Starting control program. You can interact with it below:"
#exec ./devel/lib/unitree_guide/junior_ctrl
