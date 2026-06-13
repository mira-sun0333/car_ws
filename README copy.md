# ros小车 赛项应用赛/智能家居服务

## 启动程序如下:

## 启动gazebo和rviz:一键启动
```bash
source devel/setup.bash
roslaunch oryxbot_slam oryxbot_slam_sim.launch
```

## 启动小车的节点控制
```bash
rosrun teleop_twist_keyboard teleop_twist_keyboard.py
```

## ArUco 5x5 码检测（输出 3D 毫米坐标）实时监控aruco码的位姿信息
```bash
source devel/setup.bash
python3 $(rospack find arm_controller)/scripts/aruco_detector.py
```

## 启动机械臂控制器
```bash
source devel/setup.bash
roslaunch oryxbot_description swiftpro_control.launch
```

## 启动机械臂4轴节点控制实时监控机械臂末端位置信息
```bash
source devel/setup.bash
python3 $(rospack find arm_controller)/scripts/arm_joint_teleop.py
```

## 启动pick_place_aruco.py实现机械臂识别ArUco码抓取对应的aruco码对象进行抓取与放置(写的一个脚本文件,可以实时监控机械臂末端位置信息,并根据aruco码的位姿信息进行抓取与放置)
```bash
source devel/setup.bash
python3 $(rospack find arm_controller)/scripts/pick_place_aruco.py
```