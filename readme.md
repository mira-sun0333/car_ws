# car_ws - ROS Robot Workspace

基于 ROS (Robot Operating System) 的机器人工作空间，集成了机械臂正逆运动学、Gazebo 仿真、AR 姿态估计等功能包。

## 环境要求

| 系统       | 版本                    |
| ---------- | ----------------------- |
| Ubuntu     | 18.04 / 20.04           |
| ROS        | Melodic / Noetic        |
| Gazebo     | 9 / 11                  |

## 功能包结构

```
car_ws/
├── oryxbot_description/   # 机械臂 URDF 描述与运动学求解
├── ar_pose/               # AR 标记位姿估计
├── gazebo_plugins/        # 自定义 Gazebo 仿真插件
├── models/                # 3D 模型文件
├── pid_lib/               # PID 控制库
├── relative_move/         # 相对运动控制
└── install.sh             # 一键安装脚本
```

### oryxbot_description

SwiftPro 机械臂的 URDF 模型描述包，包含：

- **Forward Kinematics (FK)** - 正向运动学求解
- **Inverse Kinematics (IK)** - 逆向运动学求解
- **Gazebo 仿真** - 支持在 Gazebo 中仿真机械臂
- **AR 抓取** - 结合 AR 标记的物体抓取功能
- **Launch 文件**:
  - `gazebo.launch` - 启动 Gazebo 仿真环境
  - `display.launch` / `display_swift.launch` - RViz 显示机械臂模型
  - `ar_base_gazebo.launch` / `ar_hand_gazebo.launch` - AR 标记场景仿真
  - `pick_ar_gazebo.launch` - AR 辅助抓取仿真

### ar_pose

基于 AR 标记（如 ARTag/ARMarker）的位姿估计功能包，用于识别和定位视觉标记。

### gazebo_plugins

自定义 Gazebo 仿真插件，包括接触传感器等扩展功能。

### pid_lib

PID 控制器库，提供比例-积分-微分控制算法的实现。

### relative_move

机械臂相对运动控制功能包，支持基于当前姿态的相对位移与旋转。

## 快速开始

### 一键安装

```bash
git clone https://github.com/mira-sun0333/car_ws.git
cd car_ws
./install.sh
```

安装脚本会自动：
1. 检测 Ubuntu 和 Gazebo 版本
2. 安装对应版本的 Gazebo 插件
3. 复制模型文件到 Gazebo 模型目录
4. 将功能包部署到指定 ROS 工作空间并编译

### 手动安装

```bash
# 创建工作空间
mkdir -p ~/ros_workspace/src
cd ~/ros_workspace/src

# 克隆仓库
git clone https://github.com/mira-sun0333/car_ws.git

# 编译
cd ~/ros_workspace
catkin_make

# 加载环境
source devel/setup.bash
```

### 启动仿真

```bash
# 启动 Gazebo 仿真
roslaunch oryxbot_description gazebo.launch

# 启动 RViz 可视化
roslaunch oryxbot_description display.launch
```

## 依赖项

- `geometry_msgs`
- `roscpp` / `rospy`
- `std_msgs` / `std_srvs`
- `tf` / `tf2_ros`
- `arm_controller`
- `message_generation` / `message_runtime`

## 许可证

BSD License
