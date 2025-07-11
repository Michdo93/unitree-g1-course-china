FROM g1_course_ch4:noetic

# Use the base image from chapter 4
RUN apt update && apt upgrade -y

# Install apt packages
RUN apt install -y \
    unzip \
    ros-noetic-realsense2-camera \
    python3-pip \
    python3-opencv \
    python3-pyqt5 \
    ros-noetic-cv-bridge

# Install Python packages via pip
RUN pip3 install \
    torch torchvision \
    numpy \
    opencv-python \
    labelImg
    
# Copy the robocup_g1.zip file from the host
COPY train_yolo11.zip /tmp/train_yolo11.zip
# Copy robocup_g1_ws.zip file from the host
COPY robocup_g1_ws.zip /tmp/robocup_g1_ws.zip

# Extract the zip file to create the workspace
RUN unzip -o /tmp/train_yolo11.zip -d / && \
    rm /tmp/train_yolo11.zip && \
    unzip -o /tmp/robocup_g1_ws.zip -d / && \
    rm /tmp/robocup_g1_ws.zip && \
    rm -rf /robocup_g1

# Build robocup_g1_ws
WORKDIR /robocup_g1_ws
RUN bash -c "source /opt/ros/noetic/setup.bash && catkin_make"

# Source ROS and workspace setup in bashrc
RUN echo "source /opt/ros/noetic/setup.bash" >> ~/.bashrc && \
    echo "source /robocup_g1_ws/devel/setup.bash" >> ~/.bashrc 

# Reset DEBIAN_FRONTEND
ENV DEBIAN_FRONTEND=dialog

# Set the working directory to the robocup_g1_ws directory
WORKDIR /robocup_g1_ws

# Start a bash shell
CMD ["bash"]
