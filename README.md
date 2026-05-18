## 下载

```bash
# 必须加 --recursive，否则子模块（arm_controller 等）会缺失
git clone --recursive -b v1.1 https://github.com/opportunism-xiao/oryxbot_sim_ws.git
```

如果忘记加 `--recursive`，补救方法：

```bash
git clone -b v1.1 https://github.com/opportunism-xiao/oryxbot_sim_ws.git
cd oryxbot_sim_ws
git submodule update --init --recursive
```

## 只编译

```bash
catkin_make
```

## 编译并安装

```bash
catkin_make install -DCMAKE_INSTALL_PREFIX=/home/oryxbot/oryxbot
```
