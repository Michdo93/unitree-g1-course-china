# Unitree RL Gym - Code Explanation

## Overview
This repository (https://github.com/unitreerobotics/unitree_rl_gym) implements a reinforcement learning framework for training and deploying RL policies on Unitree robots (Go2, H1, H1_2, and G1). The framework provides a complete pipeline from simulation training to real-world deployment.

## Repository Structure

### 1. Core Training Framework (`legged_gym/`)

#### Main Training Scripts
- **`train.py`**: Main training script that uses Isaac Gym for simulation
  - Creates environment using task registry
  - Initializes PPO algorithm from RSL-RL
  - Trains the policy using parallel environments
  - Supports multi-GPU training and headless mode
  - Saves checkpoints periodically

- **`play.py`**: Visualization and policy testing script
  - Loads trained models and runs them in Isaac Gym
  - Exports policies as JIT-compiled PyTorch modules
  - Provides visual feedback on policy performance
  - Reduces environment complexity for testing (fewer environments, simpler terrain)

#### Environment System (`envs/`)

**Base Classes:**
- **`base/legged_robot.py`**: Core robot simulation class
  - Inherits from Isaac Gym's BaseTask
  - Handles physics simulation, reward computation, and observations
  - Manages robot state (joint positions, velocities, base pose)
  - Implements termination conditions and environment resets
  - Provides standard legged robot functionality

**Robot-Specific Implementations:**
- **`g1/g1_env.py`**: G1 humanoid robot environment
  - Adds foot contact detection and swing height rewards
  - Implements gait phase tracking (walking pattern)
  - Specialized observation space including phase information
  - Custom reward functions for bipedal locomotion

- **`h1/h1_env.py`**: H1 humanoid robot environment
  - Similar to G1 but with different joint configuration
  - Handles both leg and arm control

- **`h1_2/h1_2_env.py`**: H1_2 robot variant
  - Updated version of H1 with different specifications

- **`go2/go2_config.py`**: Go2 quadruped configuration
  - Uses base LeggedRobot class without modifications

#### Configuration System
Each robot has detailed configuration files defining:
- **Joint angles and limits**
- **PD control parameters** (stiffness, damping)
- **Reward function weights**
- **Observation and action space dimensions**
- **Physical parameters** (mass, inertia)
- **Training hyperparameters**

#### Utility Modules (`utils/`)
- **`task_registry.py`**: Central registry for robot environments
  - Manages environment creation and configuration
  - Handles model loading and saving
  - Provides unified interface for all robot types

- **`helpers.py`**: Utility functions
  - Command-line argument parsing
  - Model export/import functionality
  - LSTM policy export for deployment

- **`terrain.py`**: Terrain generation for training
- **`math.py`**: Mathematical utilities
- **`isaacgym_utils.py`**: Isaac Gym specific utilities

### 2. Simulation Deployment (`deploy/deploy_mujoco/`)

- **`deploy_mujoco.py`**: Sim2Sim deployment using MuJoCo
  - Loads trained PyTorch policies
  - Translates Isaac Gym observations to MuJoCo format
  - Implements PD control for joint actuation
  - Provides real-time visualization
  - Serves as validation step before real robot deployment

### 3. Real Robot Deployment (`deploy/deploy_real/`)

#### Main Deployment System
- **`deploy_real.py`**: Real robot deployment controller
  - Communicates with Unitree robots via SDK2
  - Handles different message types (HG for G1/H1_2, GO for H1)
  - Implements state machine: zero torque → default position → RL control
  - Processes IMU data and joint states
  - Executes RL policy in real-time

#### Support Modules
- **`config.py`**: Configuration loader for real robot parameters
- **`common/command_helper.py`**: Robot command utilities
- **`common/remote_controller.py`**: Remote control interface
- **`common/rotation_helper.py`**: Rotation and IMU processing utilities

### 4. Robot Resources (`resources/robots/`)
Contains URDF files and robot descriptions for:
- G1 humanoid robot
- H1 humanoid robot  
- H1_2 robot variant
- Robot meshes and visual assets

## Key Programs and Their Functions

### Training Pipeline

1. **Environment Creation**
   - Task registry creates robot-specific environments
   - Configures physics parameters, rewards, and observations
   - Initializes parallel simulation environments

2. **Policy Training**
   - Uses PPO algorithm from RSL-RL
   - Trains on multiple parallel environments
   - Implements curriculum learning for commands
   - Handles domain randomization (friction, mass, disturbances)

3. **Model Export**
   - Saves trained models as PyTorch checkpoints
   - Exports policies as JIT-compiled modules for deployment
   - Supports both standard MLP and LSTM policies

### Deployment Pipeline

1. **Sim2Sim Validation**
   - Tests policies in MuJoCo simulation
   - Validates sim-to-sim transfer
   - Ensures policy robustness across simulators

2. **Real Robot Deployment**
   - Connects to robot via Unitree SDK2
   - Processes real sensor data (IMU, joint encoders)
   - Executes trained policy at high frequency (250Hz)
   - Handles safety mechanisms and state transitions

## Technical Architecture

### Observation Space
- **Angular velocity** (3D)
- **Gravity vector** (3D) 
- **Command inputs** (3D: forward, lateral, yaw)
- **Joint positions** (relative to default)
- **Joint velocities**
- **Previous actions**
- **Gait phase** (sin/cos for timing)

### Action Space
- **Joint position targets** for legs
- **Scaled relative to default pose**
- **PD control converts to torques**

### Reward Functions
- **Velocity tracking**: Matches desired walking speed
- **Stability**: Penalizes excessive tilting
- **Energy efficiency**: Limits joint accelerations
- **Gait quality**: Rewards proper foot contacts
- **Safety**: Prevents joint limit violations

### Control Architecture
- **High-level policy**: Generates joint angle targets
- **Low-level control**: PD controllers convert to torques
- **Safety layer**: Monitors limits and emergency stops

## Usage Workflow

1. **Training**: `python train.py --task=g1` (or h1, h1_2, go2)
2. **Validation**: `python play.py --task=g1`
3. **Sim2Sim**: `python deploy_mujoco.py g1.yaml`
4. **Real Deployment**: `python deploy_real.py <interface> g1.yaml`

## Key Features

- **Multi-robot support**: Unified framework for different robot types
- **Sim2Real transfer**: Robust policies that work on real hardware
- **Gait learning**: Learns natural walking patterns
- **Real-time control**: 250Hz control loop on real robots
- **Safety mechanisms**: Multiple layers of safety checks
- **Modular design**: Easy to extend for new robot types

This framework represents a complete solution for training and deploying RL policies on legged robots, with particular emphasis on robustness, safety, and real-world applicability.
