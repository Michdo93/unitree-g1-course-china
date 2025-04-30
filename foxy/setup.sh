#!/bin/bash

# Create the .docker.xauth file if it doesn't exist
touch /tmp/.docker.xauth
xauth nlist $DISPLAY | sed -e 's/^..../ffff/' | xauth -f /tmp/.docker.xauth nmerge -

echo "X11 authentication set up!"
echo "Starting docker-compose..."
docker-compose up -d

echo "To enter the container, use: docker exec -it ros2_foxy_sim bash"
echo "Inside the container, source ROS 2 with: source /opt/ros/foxy/setup.bash"

