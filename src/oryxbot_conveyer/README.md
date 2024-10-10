## 功能包简介：
用于oryxbot机器人传送带套件的控制。配合光电传感器，当光电传感器检测到物体时传送带停止。

## 订阅：
/car_data [rei_robot_base/CarData]

## 服务：
```xml
/conveyer_control [rei_robot_base/Int8]:
data
---
message
success
```


请求：
data|--
--|--
0|传送带停止
1|传送带正转
2|传送带反转

响应
string message|--
--|--
motor is running forward|电机正在正转
motor is reversing      |电机正在反转
motor stop|电机已经停止
lightSensor active|光电传感器被触发

bool success|--
--|--
true|执行成功
false|执行失败

