FROM osrf/ros:noetic-desktop-full

# Set noninteractive installation
ENV DEBIAN_FRONTEND=noninteractive

# Set working directory
WORKDIR /home/workspace

# Update System (3.2.1)
RUN apt update && apt upgrade -y

# Install dependencies for Gazebo (3.2.2)
RUN apt install -y \
    cmake \
    curl \
    git \
    libfreeimage-dev \
    libprotoc-dev \
    protobuf-compiler \
    libignition-math6-dev \
    libsqlite3-dev \
    libtinyxml2-dev \
    libgflags-dev \
    libavformat-dev \
    libavcodec-dev \
    unzip

# Add Official Gazebo Repository (3.2.3)
RUN apt install -y wget
RUN wget https://packages.osrfoundation.org/gazebo.gpg -O /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg
RUN echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] http://packages.osrfoundation.org/gazebo/ubuntu-stable $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/gazebo-stable.list > /dev/null

# Install Gazebo (3.2.4)
RUN apt update && apt install -y gazebo11 libgazebo11-dev

# Configure Environment Variables (3.2.5)
RUN echo "source /usr/share/gazebo/setup.sh" >> ~/.bashrc

# Copy the robocup_g1.zip file from the host
COPY course-material/robocup_g1.zip /tmp/robocup_g1.zip

# Extract the zip file to create the workspace
RUN mkdir -p /home/workspace && \
    unzip /tmp/robocup_g1.zip -d /home && \
    rm /tmp/robocup_g1.zip

# Install Eigen (version 3.4) - delete and recreate build directory
WORKDIR /home/robocup_g1/eigen-3.4.0
RUN rm -rf build && \
    mkdir -p build && \
    cd build && \
    cmake .. && \
    sudo make install

# Install RealSense SDK (3.5)
RUN apt-get install -y ros-noetic-realsense2-camera

# Install Ignition Math (3.6)
RUN apt-get install -y libignition-math4-dev

# Install optional dependencies
RUN apt-get install -y \
    ros-noetic-gazebo-ros-pkgs \
    ros-noetic-gazebo-ros-control \
    ros-noetic-joint-state-controller \
    ros-noetic-ros-control \
    ros-noetic-ros-controllers \
    ros-noetic-robot-state-publisher \
    ros-noetic-xacro

# Build the project
WORKDIR /home/robocup_g1
RUN bash -c "source /opt/ros/noetic/setup.bash && catkin_make"

# Source ROS and workspace setup in bashrc
RUN echo "source /opt/ros/noetic/setup.bash" >> ~/.bashrc && \
    echo "source /home/robocup_g1/devel/setup.bash" >> ~/.bashrc

# Reset DEBIAN_FRONTEND
ENV DEBIAN_FRONTEND=dialog

# Set the working directory to the robocup_g1 directory
WORKDIR /home/robocup_g1

# Start a bash shell
CMD ["bash"]
