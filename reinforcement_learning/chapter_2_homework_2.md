# 2 Practice: Training G1 Humanoid Robot Walking Control Reinforcement Learning Model

## 2.1 Verify Isaac Gym Installation

Follow the practice documentation to install MiniConda, PyTorch, and Isaac Gym.

Enter the `isaacgym/python/examples` folder, enter the virtual environment in the terminal, and run the following code to verify if Isaac Gym can be opened:

```bash
python 1080_balls_of_solitude.py
```

After opening, it should appear as shown in the figure.

## 2.2 Install rsl_rl and unitree_rl_gym

Since my Ubuntu system cannot directly clone via git, I downloaded the `rsl_rl-main.zip` and `unitree_rl_gym-main.zip` files on Windows and copied them to the Ubuntu system.

Use the following commands to extract and install:

```bash
unzip rsl_rl-main.zip
cd rsl_rl-main
pip install -e .
```

```bash
unzip unitree_rl_gym-main.zip
cd unitree_rl_gym-main
pip install -e .
```

## 2.3 Training Command

### Training Parameter Explanation

Training command example:

```bash
cd unitree_rl_gym-main
python legged_gym/scripts/train.py \
--task=g1 \
--experiment_name=baseline_exp \
--run_name=default_reward \
--headless \
--max_iterations=2000 \
--sim_device=cuda \
--rl_device=cuda
```

Training logs are automatically saved in:
`unitree_rl_gym-main/logs/baseline_exp/<timestamp>_default_reward/`

Model files `model_<>.pt` are also saved in this directory.

The final exported policy is in:
`unitree_rl_gym-main/logs/baseline_exp/exported/policies/policy_lstm_1.pt`

After training completion, test in the Gym environment.

## 2.4 View Training Metric Parameter Curves Through TensorBoard

**Installation:**
```bash
pip install tensorboard
```

**Start:**
```bash
tensorboard --logdir logs
```

After starting, go to the browser at: `http://localhost:6006/`

You can see the metric parameters as shown in the figure below.

If you don't see curves when opening the URL, check if there are valid events files in the logs path.

In the above figure, "model" represents the models saved during multiple rounds of training.

## 2.5 Run G1 Action Demonstration in Mujoco

Run in the project root directory:

```bash
python deploy/deploy_mujoco/deploy_mujoco.py g1.yaml
```

## 2.6 Modify Reward Parameters

| Parameter Name | Description |
|----------------|-------------|
| `tracking_lin_vel` | Robot linear velocity tracking reward. Encourages the robot to walk at the desired linear velocity. |
| `tracking_ang_vel` | Robot angular velocity tracking reward. Encourages the robot to maintain the desired angular velocity. |
| `lin_vel_z` | Robot z-axis linear velocity penalty. Wants the robot to maintain stable height without vertical oscillation. |
| `ang_vel_xy` | Robot angular velocity penalty around x and y axes, avoiding excessive swaying or rolling. |
| `orientation` | Robot pose angle penalty, keeping the robot body direction stable and avoiding excessive tilting. |
| `base_height` | Robot base height deviation penalty, keeping the robot base height close to the target value. |
| `dof_acc` | Joint acceleration penalty for each joint, limiting smooth joint actions and preventing sudden motion changes. |
| `dof_vel` | Joint velocity penalty for each joint, encouraging joint actions that are not too violent. |
| `feet_air_time` | Reward for time feet spend in the air, encouraging appropriate swing gait in the robot. |
| `collision` | Collision penalty, penalty weight when robot body parts collide with the environment. Currently 0, meaning no collision penalty. |
| `action_rate` | Action change rate penalty, encouraging smooth robot actions and avoiding frequent large-amplitude action jumps. |
| `dof_pos_limits` | Joint angle limit penalty, avoiding joint actions exceeding safe ranges. |
| `alive` | Survival reward, reward given when the robot hasn't fallen or failed, encouraging stable walking. |
| `hip_pos` | Hip joint position penalty, keeping hip joint actions reasonable and avoiding abnormal positions. |
| `contact_no_vel` | No velocity penalty when feet contact the ground, preventing feet from not moving yet contacting the ground, encouraging natural gait. |
| `feet_swing_height` | Foot swing height penalty, encouraging reasonable foot swing height and preventing swinging too high or too low. |
| `contact` | Foot contact reward, encouraging feet to contact the ground at appropriate times. |
