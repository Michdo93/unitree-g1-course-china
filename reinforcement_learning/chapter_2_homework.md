## Practice: Reinforced Learning for Walking Control of G1 Humanoid Robot

### Homework Objectives

In the field of robot control, the application of reinforcement learning technology has broad prospects. This homework focuses on using reinforcement learning algorithms to achieve walking control of the G1 robot. During the homework, you will become familiar with the principles and application process of reinforcement learning, master training robot control algorithms on the Isaac Gym simulation platform, explore verifying model effects in Mujoco, and enhance your capabilities in robot development and artificial intelligence.

### System Requirements

- **Operating System:** Ubuntu 20.04 recommended
- **Graphics Card:** Nvidia graphics card (memory >8GB, RTX series)
- **Driver Version:** 525 or higher recommended

### Hardware Preparation

The Isaac Gym simulation platform requires CUDA, so it is recommended to configure an Nvidia graphics card (memory >8GB, RTX series) and install the corresponding graphics card driver. It is recommended to use Ubuntu 20.04 and driver version 525.

### Installation and Setup

For installation and configuration steps, please refer to:  
https://github.com/unitreerobotics/unitree_rl_gym/blob/main/doc/setup_zh.md

#### 1. Create a Virtual Environment

It is recommended to run the training or deployment program in a virtual environment. It is recommended to use Conda to create the virtual environment. If Conda is already installed on your system, you can skip step 1.1.

**1.1 Download and install MiniConda**

MiniConda is a lightweight distribution of Conda, suitable for creating and managing virtual environments. Use the following commands to download and install:

```bash
mkdir -p ~/miniconda3
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O ~/miniconda3/miniconda.sh
bash ~/miniconda3/miniconda.sh -b -u -p ~/miniconda3
rm ~/miniconda3/miniconda.sh
```

After installation, initialize Conda:

```bash
~/miniconda3/bin/conda init --all
source ~/.bashrc
```

**1.2 Create a New Environment**

Use the following command to create a virtual environment:

```bash
conda create -n unitree-rl python=3.8
```

**1.3 Activate the Virtual Environment**

```bash
conda activate unitree-rl
```

#### 2. Install Dependencies

**2.1 Install PyTorch**

PyTorch is a neural network computation framework used for model training and inference. Use the following command to install:

```bash
conda install pytorch==2.3.1 torchvision==0.18.1 torchaudio==2.3.1 pytorch-cuda=12.1 -c pytorch -c nvidia
```

**2.2 Install Isaac Gym**

Isaac Gym is Nvidia's rigid body simulation and training framework.

- **Download:** Download Isaac Gym from the Nvidia official website.
- **Install:** After extracting, enter the isaacgym/python folder and execute the following commands:

```bash
cd isaacgym/python
pip install -e .
```

**2.3 Verify Installation**

Run the following commands. If a window pops up showing 1080 balls falling, the installation is successful:

```bash
cd examples
python 1080_balls_of_solitude.py
```

For issues, refer to the official documentation in isaacgym/docs/index.html.

#### 3. Install rsl_rl

rsl_rl is a library for reinforcement learning algorithms.

- **Download:** Clone the repository:

```bash
git clone https://github.com/leggedrobotics/rsl_rl.git
```

- **Switch Branch:** Switch to the v1.0.2 branch:

```bash
cd rsl_rl
git checkout v1.0.2
```

- **Install:**

```bash
pip install -e .
```

#### 4. Install unitree_rl_gym

- **Download:** Clone the repository:

```bash
git clone https://github.com/unitreerobotics/unitree_rl_gym.git
```

- **Install:** Enter the directory and install:

```bash
cd unitree_rl_gym
pip install -e .
```

#### 5. Install unitree_sdk2py (Optional)

unitree_sdk2py is a library for communicating with real robots. If you need to deploy trained models to physical robots, you can install this library.

- **Download:** Clone the repository:

```bash
git clone https://github.com/unitreerobotics/unitree_sdk2_python.git
```

- **Install:** Enter the directory and install:

```bash
cd unitree_sdk2_python
pip install -e .
```

### Summary

After completing the above steps, you are ready to run related programs in the virtual environment. If you encounter problems, please refer to the official documentation for each component or check if the dependencies are installed correctly.

### Model Training

The basic process of implementing motion control through reinforcement learning is:  
Train → Play → Sim2Sim → Sim2Real

- **Train:** Through the Gym simulation environment, let the robot interact with the environment to find the strategy most meeting the reward design. It's usually not recommended to view the effect in real time, so as not to reduce training efficiency.
- **Play:** View the effect of the trained strategy through the Play command to ensure the strategy meets expectations.
- **Sim2Sim:** Deploy the Gym-trained strategy to other simulators to avoid strategy dependencies on Gym characteristics.
- **Sim2Real:** Deploy the strategy to physical robots to achieve motion control.

#### Training Command

Run the following command to train:

```bash
python legged_gym/scripts/train.py --task=xxx
```

**Parameter Explanation**

- `--task`: Required parameter, options (go2, g1, h1, h1_2)
- `--headless`: The graphical interface is started by default, no rendering when set to true (higher efficiency)
- `--resume`: Select checkpoint from logs to continue training
- `--run_name`: Name of the run to load
- `--load_run`: Name of the run to load, defaults to the last run
- `--checkpoint`: Checkpoint number, defaults to the latest file
- `--num_envs`: Number of environments for parallel training
- `--seed`: Random seed
- `--max_iterations`: Maximum number of iterations for training
- `--sim_device`: Simulation computation device, specify CPU with `--sim_device=cpu`
- `--rl_device`: Reinforcement learning computation device, specify CPU with `--rl_device=cpu`

Results are saved by default:  
`logs/<experiment_name>/<date_time>_<run_name>/model_<iteration>.pt`

#### Play Demonstration

To view the training effect in Gym, run:

```bash
python legged_gym/scripts/play.py --task=xxx
```

**Parameter Explanation**

- Play startup parameters are the same as Train.
- By default, the last model of the experiment folder's last run is loaded.
- Other models can be specified via load_run and checkpoint.

**Export Network**

Play will export the Actor network, saved in `logs/{experiment_name}/exported/policies`:
- Ordinary network (MLP) exported as `policy_1.pt`
- RNN network exported as `policy_lstm_1.pt`

### Model Verification Sim2Sim (Mujoco)

Supports running Sim2Sim in the Mujoco simulator:

```bash
python deploy/deploy_mujoco/deploy_mujoco.py {config_name}
```

**Parameter Explanation**

- `config_name`: Configuration file, default query path is deploy/deploy_mujoco/configs/

**Example Code**

```bash
python deploy/deploy_mujoco/deploy_mujoco.py g1.yaml
```

**Replace Model**

The default model is located at `deploy/pre_train/{robot}/motion.pt`; the self-trained model is saved at `logs/g1/exported/policies/policy_lstm_1.pt`. Just replace `policy_path` in the yaml configuration file.

### Reference Materials

Refer to the Unitree open source project:  
https://github.com/unitreerobotics/unitree_rl_gym/tree/main

### Homework Tasks

- Train the G1 control algorithm using the default parameters given by the official Isaac_Gym simulation platform. View training index parameters through TensorBoard.
- Modify reward parameters, retrain, compare the Gym, Mujoco verification effects, and analyze combined with training index parameters.

### Homework Submission

- Detailed operation steps document, record each instruction, encountered problems, and solutions.
- Analysis report of key parameters and performance index data in training.
- Submit the trained model file.
- After training, submit a demonstration video of G1 robot running in Mujoco, clearly showing the action effect.

