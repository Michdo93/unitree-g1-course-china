# Humanoid Robot Systems: Theory and Practice
## Chapter 4 Assignment Implementation Guide

**Instructor: Lin Zuozhou**

---

## Generating Navigation Maps

### Point Cloud Map Processing
- **Cloud Compare Manual Editing**: Rotate to horizontal ground level
- **Algorithm Preprocessing**: Reference `mid360_locate initializeMap()` function for downsampling and leveling
- **Save as PCD format**

### Generate 2D PGM Grid Navigation Map
- Run `pcd2pgm.py`

---

## A* Algorithm Implementation

### Heuristic Function
- **h(n)**: Euclidean distance (L2 norm)

### Neighbor Node Processing
- Process adjacent nodes according to A* algorithm principles

---

## DWA (Dynamic Window Approach)

### Scoring Method
- Reference the PPT materials
- **Sum all scoring components** for final evaluation

---

## Local Planner Integration

### Implementation Requirements
- **Integrate** `dwa_planner` and `position_control`
- **Adapt and modify** `g1_nav/launch/fusion.launch`
- **Set execution permissions**: `chmod a+x local_planner.py`
- **Maintain consistent** topic interfaces
- **Include visualization components**

---

## Tare/Far Planner Adaptation

### Project Integration
- **Run through the project** and understand via `rqt_graph`
- **Understand differences** between `robocup_g1` and `g1_nav`
- **Disable vehicle_simulator** and publish tf
- **Limit rotation speed** to prevent G1 from losing control

### FastLIO Integration
- **Topic adaptation**: Modify code or use launch remap
- **TF frame adaptation**: `FAST_LIO/src/laserMapping.cpp`
  - `camera_init` → `body` → `map` → `sensor`

### Outlier Filtering (pcl/filters)
- **statistical_outlier_removal.h**: Analyze local neighborhood statistical features of point clouds
- **radius_outlier_removal.h**: Spatial density filtering

### RoboCup G1 /cmd_vel Adaptation
- **File**: `unitree_guide/src/interface/IOROS.h/cpp`
- **Function**: `IOROS::DwaCmdCallback(const geometry_msgs::TwistStamped &msg);`

---

## Important Notes
⚠️ **Critical Implementation Points**
- Ensure proper coordinate frame transformations
- Maintain consistent topic naming conventions
- Test each component individually before integration
- Monitor robot behavior during navigation to prevent control issues

---

**Thanks for Listening**
