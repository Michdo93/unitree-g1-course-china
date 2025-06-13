#!/bin/bash

# Create the .docker.xauth file if it doesn't exist
touch /tmp/.docker.xauth
xauth nlist $DISPLAY | sed -e 's/^..../ffff/' | xauth -f /tmp/.docker.xauth nmerge -

echo "X11 authentication set up!"
echo "Starting Gazebo simulation and control program..."
echo "You will be able to interact with the junior_ctrl program directly in this terminal."
echo "To switch modes in the control program:"
echo "- Input '2' to switch robot from State_Passive to Fixed Stand"
echo "- Input '4' to switch from Fixed Stand to LOCOMOTION"
echo "- Use W/S/A/D/J/L keys to control the robot movement"
echo ""
echo "Starting docker-compose now..."

# Run docker-compose in the foreground to allow interaction
docker compose up

echo "Simulation ended."
