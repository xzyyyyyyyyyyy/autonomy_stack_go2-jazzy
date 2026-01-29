#!/bin/bash

# 1. 打印调试信息，确认脚本开始运行
echo "Starting simulation script..."

# 2. 加载 ROS 2 Jazzy 基础环境
if [ -f /opt/ros/jazzy/setup.bash ]; then
    source /opt/ros/jazzy/setup.bash
    echo "ROS 2 Jazzy sourced."
else
    echo "Error: ROS 2 Jazzy setup.bash not found!"
    exit 1
fi

# 3. 定位脚本所在目录并进入
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
cd "$SCRIPT_DIR"
echo "Changed directory to: $SCRIPT_DIR"

# 4. 加载你的工作空间 (使用相对路径，更通用)
if [ -f ./install/setup.bash ]; then
    source ./install/setup.bash
    echo "Local workspace sourced."
else
    echo "Error: Local workspace setup.bash not found in ./install/"
    exit 1
fi

# 5. 启动 Unity 环境 (后台运行)
# 注意：我为你添加了检查文件是否存在的逻辑
UNITY_APP="./src/base_autonomy/vehicle_simulator/mesh/unity/environment/Model.x86_64"
if [ -f "$UNITY_APP" ]; then
    echo "Starting Unity Environment..."
    "$UNITY_APP" &
else
    echo "Warning: Unity executable not found at $UNITY_APP"
fi

# 6. 等待 Unity 启动
sleep 3

# 7. 检查 ros2 命令是否存在
if ! command -v ros2 &> /dev/null; then
    echo "Error: 'ros2' command still not found. Environment setup failed."
    exit 1
fi

# 8. 启动 ROS 2 Launch 文件
# 注意：通常需要加上 .py 后缀。如果你的文件名确实没有 .py，请删掉下面的 .py
echo "Launching vehicle_simulator..."
ros2 launch vehicle_simulator system_simulation.launch
