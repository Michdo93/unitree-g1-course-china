# Chapter 5 Practice: Football, Goal, and Field Line Detection and Recognition Based on YOLO11

## Assignment Objectives

Through the complete process of custom dataset processing in the RoboCup field environment (collection, annotation, training, validation), systematically master the complete workflow of YOLO11 object detection model training, including data preprocessing, model configuration, training optimization, and performance evaluation. This will lay a solid foundation for subsequent applications in actual projects.

## System Requirements

Ubuntu 20.04 + ROS1 Noetic + Gazebo + >=6G VRAM

## Code Download

Download the G1 robot field simulation environment based on Gazebo:
- Baidu Cloud Link: https://pan.baidu.com/s/10iybJKrxa9YIRyM3j0lciw 
- Extraction Code: fnwt
- robocup_g1_ws.zip (350.79MB)

Download YOLO11 training code:
- Baidu Cloud Link: https://pan.baidu.com/s/1KpMzJ8InOEMGIFOg0VYxcw 
- Extraction Code: xphy
- train_yolo11.zip (29.42MB)

**Note:** The initial environment does not require compilation. Please follow the subsequent steps for operation.

## Chapter Assignment

- **Image Collection**: Subscribe to horizontal camera and tilted camera topics, select and save certain images based on distance or angle, filtering out images containing footballs, field lines, and goals.
- **Image Annotation**: Use labelImg tool to annotate collected images and divide them into training and validation datasets.
- **Model Training**: Use custom datasets to train and infer YOLO11 models, validating on predict videos.

## Code Execution (Can only run successfully after completing the assignment)

### Compilation & Execution

After downloading the Gazebo simulation environment robocup_g1, compile and run according to the readme in robocup_g1.

### Loading the Field Scene

**Terminal 1:**
```bash
cd robocup_g1
source devel/setup.bash
roslaunch unitree_guide gazebo.launch
```

**Terminal 2:**
```bash
cd robocup_g1
source devel/setup.bash
./devel/lib/unitree_guide/junior_ctrl
```

### Data Collection

Write scripts to subscribe to RGB images, save some images based on distance or angle intervals.

### Data Annotation

#### Installation & Launch

**Terminal:**
```bash
conda activate yolo11
pip3 install labelImg
labelImg  # Launch
```

#### Basic Setup

After entering the software, set up:
- Open directory and storage directory
- In the top toolbar, click View options, check Auto Save and Display Categories

#### Shortcut Keys

- **W**: Create rectangle box
- **D**: Next image
- **A**: Previous image
- **↑→↓←**: Fine-tune annotation box position
- **Ctrl + Mouse Wheel**: Zoom in and out of the image

### Model Training

**Terminal 3:**
```bash
conda activate yolo11
cd train_yolo11
python train.py
```

## Submission Requirements

- Submit newly added annotated training data
- Submit organized training parameters and loss/PR curve documentation

## Reference Materials

1. YOLOv11 Official Documentation: https://docs.ultralytics.com/zh/models/yolo11/#key-features
2. train_yolo11 Project README: https://docs.ultralytics.com/zh/modes/train/#what-are-thecommon-training-settings-and-how-do-i-configure-them
3. LabelImg Usage Tutorial: https://github.com/HumanSignal/labelImg
