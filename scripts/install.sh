#!/bin/bash
sudo apt update
ROS_DISTRO=$(rosversion -d)
# 询问是否安装 Cartographer
echo -e "\e[31m是否需要安装 cartographer? 请输入 y 或 n \e[0m"
read input
if [ "$input" == "y" ]; then
  echo "开始安装 Cartographer..."
  
  # 1. 安装依赖
  if [ "$ROS_DISTRO" = "noetic" ]; then
    sudo apt-get install -y python3-wstool python3-rosdep ninja-build stow libceres-dev liblua5.2-dev
  elif [ "$ROS_DISTRO" = "melodic" ]; then
    sudo apt-get install -y python-wstool python-rosdep ninja-build stow libceres-dev liblua5.2-dev
  else  
    echo -e "\e[31mROS version is not Melodic or Noetic. Exit.\e[0m"
    exit 1
  fi

  # 2. 克隆代码
  cd ~
  git clone https://gitee.com/reinovo/cartographer_ws.git
  cd cartographer_ws

  # 3. 源码编译依赖
  # 3.1 Abseil
  cd abseil-cpp
  ./install_abseil.sh
  cd ..

  # 3.2 Protobuf
  cd protobuf
  ./install_proto3.sh
  cd ..

  # 4. 编译主程序
  catkin_make_isolated --install --use-ninja -j4

  # 5. 环境变量配置 (已添加防重复检测)
  CARTO_ENV_LINE="source ~/cartographer_ws/install_isolated/setup.bash --extend"
  
  # 检查 .bashrc 中是否已存在该行配置
  if ! grep -qF "$CARTO_ENV_LINE" ~/.bashrc; then
      echo "$CARTO_ENV_LINE" >> ~/.bashrc
      echo "✅ Cartographer 环境变量已写入 ~/.bashrc"
  else
      echo "ℹ️ Cartographer 环境变量已存在，跳过写入"
  fi
  
  # 立即生效
  source ~/.bashrc

  echo "✅ Cartographer 安装与配置全部完成。"
else
    echo "跳过 Cartographer 安装。"
fi


sudo apt install ros-$ROS_DISTRO-navigation* ros-$ROS_DISTRO-slam-gmapping ros-$ROS_DISTRO-teb-local-planner ros-$ROS_DISTRO-teleop-twist-keyboard libmodbus-dev sox ros-$ROS_DISTRO-dwa-local-planner -y
echo "请选择要安装的组件："
echo "1) YDLidar-SDK (激光雷达驱动--适用于YDLidar系列，新雷达型号不用安装)"
echo "2) berxel-sdk (深度相机SDK)"
echo "3) 两者都安装 (Full Suite)"
read -p "请输入选项 (1/2/3): " OPTION

case $OPTION in
    1)
        echo "开始安装 YDLidar-SDK..."
        git clone -b V1.1.3 https://gitee.com/reinovo/YDLidar-SDK.git
        cd YDLidar-SDK || exit
        mkdir build && cd build || exit
        cmake .. -DCMAKE_INSTALL_PREFIX=/usr
        make && sudo make install
        cd ../..
        rm YDLidar-SDK -rf
        echo "YDLidar-SDK 安装完成。"
        ;;
        
    2)
        echo "开始安装 berxel-sdk..."
        cd ~
        if [ ! -d "$HOME/berxel-sdk" ]; then
            git clone -b dev_zy https://gitee.com/reinovo/berxel-sdk.git
        else
            echo "ℹ️ berxel-sdk 已存在，跳过 clone"
        fi
        cd berxel-sdk || exit
        CUR_DIR=$(pwd)
        echo "当前脚本目录: $CUR_DIR"
        
        if ! grep -q "export BERXEL_SDK_LIBRARY=" ~/.bashrc; then
            echo "export BERXEL_SDK_LIBRARY=$CUR_DIR" >> ~/.bashrc
        fi
        if ! grep -q "export LD_LIBRARY_PATH=.*$CUR_DIR/libs" ~/.bashrc; then
            echo "export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:$CUR_DIR/libs" >> ~/.bashrc
        fi
        echo "✅ 环境变量已永久写入 ~/.bashrc"
        source ~/.bashrc
        echo "berxel-sdk 安装完成。"
        ;;
        
    3)
        echo "开始全量安装..."
        # 这里放你原来的完整代码
        echo "开始安装YDLidar-SDK"
        git clone -b V1.1.3 https://gitee.com/reinovo/YDLidar-SDK.git
        cd YDLidar-SDK || exit
        mkdir build
        cd build || exit
        cmake .. -DCMAKE_INSTALL_PREFIX=/usr
        make && sudo make install
        cd ../..
        rm YDLidar-SDK -rf
        cp .reinovo ~ -rf
        #sudo cp -p ./reinovo_bobac3.rules /etc/udev/rules.d/

        echo "开始安装berxel-sdk"
        cd ~
        git clone -b dev_zy https://gitee.com/reinovo/berxel-sdk.git
        cd berxel-sdk || exit
        CUR_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
        echo "当前脚本目录: $CUR_DIR"
        
        if ! grep -q "export BERXEL_SDK_LIBRARY=" ~/.bashrc; then
            echo "export BERXEL_SDK_LIBRARY=$CUR_DIR" >> ~/.bashrc
        fi
        if ! grep -q "export LD_LIBRARY_PATH=.*$CUR_DIR/libs" ~/.bashrc; then
            echo "export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:$CUR_DIR/libs" >> ~/.bashrc
        fi
        echo "✅ 环境变量已永久写入 ~/.bashrc"
        source ~/.bashrc
        ;;
    *)
        echo "无效选项。请输入 1, 2, 或 3。"
        exit 1
        ;;
esac

echo "安装选项执行完毕。"

cd ~/oryxbot_ws
catkin_make -j4

HOME_PATH=~
TARGET_STRING1="export REI_ROBOT"
TARGET_STRING2="export MAP_DIRECTORY"
TARGET_STRING3="export FACE_DIRECTORY"
TARGET_STRING4="oryxbot_ws"
sed -i "/$TARGET_STRING1/d" "$HOME_PATH/.bashrc"
sed -i "/$TARGET_STRING2/d" "$HOME_PATH/.bashrc"
sed -i "/$TARGET_STRING3/d" "$HOME_PATH/.bashrc"
sed -i "/$TARGET_STRING4/d" "$HOME_PATH/.bashrc"
echo "export REI_ROBOT=oryxbot" >> ~/.bashrc
echo "export MAP_DIRECTORY=~/.reinovo/maps" >> ~/.bashrc
echo "export FACE_DIRECTORY=~/.reinovo/faces" >> ~/.bashrc
source ~/.bashrc
echo "source ~/oryxbot_ws/devel/setup.bash --extend" >> ~/.bashrc
source ~/.bashrc
