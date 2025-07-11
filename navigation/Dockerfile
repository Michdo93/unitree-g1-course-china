FROM g1_course_ch3_2:noetic

# Copy the robocup_g1.zip file from the host
COPY catkin_ws.zip /tmp/catkin_ws.zip
# Copy robocup_g1.zip file from the host
COPY robocup_g1.zip /tmp/robocup_g1.zip

# Extract the zip file to create the workspace
RUN unzip -o /tmp/catkin_ws.zip -d / && \
    rm /tmp/catkin_ws.zip && \
    unzip -o /tmp/robocup_g1.zip -d / && \
    rm /tmp/robocup_g1.zip

# Install Livox-SDK - delete and recreate build directory
WORKDIR /catkin_ws/Livox-SDK
RUN rm -rf build && \
    mkdir -p build && \
    cd build && \
    cmake .. && \
    sudo make install

# Install Eigen (3.4.0)
WORKDIR /robocup_g1/eigen-3.4.0
RUN rm -rf build && \
    mkdir -p build && \
    cd build && \
    cmake .. && \
    sudo make install

    # Install apt packages
    RUN apt-get update && apt-get install -y ros-noetic-robot-localization \
    ros-noetic-map-server \
    python3-scipy

    # Build catkin_ws
WORKDIR /catkin_ws
RUN bash -c "source /opt/ros/noetic/setup.bash && catkin_make"

# Build robocup_g1
WORKDIR /robocup_g1
RUN bash -c "source /opt/ros/noetic/setup.bash && catkin_make"

# Source ROS and workspace setup in bashrc
RUN echo "source /opt/ros/noetic/setup.bash" >> ~/.bashrc && \
    echo "source /catkin_ws/devel/setup.bash" >> ~/.bashrc && \
    echo "source /robocup_g1/devel/setup.bash" >> ~/.bashrc

# Reset DEBIAN_FRONTEND
ENV DEBIAN_FRONTEND=dialog

# Set the working directory to the robocup_g1 directory
WORKDIR /robocup_g1

# Start a bash shell
CMD ["bash"]
